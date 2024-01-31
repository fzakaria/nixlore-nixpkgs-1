From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycaption: 2.2.1 -> 2.2.2
Date: Wed, 31 Jan 2024 04:17:55 +0000
Message-ID: <285176.rc1472285313@nixpkgs.nixlore.dev>
In-Reply-To: <285176.patch.ed0bd6bb553e@nixpkgs.nixlore.dev>
References: <285176@nixpkgs.nixlore.dev> <285176.patch.ed0bd6bb553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285176#discussion_r1472285313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pycaption";
> -  version = "2.2.1";
> +  version = "2.2.2";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
