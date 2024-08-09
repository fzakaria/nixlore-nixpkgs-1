From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycddl: 0.6.1 -> 0.6.3
Date: Fri, 09 Aug 2024 18:07:02 +0000
Message-ID: <333502.rc1711930065@nixpkgs.nixlore.dev>
In-Reply-To: <333502.patch.11055104f223@nixpkgs.nixlore.dev>
References: <333502@nixpkgs.nixlore.dev> <333502.patch.11055104f223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333502#discussion_r1711930065
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pycddl";
> -  version = "0.6.1";
> +  version = "0.6.3";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
