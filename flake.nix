{
  description = "System flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
 
  outputs = inputs@{ nixpkgs, home-manager, sops-nix , ... }: {
    nixosConfigurations.kolache = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix

        sops-nix.nixosModules.sops

        home-manager.nixosModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.draco = import ./home.nix;
        }

      ];
    };
  };
}
