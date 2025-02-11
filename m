From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Tue, 11 Feb 2025 03:45:42 +0000
Message-ID: <373248.rc1950194630@nixpkgs.nixlore.dev>
In-Reply-To: <373248.patch.c80fbada5c2b@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev> <373248.patch.c80fbada5c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#discussion_r1950194630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -5,44 +5,67 @@
> [...]
>  buildPythonPackage rec {
>    pname = "zarr";
> -  version = "2.18.3";
> -  format = "pyproject";
> +  version = "3.0.0";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.11";
```
