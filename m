From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 04 Sep 2024 21:30:26 +0000
Message-ID: <336290.rc1744527073@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1740307349@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1740307349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1744527073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -95,22 +102,23 @@ buildPythonPackage {
> [...]
> +  build-system =
> +    [
> +      cython
> +      gfortran
> +      meson-python
> +      nukeReferences
> +      pythran
> +      pkg-config

https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1737995289
