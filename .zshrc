# OPENSPEC:START
# OpenSpec shell completions configuration
fpath=("/Users/michael/.oh-my-zsh/custom/completions" $fpath)
autoload -Uz compinit
compinit
# OPENSPEC:END

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="/usr/local/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/michael/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

. "/Users/michael/.deno/env"
eval "$(direnv hook $SHELL)"


# deploy cdk services:
# deploy account service dev
alias da="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/account-service-cdk && pnpm package-layers && pnpm deploy:dev"
# deploy account service prod
alias dap="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/account-service-cdk && pnpm package-layers && pnpm deploy:prod"
# deploy widgets service dev
alias dw="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/widgets-service-cdk && pnpm package-layers && pnpm deploy:dev"
# deploy widgets service prod
alias dwp="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/widgets-service-cdk && pnpm package-layers && pnpm deploy:prod"
# deploy video service dev
alias dv="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/video-service-cdk && pnpm package-layers && pnpm deploy:dev"
# deploy video service prod
alias dvp="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/video-service-cdk && pnpm package-layers && pnpm deploy:prod"
# deploy media gallery service dev
alias dmg="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/media-gallery-service-cdk && pnpm package-layers && pnpm deploy:dev"
# deploy media gallery service prod
alias dmgp="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/media-gallery-service-cdk && pnpm package-layers && pnpm deploy:prod"
# deploy products service dev
alias dp="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/products-service-cdk && pnpm package-layers && pnpm deploy:dev"
# deploy products service prod
alias dpp="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/products-service-cdk && pnpm package-layers && pnpm deploy:prod"
# deploy player service dev
alias dpl="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/player-service-cdk && pnpm package-layers && pnpm deploy:dev"
# deploy player service prod
alias dplp="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/player-service-cdk && pnpm package-layers && pnpm deploy:prod"
# deploy platform ui dev
alias dui="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/front/packages/platform-ui && pnpm deploy:dev"
# deploy platform ui prod
alias duip="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/front/packages/platform-ui && pnpm deploy:prod"
# deploy admin ui dev
alias daui="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/front/packages/admin-ui && pnpm deploy:dev"
# deploy admin ui prod
alias dauip="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd ./packages/front/packages/admin-ui && pnpm deploy:prod"
# auto commit and push in cdk - deprecated because cursor generates nice commit messages now
alias com="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && git add . && git commit -m will-be-squashed && git push"
# deploy tosltoy shopify app dev
alias dsds="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd /Users/michael/Documents/localcode/tolstoy-backend-cdk/packages/front/packages/liquid/packages/tolstoy && pnpm deploy:dev:manually"
# deploy tosltoy shopify app prod
alias dsdsp="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm build && cd /Users/michael/Documents/localcode/tolstoy-backend-cdk/packages/front/packages/liquid/packages/tolstoy && pnpm deploy:prod:manually"
# deploy tosltoy shopify app both dev and prod - one after another
alias dsdsb="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk && pnpm deploy:shopify-app-both"
# quickly tosltoy shopify app dev - skip making sure dependencies are built (after simple change in widget)
alias dsdsq="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk/packages/front/packages/liquid/packages/tolstoy && pnpm deploy:dev:manually"
# quickly tosltoy shopify app prod - skip making sure dependencies are built (after simple change in widget)
alias dsdspq="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk/packages/front/packages/liquid/packages/tolstoy && pnpm deploy:prod:manually"

# start apps for dev:
# start old app
alias startapp="cd /Users/michael/Documents/localcode/tolstoy-front/packages/app && yarn start"
# start new platform
alias startplat="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk/packages/front/packages/platform-ui && pnpm start"
# start media gallery widget
alias startm="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk/packages/front/packages/liquid/packages/tolstoy/packages/media-gallery-widget && pnpm start"
# start admin ui
alias startad="cd /Users/michael/Documents/localcode/tolstoy-backend-cdk/packages/front/packages/admin-ui && pnpm start"

# other useful stuff:
# run prettier on changed files
alias prety="git diff --name-only master | grep -E '\.(ts|tsx|js|jsx|json|css|scss|html|md)$' | xargs pnpm prettier -w"
# run eslint fix on changed files
alias esfix="git diff --name-only master | grep -E '\.(ts|tsx|js|jsx|json|css|scss|html|md)$' | xargs pnpm eslint --fix"
# override omzsh gfa to force-update tags
alias gfa="git fetch --all --prune --force"
# deploy tosltoy shopify app from latest master - both envs and with all needed stuff
alias ffff="git switch master && gfa && git pull --force && pnpm i && dsdsb"
# build all and package all
alias fff="git switch master && gfa && echo 1 && git pull --force && echo 2 && pnpm i && pnpm build:all && pnpm package"
# delete all local branches that are gone from remote (do omzsh's gfa before)
alias gff="gfa && git branch -vv | awk '/: gone]/{if(\$1==\"*\" || \$1==\"+\") next; print \$1}' | xargs git branch -D --force"
# do everything to be done after a feature is done
alias imdone="git switch master && gff && fff"
# reset soft to latest master
alias resetsoftomaster="gfa && git reset --soft origin/master"
# reset hard to latest master
alias resethardomaster="gfa && git reset --hard origin/master"

# open cursor b
alias ocb="open -n /Applications/Cursor.app --args  --user-data-dir ~/cursor-profile-account-b"

alias gpf="git push --force"
export PATH="$HOME/.local/bin:$PATH"
