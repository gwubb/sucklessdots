#!/bin/zsh


# gentoo prompt will change later
autoload -U promptinit; promptinit
prompt gentoo

autoload -U compinit
compinit

setopt correctall 

export GTK_IM_MODULE=fcitx
export GTK_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export INPUT_METHOD=fcitx
export SDL_IM_MODULE=fcitx
export GLFW_IM_MODULE=IBUS

# PATH stuff
export PATH="/home/gwubb/.cargo/bin:$PATH"

# VAAPI intel
export LIBVA_DRIVER_NAME=ihd

# zsh plugins
source $HOME/.zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
source $HOME/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fpath=($HOME/.zsh/plugins/zsh-completions/src $fpath)

# history
HISTFILE="$HOME/.history"
HISTSIZE=2000
SAVEHIST=2000
unsetopt share_history
unsetopt inc_append_history_time
setopt inc_append_history
setopt hist_ignore_dups
setopt hist_save_no_dups
setopt hist_ignore_space

alias config='/usr/bin/git --git-dir=/home/gwubb/.cfg/ --work-tree=/home/gwubb'

