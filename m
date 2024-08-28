From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:15:54 +0000
Message-ID: <336290.rc1734054334@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1734046430@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1734046430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734054334
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -1,34 +1,41 @@
> [...]
>    cython,
>    gfortran,
>    meson-python,
>    nukeReferences,
> -  pkg-config,
>    pythran,
> -  wheel,
> +  pkg-config,

`wheel` was removed as it was useless.
`pkgs-config` was moved here because it does appear between `pythran` and `setuptools` in `build-system`.
