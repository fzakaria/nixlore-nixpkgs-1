From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyamg: 5.1.0 -> 5.2.1
Date: Sun, 30 Jun 2024 13:33:50 +0000
Message-ID: <323463.rc1660182432@nixpkgs.nixlore.dev>
In-Reply-To: <323463.patch.6943f2272608@nixpkgs.nixlore.dev>
References: <323463@nixpkgs.nixlore.dev> <323463.patch.6943f2272608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323463#discussion_r1660182432
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyamg/default.nix b/pkgs/development/python-modules/pyamg/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pyamg";
> -  version = "5.1.0";
> +  version = "5.2.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
