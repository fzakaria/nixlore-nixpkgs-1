From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.garth: 0.4.47 -> 0.5.1
Date: Thu, 12 Dec 2024 14:38:08 +0000
Message-ID: <364473.rc1882266193@nixpkgs.nixlore.dev>
In-Reply-To: <364473.patch.93fd885a66d8@nixpkgs.nixlore.dev>
References: <364473@nixpkgs.nixlore.dev> <364473.patch.93fd885a66d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364473#discussion_r1882266193
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/garth/default.nix b/pkgs/development/python-modules/garth/default.nix
> @@ -13,19 +13,19 @@
>  
>  buildPythonPackage rec {
>    pname = "garth";
> -  version = "0.4.47";
> +  version = "0.5.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
