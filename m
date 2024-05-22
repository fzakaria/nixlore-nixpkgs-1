From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoinMP: backport build fixes for musl-libc
Date: Wed, 22 May 2024 12:22:18 +0000
Message-ID: <313603.rc1609852490@nixpkgs.nixlore.dev>
In-Reply-To: <313603.patch.79d3c9abd29f@nixpkgs.nixlore.dev>
References: <313603@nixpkgs.nixlore.dev> <313603.patch.79d3c9abd29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313603#discussion_r1609852490
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/CoinMP/default.nix b/pkgs/development/libraries/CoinMP/default.nix
> @@ -9,6 +9,18 @@ stdenv.mkDerivation rec {
>      sha256 = "13d3j1sdcjzpijp4qks3n0zibk649ac3hhv88hkk8ffxrc6gnn9l";
>    };
>  
> +  patches = [
> +    # backport build fixes for pkgsMusl.CoinMP
> +    # https://github.com/coin-or/Clp/commit/b637e1d633425ae21ec041bf7f9e06f56b741de0
> +    ./0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
> +    # https://github.com/coin-or/Clp/commit/e749fe6b11a9patches/OpenMP/g006d744af2ca2691220862e3a59

Something seems to have gone wrong with some of these URLs.
