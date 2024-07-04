From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-examples: 0.0.10 -> 0.0.12
Date: Thu, 04 Jul 2024 13:55:20 +0000
Message-ID: <324548.rc1665749738@nixpkgs.nixlore.dev>
In-Reply-To: <324548.patch.b0df19c067d1@nixpkgs.nixlore.dev>
References: <324548@nixpkgs.nixlore.dev> <324548.patch.b0df19c067d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324548#discussion_r1665749738
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
> @@ -14,29 +13,18 @@
> [...]
>  buildPythonPackage rec {
>    pname = "pytest-examples";
> -  version = "0.0.10";
> -  format = "pyproject";
> +  version = "0.0.12";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.7";
```
