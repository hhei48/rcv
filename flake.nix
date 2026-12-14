{
  description = "Nix development shell for rendering and developing LaTeX resume / cover letter documents.";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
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
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      let
        tex-env = pkgs.texlive.combine {
          inherit (pkgs.texlive)
            scheme-medium
            preprint
            fontawesome5
            titlesec
            marvosym
            enumitem
            fancyhdr
            hyperref
            babel
            tools
            roboto
            fontaxes
            ;
        };
        resume-scripts = with pkgs; [
          (writeShellScriptBin "render" ''
            exec latexmk -pdf main.tex "$@"
          '')
          (writeShellScriptBin "watch" ''
            exec latexmk -pdf -pvc main.tex "$@"
          '')
          (writeShellScriptBin "clean" ''
            exec latexmk -C "$@"
          '')
        ];
      in
      {
        devShells.default = pkgs.mkShell {
          name = "rcv";
          buildInputs = [
            tex-env
          ]
          ++ resume-scripts;
        };
      }
    );
}
