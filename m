From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 19:02:16 +0000
Message-ID: <357053.rc1857206362@nixpkgs.nixlore.dev>
In-Reply-To: <357053.rc1857135284@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.rc1857135284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857206362
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/remove-signature.sh b/pkgs/development/compilers/fpc/remove-signature.sh
> @@ -1,3 +1 @@
> -source $stdenv/setup
> -
>  codesign_allocate -r -i "$1" -o "$1"

Unfortunately, I can't verify this one. Trying to build `fpc` on darwin just fails for me with some linker error.
