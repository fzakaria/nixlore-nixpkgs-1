From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] ghc: hadrian patch fix for fully_static
Date: Sun, 09 Jun 2024 16:19:45 +0000
Message-ID: <318356.rc1632346427@nixpkgs.nixlore.dev>
In-Reply-To: <318356.patch.3a0e59b841ef@nixpkgs.nixlore.dev>
References: <318356@nixpkgs.nixlore.dev> <318356.patch.3a0e59b841ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318356#discussion_r1632346427
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -13,6 +13,7 @@
>  , pkgsBuildTarget
>  , pkgsHostTarget
>  , targetPackages
> +, fetchpatch

`error: duplicate formal function argument 'fetchpatch'`

We already have it below.
