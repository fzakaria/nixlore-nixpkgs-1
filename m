From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Tue, 06 Aug 2024 12:51:40 +0000
Message-ID: <330747.rc1705482717@nixpkgs.nixlore.dev>
In-Reply-To: <330747.patch.cfac36ceaafe@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev> <330747.patch.cfac36ceaafe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#discussion_r1705482717
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -54,9 +54,6 @@ buildPythonPackage rec {
>    # Remove currently broken dependency `shap`, a model explainability package.
>    # This seems quite unprincipled especially with tests not being enabled,
>    # but not mlflow has a 'skinny' install option which does not require `shap`.
> -  nativeBuildInputs = [
> -    setuptools
> -  ];

Please add this back and call it `build-system`.
