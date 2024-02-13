From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mlflow: 2.10.2 -> 2.11.1
Date: Tue, 13 Feb 2024 22:15:51 +0000
Message-ID: <287099.rc1488652609@nixpkgs.nixlore.dev>
In-Reply-To: <287099.patch.f51256cc653c@nixpkgs.nixlore.dev>
References: <287099@nixpkgs.nixlore.dev> <287099.patch.f51256cc653c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287099#discussion_r1488652609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -38,14 +38,14 @@
>  
>  buildPythonPackage rec {
>    pname = "mlflow";
> -  version = "2.8.1";
> +  version = "2.10.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
