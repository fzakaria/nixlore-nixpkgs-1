From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xattr: 1.0.0 -> 1.1.0
Date: Fri, 02 Feb 2024 23:16:57 +0000
Message-ID: <285864.rc1476863637@nixpkgs.nixlore.dev>
In-Reply-To: <285864.patch.ad28f28a91a6@nixpkgs.nixlore.dev>
References: <285864@nixpkgs.nixlore.dev> <285864.patch.ad28f28a91a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285864#discussion_r1476863637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xattr/default.nix b/pkgs/development/python-modules/xattr/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "xattr";
> -  version = "1.0.0";
> +  version = "1.1.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
