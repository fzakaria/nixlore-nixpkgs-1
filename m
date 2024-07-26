From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tempora: 5.6.0 -> 5.7.0
Date: Fri, 26 Jul 2024 12:52:03 +0000
Message-ID: <330141.rc1693019378@nixpkgs.nixlore.dev>
In-Reply-To: <330141.patch.d2db417d1b44@nixpkgs.nixlore.dev>
References: <330141@nixpkgs.nixlore.dev> <330141.patch.d2db417d1b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330141#discussion_r1693019378
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempora/default.nix b/pkgs/development/python-modules/tempora/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "tempora";
> -  version = "5.6.0";
> +  version = "5.7.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
