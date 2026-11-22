# zsh setup for git-wt, meant to be sourced from ~/.zshrc.
#
# Symlink this into a directory your .zshrc sources, e.g.
#
#   ln -s <git-wt>/completions/zsh/git-wt.zsh ~/.zsh/zshrc_extensions/git-wt.zsh
#
# Some loaders only source executable files, so this file keeps its +x bit.
#
# .zshrc typically runs compinit before extensions like this are sourced, so
# rather than adding to fpath and re-running compinit, the completion function
# is autoloaded directly: zsh's _git dispatches `git wt-add` to a
# function named `_git-wt-add`, and compdef binds the standalone command.

_git_wt_root=${0:A:h:h:h}

fpath=($_git_wt_root/completions/zsh $fpath)
autoload -Uz _git-wt-add
compdef _git-wt-add git-wt-add
autoload -Uz _git-wt-park
compdef _git-wt-park git-wt-park
autoload -Uz _git-wt-setup
compdef _git-wt-setup git-wt-setup

# Offer the commands, with descriptions, when completing `git <TAB>`.
zstyle ':completion:*:*:git:*' user-commands \
    seed:'clone a repo and create its first worktree in one step' \
    sprout:'create an empty repo and its first worktree in one step' \
    wt-add:'create a worktree with a branch checked out' \
    wt-park:'park a worktree at the default branch, freeing its branch' \
    wt-setup:'run the project .wt-setup/setup hook in a worktree'

unset _git_wt_root
