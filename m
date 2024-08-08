From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bundlewrap: 4.19.0 -> 4.20.0
Date: Thu, 08 Aug 2024 14:43:54 +0000
Message-ID: <333134.rc1709669932@nixpkgs.nixlore.dev>
In-Reply-To: <333134.patch.b8115c2d0394@nixpkgs.nixlore.dev>
References: <333134@nixpkgs.nixlore.dev> <333134.patch.b8115c2d0394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333134#discussion_r1709669932
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "bundlewrap";
> -  version = "4.19.0";
> +  version = "4.20.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
