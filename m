From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.dask: 2024.12.1 -> 2025.1.0; various fixes
Date: Tue, 11 Feb 2025 12:06:52 +0000
Message-ID: <381082.rc1950725653@nixpkgs.nixlore.dev>
In-Reply-To: <381082.patch.de4d55a5971f@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev> <381082.patch.de4d55a5971f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082#discussion_r1950725653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
> @@ -60,19 +55,35 @@ buildPythonPackage rec {
> [...]
>      numba
> -    setuptools
>      numexpr
>      pandas
>      pyarrow
>      pytest-xdist
>      pytestCheckHook
> +    setuptools

```suggestion
```
https://github.com/scikit-hep/awkward/blob/v2.7.4/header-only/examples/cython/setup.py#L5
