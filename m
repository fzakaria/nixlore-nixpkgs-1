From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: add linux support, clean up
Date: Wed, 09 Jul 2025 23:12:46 +0000
Message-ID: <423575.rc2196166925@nixpkgs.nixlore.dev>
In-Reply-To: <423575.rc2196096995@nixpkgs.nixlore.dev>
References: <423575@nixpkgs.nixlore.dev> <423575.rc2196096995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423575#discussion_r2196166925
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -72,49 +66,69 @@ let
> [...]
> +        lapack
> +      ];
>  
>      # Run the mlx Python test suite.
>      nativeCheckInputs = [
>        numpy
>        pytestCheckHook
> +      torch

If you need me to run `nixpkgs-review`, I can after my current one finishes. (Updating `scikit-learn`)
