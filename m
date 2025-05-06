From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyatmo: 8.1.0 -> 9.0.0
Date: Tue, 06 May 2025 16:08:58 +0000
Message-ID: <395670.rc2075807808@nixpkgs.nixlore.dev>
In-Reply-To: <395670.patch.93190ee3a52e@nixpkgs.nixlore.dev>
References: <395670@nixpkgs.nixlore.dev> <395670.patch.93190ee3a52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395670#discussion_r2075807808
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyatmo/default.nix b/pkgs/development/python-modules/pyatmo/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyatmo";
> -  version = "8.1.0";
> +  version = "9.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

```suggestion
  disabled = pythonOlder "3.11";
```
