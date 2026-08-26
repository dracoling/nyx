{ config, pkgs, ... }:

{
  home.username = "draco";
  home.homeDirectory = "/home/draco";

  home.packages = with pkgs; [
    fastfetch

    zip
    xz
    unzip
    p7zip

    ripgrep
    jq
    eza

    mtr
    iperf3
    dnsutils
    ldns
    nmap
    rdap

    btop
    iotop
    iftop

    strace
    ltrace
    lsof

    sysstat
    lm_sensors
    ethtool
    pciutils
    usbutils

    teams-for-linux
    sops
  ];

  programs.git = {
    enable = true;
    settings.user.name = "dracoling";
    settings.user.email = "dracoling@dracol.ing";
  };

  home.stateVersion = "26.05";
}

