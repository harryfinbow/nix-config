{
  flake.modules.homeManager.terminal =
    { lib, pkgs, ... }:
    {
      programs.helix = {
        enable = true;
        defaultEditor = true;
        extraPackages = with pkgs; [
          # Go
          gopls
          gotools

          # Markdown
          marksman

          # Nix
          nil
          nixfmt

          # Python
          ruff
          python3Packages.jedi-language-server
          python3Packages.python-lsp-server

          # Yaml
          yaml-language-server

          # Zig
          zig
          zls
          lldb
        ];
        settings = {
          editor = {
            line-number = "relative";
            true-color = true; # Required for most themes (including `stylix`)
            bufferline = "always";
          };
          editor.file-picker = {
            hidden = false;
          };
        };
        languages = {
          language-server = {
            tofu-ls = {
              command = lib.getExe' pkgs.tofu-ls "tofu-ls";
              args = [ "serve" ];
            };
          };

          language = [
            {
              name = "go";
              auto-format = true;
              formatter = {
                command = lib.getExe' pkgs.gotools "goimports";
              };
            }
            {
              name = "markdown";
              soft-wrap.enable = true;
            }
            {
              name = "nix";
              auto-format = true;
              formatter = {
                command = lib.getExe pkgs.nixfmt;
              };
            }
            {
              name = "hcl";
              auto-format = true;
              formatter = {
                command = lib.getExe pkgs.opentofu;
                args = [
                  "fmt"
                  "-"
                ];
              };
              language-servers = [ "tofu-ls" ];
            }
            {
              name = "yaml";
              file-types = [
                "yml"
                "yaml"
                "bst"
                "conf"
              ]; # Add Buildstream support
            }
          ];
        };
      };
    };
}
