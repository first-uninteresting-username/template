{pkgs, ...}: {
  packages = [pkgs.git];

  # Claude Code in ~/Agents, so it does not load this repository's AGENTS.md and skills.
  scripts.cclaude.exec = ''
    cd "$HOME/Agents" && exec claude "$@"
  '';

  git-hooks.hooks = {
    check-added-large-files.enable = true;
    check-merge-conflicts.enable = true;
    detect-private-keys.enable = true;
    # Patches need their exact whitespace: blank context lines are a single space.
    end-of-file-fixer = {
      enable = true;
      excludes = ["devenv.lock" "\\.patch$"];
    };
    trim-trailing-whitespace = {
      enable = true;
      excludes = ["\\.patch$"];
    };
    check-json.enable = true;
    check-yaml.enable = true;
    alejandra.enable = true;
  };
}
