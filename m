From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Sat, 10 Aug 2024 21:41:14 +0000
Message-ID: <333314.rc1712747496@nixpkgs.nixlore.dev>
In-Reply-To: <333314.patch.9cfd6f5984ce@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev> <333314.patch.9cfd6f5984ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#discussion_r1712747496
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/bonmin/default.nix b/pkgs/development/libraries/science/math/bonmin/default.nix
> @@ -35,20 +39,34 @@ stdenv.mkDerivation rec {
>      bzip2
>      cbc
>      clp
> +    coin-utils
>      ipopt
>      lapack
>      libamplsolver
> +    osi

Same as this change - it'd be nice to explain in a comment what do these new deps add.
