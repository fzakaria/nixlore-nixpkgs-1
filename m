From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pdoc: 14.1.0 -> 14.2.0
Date: Tue, 19 Dec 2023 18:42:05 +0000
Message-ID: <274521.rc1431805923@nixpkgs.nixlore.dev>
In-Reply-To: <274521.patch.43f1e317aaf8@nixpkgs.nixlore.dev>
References: <274521@nixpkgs.nixlore.dev> <274521.patch.43f1e317aaf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274521#discussion_r1431805923
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
> @@ -13,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pdoc";
> -  version = "14.1.0";
> +  version = "14.2.0";
>    disabled = pythonOlder "3.8";
>  
>    format = "pyproject";

```suggestion
  pyproject = true;
```
