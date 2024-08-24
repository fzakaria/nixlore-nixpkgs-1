From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sat, 24 Aug 2024 10:03:31 +0000
Message-ID: <264126.rc1729903162@nixpkgs.nixlore.dev>
In-Reply-To: <264126.patch.dfd8a367d7e6@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev> <264126.patch.dfd8a367d7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#discussion_r1729903162
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -9,18 +9,28 @@ assert (!blas.isILP64) && (!lapack.isILP64);
> [...]
>    src = fetchurl {
>      url = "https://www-fourier.ujf-grenoble.fr/~parisse/debian/dists/stable/main/source/giac_${version}.tar.gz";
> -    sha256 = "sha256-466jB8ZRqHkU5XCY+j0Fh7Dq/mMaOu10rHECKbtNGrs=";
> +    sha256 = "sha256-pqytFWrSWfEwQqRdRbaigGCq68s8mdgj2j8M+kclslE=";
>    };
>  
>    patches = [
> +    ./remove-old-functional-patterns.patch

Seems like your patch was upstreamed in the meantime! Thank you.

https://github.com/geogebra/giac/commit/e1f2e8899f7a579168f5565a05adf987457ddcff
https://github.com/geogebra/giac/commit/2f6ea6cd85ccc224d5ce2f8947ecbd2cc7840f1b
