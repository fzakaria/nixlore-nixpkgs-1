From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiolifx-themes: 0.6.11 -> 1.0.0
Date: Mon, 09 Jun 2025 05:05:54 +0000
Message-ID: <415190.rc2135036048@nixpkgs.nixlore.dev>
In-Reply-To: <415190.patch.bdb250203a4b@nixpkgs.nixlore.dev>
References: <415190@nixpkgs.nixlore.dev> <415190.patch.bdb250203a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415190#discussion_r2135036048
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx-themes/default.nix b/pkgs/development/python-modules/aiolifx-themes/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiolifx-themes";
> -  version = "0.6.11";
> +  version = "1.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.12";
```
