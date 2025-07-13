From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Sun, 13 Jul 2025 05:24:36 +0000
Message-ID: <424177.rc2203163324@nixpkgs.nixlore.dev>
In-Reply-To: <424177.rc2199354602@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev> <424177.rc2199354602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#discussion_r2203163324
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    description = "Run LLMs with MLX";
> +    homepage = "https://github.com/ml-explore/mlx-lm.git";
> +    license = lib.licenses.mit;
> +    platforms = [
> +      "aarch64-darwin"
> +    ];

MLX: An array framework for Apple silicon

As they say on their GitHub page, that's why just this platform
