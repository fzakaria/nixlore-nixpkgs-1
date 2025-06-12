From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.param: 2.2.0 -> 2.2.1
Date: Thu, 12 Jun 2025 23:48:29 +0000
Message-ID: <416284.rc2143834752@nixpkgs.nixlore.dev>
In-Reply-To: <416284.patch.bbdca1a30172@nixpkgs.nixlore.dev>
References: <416284@nixpkgs.nixlore.dev> <416284.patch.bbdca1a30172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416284#discussion_r2143834752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/param/default.nix b/pkgs/development/python-modules/param/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "param";
> -  version = "2.2.0";
> +  version = "2.2.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
```
