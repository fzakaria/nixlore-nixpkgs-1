From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pkginfo2: refactor
Date: Wed, 28 May 2025 23:41:37 +0000
Message-ID: <411883.rc2112930615@nixpkgs.nixlore.dev>
In-Reply-To: <411883.patch.086a0e655430@nixpkgs.nixlore.dev>
References: <411883@nixpkgs.nixlore.dev> <411883.patch.086a0e655430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411883#discussion_r2112930615
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkginfo2/default.nix b/pkgs/development/python-modules/pkginfo2/default.nix
> @@ -4,31 +4,40 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "pkginfo2";
>    version = "30.0.0";
> -  format = "setuptools";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
```
