From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Sun, 01 Dec 2024 18:06:31 +0000
Message-ID: <357053.rc1864971170@nixpkgs.nixlore.dev>
In-Reply-To: <357053.rc1857135284@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.rc1857135284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1864971170
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/remove-signature.sh b/pkgs/development/compilers/fpc/remove-signature.sh
> @@ -1,3 +1 @@
> -source $stdenv/setup
> -
>  codesign_allocate -r -i "$1" -o "$1"

Note to myself: `fpc` on darwin has been fixed in #359218, so test this again after a rebase.
