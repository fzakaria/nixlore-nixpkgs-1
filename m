From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requirements-parser: 0.11.0 -> 0.13.0
Date: Sun, 25 May 2025 02:31:43 +0000
Message-ID: <410485.rc2106066278@nixpkgs.nixlore.dev>
In-Reply-To: <410485.patch.ca8260a9b5c2@nixpkgs.nixlore.dev>
References: <410485@nixpkgs.nixlore.dev> <410485.patch.ca8260a9b5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410485#discussion_r2106066278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requirements-parser/default.nix b/pkgs/development/python-modules/requirements-parser/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "requirements-parser";
> -  version = "0.11.0";
> +  version = "0.13.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
or remove
