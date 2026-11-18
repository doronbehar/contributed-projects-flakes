{
  description = "drs4eb development files";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in {
        devShell = pkgs.mkShell {
          nativeBuildInputs = [
            pkgs.cmake
          ];
          buildInputs = [
            pkgs.wxwidgets_3_3
            pkgs.libusb1
          ];
        };
      }
    );
}
