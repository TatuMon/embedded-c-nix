{
  description = "Embedded C development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        packages.default = pkgs.buildEnv {
          name = "embedded-c";

          paths =
            with pkgs;
            [
              gcc-arm-embedded
              cmake
              gnumake
              ninja
              openocd
            ]
            ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
              stlink-gui
            ];
        };
      }
    );
}
