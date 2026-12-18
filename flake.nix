{
  description = "Phenix Neovim distribution";

  inputs = {
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    phenix-pins = {
      url = "github:matthis-k/phenix-pins";
      inputs.phenix-flake-ci.follows = "phenix-flake-ci";
    };
    phenix-flake-ci.url = "github:matthis-k/phenix-flake-ci";
    neovim-nightly = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Checkpoint 0: consume one verified ACP runtime until FBP restores the
    # production package contract (#1497 in matthis-k/phenix-ai).
    phenix-ai = {
      url = "github:matthis-k/phenix-ai/dbfe3476f50e7e84cfc2defd1d7bfc9c16cfcfa8";
      inputs.phenix-flake-ci.follows = "phenix-flake-ci";
    };
    phenix-ai-nvim = {
      url = "github:matthis-k/phenix-ai.nvim/95b027fccb0d82fff7e21b6c3355ef036dd127f3";
      inputs.phenix-ai.follows = "phenix-ai";
      inputs.phenix-ai-fbp.follows = "phenix-ai";
    };
    nixpkgs.follows = "phenix-pins/nixpkgs";
    nix-wrapper-modules = {
      url = "github:BirdeeHub/nix-wrapper-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plugins-pick-resession-nvim = {
      url = "github:scottmckendry/pick-resession.nvim";
      flake = false;
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      imports = [
        ./modules/outputs.nix
        ./modules/package.nix
        ./modules/development.nix
      ];
      flake.flakeModules.default = import ./modules/overlay.nix;
    };
}
