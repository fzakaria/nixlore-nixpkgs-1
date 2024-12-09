From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rpds-py: 0.20.0 -> 0.22.3
Date: Mon, 09 Dec 2024 01:40:51 +0000
Message-ID: <363289.rc1875151123@nixpkgs.nixlore.dev>
In-Reply-To: <363289.patch.1e359c03f07e@nixpkgs.nixlore.dev>
References: <363289@nixpkgs.nixlore.dev> <363289.patch.1e359c03f07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363289#discussion_r1875151123
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
> @@ -13,21 +13,21 @@
> [...]
>  buildPythonPackage rec {
>    pname = "rpds-py";
> -  version = "0.20.0";
> -  format = "pyproject";
> +  version = "0.21.0";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
