# Enable prompt command substitution
setopt PROMPT_SUBST

# Function to inspect git repo state and set a status icon
git_prompt_icon() {
  # Exit silently if not inside a git work tree
  git rev-parse --is-inside-work-tree &>/dev/null || return

  # Check for uncommitted, staged, or untracked changes
  if [[ -n $(git status --porcelain 2>/dev/null) ]]; then
    echo " %F{yellow}●%f" # Dirty repo (uncommitted/untracked changes)
  else
    echo " %F{green}✔%f"  # Clean repo
  fi
}

PROMPT='%F{244}[%*]%f %F{cyan}%~%f$(git_prompt_icon) %# '

# asdf
. $HOME/.asdf/asdf.sh

# alias
alias ls="ls -laG"
alias be="bundle exec"

# postgresql bin
export PATH="/usr/local/pgsql/bin:$PATH"

# self bin
export PATH="/Users/robert/bin:$PATH"

# helpful exports
export EDITOR=vim

# ocaml
# eval `opam env`
