From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.duckduckgo-search: 8.0.0 -> 8.0.2; python3Packages.primp: 14.0.0 -> 15.0.0
Date: Wed, 04 Jun 2025 01:27:14 +0000
Message-ID: <413310.rc2125242249@nixpkgs.nixlore.dev>
In-Reply-To: <413310.patch.96999641fbc3@nixpkgs.nixlore.dev>
References: <413310@nixpkgs.nixlore.dev> <413310.patch.96999641fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413310#discussion_r2125242249
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "duckduckgo-search";
> -  version = "8.0.0";
> +  version = "8.0.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
