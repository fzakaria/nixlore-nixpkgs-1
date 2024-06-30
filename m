From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove printed 'ls'
Date: Sun, 30 Jun 2024 20:32:52 +0000
Message-ID: <323628.rc1660298700@nixpkgs.nixlore.dev>
In-Reply-To: <323628@nixpkgs.nixlore.dev>
References: <323628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323628#discussion_r1660298700
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -150,7 +150,6 @@ rec {
>      echo '\documentclass{article}' > main.tex
>  
>      ${nvim_with_ftplugin}/bin/nvim main.tex -c "set ft?" -c quit
> -    ls -l $TMPDIR

can we keep this one ? It's helpful to debug a failing test.
