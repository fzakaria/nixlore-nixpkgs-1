From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Tue, 06 Aug 2024 12:52:49 +0000
Message-ID: <330747.rc1705484302@nixpkgs.nixlore.dev>
In-Reply-To: <330747.patch.cfac36ceaafe@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev> <330747.patch.cfac36ceaafe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#discussion_r1705484302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -95,6 +92,7 @@ buildPythonPackage rec {
>      requests
>      scikit-learn
>      scipy
> +    setuptools

```suggestion
    setuptools # https://github.com/mlflow/mlflow/issues/11330
```
