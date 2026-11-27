{
  flake.overlays.copilot-lua = final: prev: {
    vimPlugins = prev.vimPlugins.extend (
      _plugins-final: plugins-prev: {
        copilot-lua = plugins-prev.copilot-lua.overrideAttrs {
          src = final.fetchFromGitHub {
            owner = "zbirenbaum";
            repo = "copilot.lua";
            rev = "cff29d14b2ff2c8d231ba47653fe2125f497053e";
            hash = "sha256-lfma6pmMPVs4AOwkj69UoSI6Ue7RW4rOuwa1+G5UJ50=";
          };
        };
      }
    );
  };
}
