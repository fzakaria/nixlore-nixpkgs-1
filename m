From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove printed 'ls'
Date: Mon, 01 Jul 2024 20:34:00 +0000
Message-ID: <323628.rc1661513250@nixpkgs.nixlore.dev>
In-Reply-To: <323628@nixpkgs.nixlore.dev>
References: <323628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323628#discussion_r1661513250
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -248,7 +248,6 @@ in with pkgs; rec {
>      buildCommand = ''
>        export PATH=${bootstrapTools}/bin
>  
> -      ls -l

umm, this is part of bootstrapTools.test don't remove it.
