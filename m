From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 10:23:04 +0000
Message-ID: <398486.c2801240765@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2801240765
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nielsdos here you go:

[tests-output.txt](https://github.com/user-attachments/files/19733808/tests-output.txt)

edit: and my env:

Details
```
TERM_SESSION_ID=w0t0p0:B7401D96-829F-4ED7-BBCB-BF79268AA878
SSH_AUTH_SOCK=/private/tmp/com.apple.launchd.vt1WJhSBbH/Listeners
LC_TERMINAL_VERSION=3.5.13
COLORFGBG=11;15
ITERM_PROFILE=Default
XPC_FLAGS=0x0
LANG=nl_NL.UTF-8
PWD=/Users/corne/Development/php-src
SHELL=/bin/zsh
__CFBundleIdentifier=com.googlecode.iterm2
SECURITYSESSIONID=186b1
TERM_FEATURES=T3CwLrMSc7UUw9Ts3BFGsSyHNoSxF
TERM_PROGRAM_VERSION=3.5.13
TERM_PROGRAM=iTerm.app
PATH=/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/bin:/Users/corne/.local/bin:/Users/corne/.nix-profile/bin:/etc/profiles/per-user/corne/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin
LC_TERMINAL=iTerm2
COLORTERM=truecolor
COMMAND_MODE=unix2003
TERM=xterm-256color
TERMINFO_DIRS=/Users/corne/.nix-profile/share/terminfo:/etc/profiles/per-user/corne/share/terminfo:/run/current-system/sw/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/usr/share/terminfo
HOME=/Users/corne
TMPDIR=/var/folders/lc/jm9nmwz93pb66vwrth7sd6v40000gn/T/
USER=corne
XPC_SERVICE_NAME=0
LOGNAME=corne
LaunchInstanceID=3D6B40C4-9012-421E-9657-77712212C47D
__CF_USER_TEXT_ENCODING=0x0:0:0
ITERM_SESSION_ID=w0t0p0:B7401D96-829F-4ED7-BBCB-BF79268AA878
SHLVL=1
OLDPWD=/Users/corne/Development
__NIX_DARWIN_SET_ENVIRONMENT_DONE=1
EDITOR=nano
NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
PAGER=less -R
XDG_CONFIG_DIRS=/Users/corne/.nix-profile/etc/xdg:/etc/profiles/per-user/corne/etc/xdg:/run/current-system/sw/etc/xdg:/nix/var/nix/profiles/default/etc/xdg
XDG_DATA_DIRS=/Users/corne/.nix-profile/share:/etc/profiles/per-user/corne/share:/run/current-system/sw/share:/nix/var/nix/profiles/default/share
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/corne
NIX_PROFILES=/nix/var/nix/profiles/default /run/current-system/sw /etc/profiles/per-user/corne /Users/corne/.nix-profile
__HM_SESS_VARS_SOURCED=1
__HM_ZSH_SESS_VARS_SOURCED=1
ZPLUG_HOME=/Users/corne/.zplug
ZPLUG_ROOT=/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug
PERIOD=30
FPATH=/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/autoload:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/misc/completions:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/base/sources:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/base/utils:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/base/job:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/base/log:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/base/io:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/base/core:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/base/base:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/autoload/commands:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/autoload/options:/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/autoload/tags:/Users/corne/.nix-profile/share/zsh/site-functions:/Users/corne/.nix-profile/share/zsh/5.9/functions:/Users/corne/.nix-profile/share/zsh/vendor-completions:/etc/profiles/per-user/corne/share/zsh/site-functions:/etc/profiles/per-user/corne/share/zsh/5.9/functions:/etc/profiles/per-user/corne/share/zsh/vendor-completions:/run/current-system/sw/share/zsh/site-functions:/run/current-system/sw/share/zsh/5.9/functions:/run/current-system/sw/share/zsh/vendor-completions:/nix/var/nix/profiles/default/share/zsh/site-functions:/nix/var/nix/profiles/default/share/zsh/5.9/functions:/nix/var/nix/profiles/default/share/zsh/vendor-completions:/usr/local/share/zsh/site-functions:/usr/share/zsh/site-functions:/usr/share/zsh/5.9/functions
ZPLUG_THREADS=16
ZPLUG_PROTOCOL=HTTPS
ZPLUG_FILTER=fzf-tmux:fzf:peco:percol:fzy:zaw
ZPLUG_LOADFILE=/Users/corne/.zplug/packages.zsh
ZPLUG_USE_CACHE=true
ZPLUG_ERROR_LOG=/Users/corne/.zplug/.error_log
ZPLUG_BIN=/Users/corne/.zplug/bin
ZPLUG_CACHE_DIR=/Users/corne/.zplug/cache
ZPLUG_REPOS=/Users/corne/.zplug/repos
_ZPLUG_VERSION=2.4.2
_ZPLUG_URL=https://github.com/zplug/zplug
_ZPLUG_OHMYZSH=robbyrussell/oh-my-zsh
_ZPLUG_PREZTO=sorin-ionescu/prezto
_ZPLUG_AWKPATH=/nix/store/dfq0dqrvym1cwnfvxq3pnvgipr9n94as-zplug-2.4.2/share/zplug/misc/contrib
_ZPLUG_CONFIG_SUBSHELL=:
ZSH=/Users/corne/.zplug/repos/robbyrussell/oh-my-zsh
ZSH_CACHE_DIR=/Users/corne/.zplug/repos/robbyrussell/oh-my-zsh/cache/
STARSHIP_SHELL=zsh
STARSHIP_SESSION_KEY=###################
ATUIN_SESSION=###################
ATUIN_HISTORY_ID=###################
_=/etc/profiles/per-user/corne/bin/env
```
