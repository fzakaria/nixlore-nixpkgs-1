From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Tue, 22 Jul 2025 15:29:22 +0000
Message-ID: <424177.rc2222944807@nixpkgs.nixlore.dev>
In-Reply-To: <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev> <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#discussion_r2222944807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "tests/test_prompt_cache.py::TestPromptCache::test_trim_cache_with_generate"
> +    # RuntimeError: [metal_kernel] No GPU back-end.
> +    "tests/test_models.py::TestModels::test_bitnet"
> +  ];
> +
> +  meta = {
> +    description = "Run LLMs with MLX";
> +    homepage = "https://github.com/ml-explore/mlx-lm.git";

```suggestion
    homepage = "https://github.com/ml-explore/mlx-lm.git";
    changelog = "https://github.com/ml-explore/mlx-lm/releases/tag/v${version}";
```
