# My dotfiles

This repo contains my personal settings files for vim, zsh, git, tmux and other tools.

See [KEYBINDINGS.md](./KEYBINDINGS.md) for a full list of shortcuts and aliases.

## Installation

1. Backup your dot files if need.
2. Install packages and requarements:
    - install main packages and tools `brew install neovim tmux starship pyenv uv eza bat zsh-completions`;
    - install tools for the fast searching and code navigation `brew install ripgrep fd fzf fzf-tab zoxile`;
    - install zsh plugins `brew install zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search`
    - install LSP server and all needed pluging for it `uv tool install "python-lsp-server[all]" --with pylsp-mypy --with python-lsp-ruff`;
    - install font `curl -L https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Meslo.zip -o /tmp/Meslo.zip && unzip -qo /tmp/Meslo.zip -d ~/Library/Fonts/ && rm /tmp/Meslo.zip`;
    - install plugin manager for the tmux `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`;
3. Clone repository `$ git clone https://github.com/pawlyk/dotfiles.git ~/dotfiles` or other location.
4. Create directories and simliks to the files in `~` dir:
```sh
# Create necessary directories if they don't exist
mkdir -p ~/.config/nvim
mkdir -p ~/.config

# Create symlinks for configs (replace ~/dotfiles with the path to your repository)
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/.tmux.conf ~/.tmux.conf
ln -sf ~/dotfiles/.config/starship.toml ~/.config/starship.toml
ln -sf ~/dotfiles/.comfig/nvim/init.lua ~/.config/nvim/init.lua
```
5. Final initialization:
    - Zsh initialization
    ```sh
    source ~/.zshrc
    ```
    - Neovim initialization
    ```sh
    vim
    ```
    - Tmux initialization
    ```sh
    tmux
    ```
    and press `Ctrl+a` then `I` to install plugins.
6. Enjoy.

