From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 11:18:49 +0000
Message-ID: <388941.rc1989015610@nixpkgs.nixlore.dev>
In-Reply-To: <388941.patch.e8483e5d2f04@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev> <388941.patch.e8483e5d2f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#discussion_r1989015610
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -1,45 +1,66 @@
> [...]
>    numpy,
> -  pybind11,
>    pytestCheckHook,
>    pythonOlder,
> +  scikit-build-core,
> +  scipy,
>    setuptools,
> +  pytest-xdist,

Last nit: sort inputs in the order of apparition in the derivation (except `lib` which should remain at the top).
