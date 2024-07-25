From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: added setuptools dependency
Date: Thu, 25 Jul 2024 15:32:55 +0000
Message-ID: <329925.rc1691675220@nixpkgs.nixlore.dev>
In-Reply-To: <329925.patch.72194fcdcaa1@nixpkgs.nixlore.dev>
References: <329925@nixpkgs.nixlore.dev> <329925.patch.72194fcdcaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329925#discussion_r1691675220
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -95,6 +95,7 @@ buildPythonPackage rec {
>      requests
>      scikit-learn
>      scipy
> +    setuptools

```suggestion
    setuptools # https://github.com/mlflow/mlflow/issues/11330
```
