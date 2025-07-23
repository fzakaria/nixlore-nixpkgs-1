From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Wed, 23 Jul 2025 16:13:31 +0000
Message-ID: <424177.rc2226075392@nixpkgs.nixlore.dev>
In-Reply-To: <424177.rc2225457637@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev> <424177.rc2225457637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#discussion_r2226075392
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  disabledTestPaths = [
> +    # Requires network access to huggingface.co
> +    "tests/test_datsets.py"
> +    "tests/test_generate.py"
> +    "tests/test_server.py"
> +    "tests/test_tokenizers.py"
> +    "tests/test_utils.py::TestUtils::test_convert"
> +    "tests/test_utils.py::TestUtils::test_load"

Ok, I thought only actual file paths could be provided to `disabledTestPaths`. TIL!
