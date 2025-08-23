From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fugashi: 1.3.0 -> 1.5.1
Date: Sat, 23 Aug 2025 01:21:42 +0000
Message-ID: <419894.rc2295000813@nixpkgs.nixlore.dev>
In-Reply-To: <419894.patch.4cf147eb1045@nixpkgs.nixlore.dev>
References: <419894@nixpkgs.nixlore.dev> <419894.patch.4cf147eb1045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419894#discussion_r2295000813
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -14,19 +14,19 @@
>  
>  buildPythonPackage rec {
>    pname = "fugashi";
> -  version = "1.3.0";
> -  format = "setuptools";
> -  disabled = pythonOlder "3.7";
> +  version = "1.5.1";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
