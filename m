From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Mon, 15 Sep 2025 04:36:43 +0000
Message-ID: <410629.rc2347856614@nixpkgs.nixlore.dev>
In-Reply-To: <410629.rc2116477915@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.rc2116477915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2347856614
X-GitHub-Login: suominen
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

Removed, but it would be nice to understand if there is some rule about comments, so that this is not just an arbitrary demand.
