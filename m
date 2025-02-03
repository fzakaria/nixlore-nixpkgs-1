From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.crate: 1.0.1 -> 2.0.0
Date: Mon, 03 Feb 2025 15:44:01 +0000
Message-ID: <379085.rc1939609662@nixpkgs.nixlore.dev>
In-Reply-To: <379085.patch.5e4fcd8b7e3c@nixpkgs.nixlore.dev>
References: <379085@nixpkgs.nixlore.dev> <379085.patch.5e4fcd8b7e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379085#discussion_r1939609662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
> @@ -13,34 +13,31 @@
> [...]
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-lDMm7FkdSgvyN0gxmZZHd9WbSXPZUeil15MzWO3uyns=";
> +  # pypi archive does not have tests

```suggestion
```
