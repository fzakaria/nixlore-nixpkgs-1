From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove printed 'ls'
Date: Mon, 01 Jul 2024 18:10:06 +0000
Message-ID: <323628.rc1661386511@nixpkgs.nixlore.dev>
In-Reply-To: <323628.rc1660298700@nixpkgs.nixlore.dev>
References: <323628@nixpkgs.nixlore.dev> <323628.rc1660298700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323628#discussion_r1661386511
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -150,7 +150,6 @@ rec {
>      echo '\documentclass{article}' > main.tex
>  
>      ${nvim_with_ftplugin}/bin/nvim main.tex -c "set ft?" -c quit
> -    ls -l $TMPDIR

maybe `echo "TMPDIR: $TMPDIR"` is enough?
