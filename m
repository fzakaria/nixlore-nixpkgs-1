From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 09 Dec 2024 20:07:58 +0000
Message-ID: <357053.rc1876690927@nixpkgs.nixlore.dev>
In-Reply-To: <357053.rc1857135284@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.rc1857135284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1876690927
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/remove-signature.sh b/pkgs/development/compilers/fpc/remove-signature.sh
> @@ -1,3 +1 @@
> -source $stdenv/setup
> -
>  codesign_allocate -r -i "$1" -o "$1"

Tested `fpc` works after the change as expected. Squashed into the commit before.
