From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Fri, 30 May 2025 19:00:00 +0000
Message-ID: <410629.rc2116477915@nixpkgs.nixlore.dev>
In-Reply-To: <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2116477915
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -2,48 +2,66 @@
> [...]
> -  fetchpatch,
> +  fetchzip,
>    ncurses,
>    db,
>  }:
>  
> -stdenv.mkDerivation rec {
> +# XXX: sendmail?

Remove this and the other sendmail comment.
