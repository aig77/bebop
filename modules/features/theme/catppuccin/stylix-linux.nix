{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.meta.owner) username;
  inherit (config.flake.modules) nixos;
  hm = config.flake.modules.homeManager;
in {
  flake.modules.nixos.stylix-catppuccin = {
    lib,
    pkgs,
    ...
  }: {
    # Scoped to desktop only to avoid breaking server hosts that lack stylix options
    imports = [inputs.stylix.nixosModules.stylix nixos.catppuccin-cursors];

    stylix = {
      enable = true;
      polarity = "dark";
      base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
      enableReleaseChecks = false;
      targets.qt.platform = lib.mkForce "qtct";

      fonts = {
        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font";
        };
        sansSerif = {
          package = pkgs.dejavu_fonts;
          name = "DejaVu Sans";
        };
        serif = {
          package = pkgs.dejavu_fonts;
          name = "DejaVu Serif";
        };
        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
      };

      cursor = {
        name = "catppuccin-mocha-dark-cursors";
        package = pkgs.catppuccin-cursors;
        size = 24;
      };

      icons = {
        enable = true;
        dark = "Papirus-Dark";
        package = pkgs.catppuccin-papirus-folders.override {
          flavor = "mocha";
          accent = "blue";
        };
      };
    };

    home-manager.users.${username}.imports = [hm.stylix-catppuccin];
  };

  flake.modules.homeManager.stylix-catppuccin = {
    config,
    pkgs,
    lib,
    ...
  }: let
    colors = config.lib.stylix.colors.withHashtag;
    font = config.stylix.fonts.monospace.name;
  in {
    stylix.targets.opencode.enable = false;

    home.file.".config/colors/colors.json".text = builtins.toJSON {
      inherit
        (colors)
        base00
        base01
        base02
        base03
        base04
        base05
        base06
        base07
        base08
        base09
        base0A
        base0B
        base0C
        base0D
        base0E
        base0F
        ;
      inherit font;
    };

    gtk.theme = lib.mkForce {
      package = pkgs.catppuccin-gtk.override {
        accents = ["blue"];
        size = "standard";
        variant = "mocha";
      };
      name = "catppuccin-mocha-blue-standard";
    };
  };
}
