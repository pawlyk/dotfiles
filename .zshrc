HOMEBREW_PREFIX=$(brew --prefix)

# HISTORY SETTINGS
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS     # Don't save duplicate commands in sequence
setopt HIST_IGNORE_SPACE    # Don't save commands starting with a space
setopt HIST_REDUCE_BLANKS   # Remove redundant blanks
setopt SHARE_HISTORY        # Share history across tabs

# COMPLETION
# Add Homebrew paths for completions
fpath=(${HOMEBREW_PREFIX}/share/zsh/site-functions ${HOMEBREW_PREFIX}/share/zsh-completions $fpath)

autoload -Uz compinit
compinit -C # -C speeds up startup by ignoring file security checks

# Completion menu styling (to allow arrow selection)
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' # Ignore case

# TOOL INITIALIZATION
# fzf - fuzzy history search (Ctrl+R)
source <(fzf --zsh)
# zoxide - smart cd (run with 'z' or 'zi')
eval "$(zoxide init zsh)"
# Starship - modern prompt
eval "$(starship init zsh)"

# ALIASES
[[ -f ~/.zsh_aliases ]] && source ~/.zsh_aliases

# PLUGINS (HOMEBREW)
source ${HOMEBREW_PREFIX}/opt/fzf-tab/share/fzf-tab/fzf-tab.zsh

source ${HOMEBREW_PREFIX}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source ${HOMEBREW_PREFIX}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

source ${HOMEBREW_PREFIX}/share/zsh-history-substring-search/zsh-history-substring-search.zsh
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down


# Added by Antigravity CLI installer
export PATH="/Users/pawlyk/.local/bin:$PATH"
export PATH="$HOME/.tools:$PATH"
