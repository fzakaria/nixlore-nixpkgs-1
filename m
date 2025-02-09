From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python312Packages.dask: 2024.12.1 -> 2025.1.0
Date: Sun, 09 Feb 2025 08:15:45 +0000
Message-ID: <380052.rc1948033737@nixpkgs.nixlore.dev>
In-Reply-To: <380052.rc1948002452@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev> <380052.rc1948002452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052#discussion_r1948033737
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
> @@ -75,37 +72,20 @@ buildPythonPackage rec {
> [...]
>      ]
>      ++ lib.optionals stdenv.isDarwin [
>        # RuntimeError: Not enough arguments provided: missing keys
> -      "tests/model_selection/test_hyperband.py"
> -      "tests/model_selection/test_incremental.py"
> -      "tests/model_selection/test_incremental_warns.py"
> -      "tests/model_selection/test_successive_halving.py"
> +      # "tests/model_selection/test_hyperband.py"

They do not need to be skipped anymore; I forgot to remove them completely.
All good now.
