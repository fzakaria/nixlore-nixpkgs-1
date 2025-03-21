From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Fri, 21 Mar 2025 09:38:49 +0000
Message-ID: <391729.rc2007192202@nixpkgs.nixlore.dev>
In-Reply-To: <391729.rc2007075206@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.rc2007075206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2007192202
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +  xz,
> +  mpfr,
> +  mpfi,
> +  libmspack,
> +  libressl,
> +  pixman,
> +  libpng,
> +  poppler,

Kdepackas.poppler wrap poppler library with suffix _qt6, So cmake rule can find the correct library to link。
