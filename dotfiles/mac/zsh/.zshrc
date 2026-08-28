# ----------------- PROMPT -----------------
# Prompt: "starship" (default, ~/.config/starship.toml) or "p10k" (~/.p10k.zsh).
# Try the other one for a session with: PROMPT_ENGINE=p10k zsh
export PROMPT_ENGINE=${PROMPT_ENGINE:-starship}

# Stop the Oh My Zsh aws plugin (loaded later) from adding to the right prompt;
# both prompts have their own AWS segment.
SHOW_AWS_PROMPT=false

# ZSH_THEME is the Oh My Zsh theme, loaded in the ZSH section below.
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
if [[ $PROMPT_ENGINE == p10k ]]; then
	# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
	# Initialization code that may require console input (password prompts, [y/n]
	# confirmations, etc.) must go above this block; everything else may go below.
	p10k_instant_prompt="${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
	[[ -r $p10k_instant_prompt ]] && source "$p10k_instant_prompt"
	unset p10k_instant_prompt

	ZSH_THEME="powerlevel10k/powerlevel10k"

	# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
	[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

	# don't show warning due to the catodo output at the end of this file
	typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
else
	ZSH_THEME=""  # starship draws the prompt

	# To customize prompt, edit ~/.config/starship.toml
	if command -v starship &> /dev/null; then
		eval "$(starship init zsh)"
	else
		print -P "%F{yellow}starship not installed (brew install starship); using the default prompt%f"
	fi
fi

# ----------------- PROMPT END -----------------


ME=$(whoami)


# ----------------- PATH -----------------
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
export PYTHON_PATH="/opt/homebrew/bin/python3.12"
export PATH="$PATH:$PYTHON_PATH"

# positron
export POSITRON_PATH="/Applications/Positron.app"
export PATH="$PATH:$POSITRON_PATH"

# misc
export PATH=$HOME/bin:$PATH
export PATH=$HOME/.local/bin:$PATH

# rust / cargo
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"
# ----------------- PATH END -----------------


# ----------------- BASE -----------------
export VISUAL=micro
export EDITOR=micro

# less output modification
export LESS="-FXR"

# ----------------- BASE END -----------------



# ----------------- ZSH -----------------

# Path to your oh-my-zsh installation.
export ZSH="/Users/$ME/.oh-my-zsh"

# ZSH_THEME is set in the PROMPT section at the top.

# Comment out the following line to disable automatic update without prompting.
DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Which plugins would you like to load? Standard plugins at $ZSH/plugins/ Custom plugins at $ZSH_CUSTOM/plugins/.
# Example format: plugins=(rails git textmate ruby lighthouse)
# Find list of plugins here: https://github.com/ohmyzsh/ohmyzsh/wiki/plugins
# Update plugins with `upgrade_oh_my_zsh`
plugins=(
	git-open # enables `git open` command to open git url
	aliases # enables `als` command
	git # git aliases
	docker # docker aliases
	aws # aws aliases
	web-search # enables web_search command
	jira # enables jira commands
	task # go-task completion
)

source $ZSH/oh-my-zsh.sh

# ----------------- ZSH END -----------------






# ----------------- UTIL CONFIG FILES -----------------

source ~/.on_load/aliases
source ~/.on_load/env
[[ -f ~/.private-env ]] && source ~/.private-env

# ----------------- UTIL CONFIG FILES END -----------------




# ----------------- KEYBINDINGS -----------------
# Herdr (keys.json) maps Cmd shortcuts to these sequences

bindkey '^U' backward-kill-line   # Cmd+Backspace: delete to start of line
bindkey '^[z' undo                # Cmd+Z
bindkey '^[Z' redo                # Cmd+Shift+Z

# ----------------- KEYBINDINGS END -----------------




# print out todo list
(( $+functions[catodo] )) && catodo



# Added by dbt Fusion extension (ensure dbt binary dir on PATH)
if [[ ":$PATH:" != *":/Users/eric/.local/bin:"* ]]; then
  export PATH=/Users/eric/.local/bin:"$PATH"
fi
# Added by dbt Fusion extension
alias dbtf=/Users/eric/.local/bin/dbt

# added by dae-tools installer
if [[ -f /Users/eric/.dae-deploy-scripts/zshrc-helper/zshrc-helper.zsh ]]; then
	source /Users/eric/.dae-deploy-scripts/zshrc-helper/zshrc-helper.zsh
fi


# Added by dbt installer
export PATH="$PATH:/Users/eric/.local/bin"
