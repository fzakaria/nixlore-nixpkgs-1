From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.47.0 -> 0.48.1
Date: Sat, 16 Mar 2024 23:13:32 +0000
Message-ID: <295978.c2002176748@nixpkgs.nixlore.dev>
In-Reply-To: <295978@nixpkgs.nixlore.dev>
References: <295978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295978#issuecomment-2002176748
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds in general and works but will break shell-completion for all platform (see changelog)

Result of `nixpkgs-review pr 295978` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages built:

- adl
- ani-cli
- arsenal
- arsenal.dist
- catcli
- catcli.dist
- clerk
- felix-fm
- fishPlugins.fzf-fish
- fontpreview
- fzf
- fzf-git-sh
- fzf-zsh
- fzf.man
- kakounePlugins.fzf-kak
- kns
- license-cli
- lunarvim
- mov-cli
- mov-cli.dist
- navi
- python311Packages.pyfzf
- python311Packages.pyfzf.dist
- python312Packages.pyfzf
- python312Packages.pyfzf.dist
- ripgrep-all
- spacevim
- sway-launcher-desktop
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.fuzzback
- tmuxPlugins.session-wizard
- tmuxPlugins.t-smart-tmux-session-manager
- tmuxPlugins.tmux-fzf
- unipicker
- vimPlugins.fzf-hoogle-vim
- vimPlugins.fzf-lua
- vimPlugins.fzf-vim
- vimPlugins.fzfWrapper
- vimPlugins.telescope-zoxide
- vimPlugins.vim-fzf-coauthorship
- vimPlugins.vim-zettel
- vimPlugins.zoxide-vim
- xmloscopy
- yazi
- ytfzf
- zoxide
- zsh-forgit

Not fully certain but it appears to be common to move the loading to the module as it requires eval in the users-config now?
