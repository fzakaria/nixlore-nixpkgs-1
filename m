From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Sat, 19 Jul 2025 18:54:27 +0000
Message-ID: <424177.rc2217415709@nixpkgs.nixlore.dev>
In-Reply-To: <424177.rc2217386441@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev> <424177.rc2217386441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#discussion_r2217415709
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "mlx_lm"
> +  ];
> +
> +  disabledTestPaths = [
> +    # ModuleNotFoundError: No module named 'datasets'
> +    "tests/test_datsets.py::TestDatasets::test_hf"
> +    # RuntimeError: [metal_kernel] No GPU back-end.
> +    "tests/test_models.py::TestModels::test_bitnet"

Right, I've added these changes, will run nixpkgs-review in the background
