{
  flake.modules.nixos.games =
    { pkgs, ... }:
    {
      programs.steam = {
        enable = true;
        extraCompatPackages = with pkgs; [ proton-ge-bin ];
      };

      # Steam Remote Play
      networking.firewall = {
        allowedTCPPorts = [
          27036
          27037
        ];
        allowedUDPPorts = [
          27031
          27036
        ];
      };
    };

  flake.modules.homeManager.games =
    {
      config,
      lib,
      options,
      ...
    }:
    {
      home = lib.optionalAttrs (options.home ? persistence) {
        persistence."/persist".directories = [
          ".local/share/Steam"

          # Steam Games
          ".config/unity3d/Ludeon Studios/RimWorld by Ludeon Studios" # Rimworld
          ".config/unity3d/Team Cherry/Hollow Knight" # Hollow Knight
          ".factorio" # Factorio
        ];
      };
    };
}
