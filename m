From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pysmi: 0.3.4 -> 1.4.4; python312Packages.pysnmp: 4.4.2 -> 6.2.2
Date: Sun, 01 Sep 2024 05:41:35 +0000
Message-ID: <328047.rc1739978827@nixpkgs.nixlore.dev>
In-Reply-To: <328047.patch.e00cd219645e@nixpkgs.nixlore.dev>
References: <328047@nixpkgs.nixlore.dev> <328047.patch.e00cd219645e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328047#discussion_r1739978827
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnmp/default.nix b/pkgs/development/python-modules/pysnmp/default.nix
> @@ -1,40 +1,74 @@
> [...]
> +  pytest-asyncio,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pysnmp";
> -  version = "4.4.12";
> -  format = "setuptools";
> +  version = "6.2.2";

```suggestion
  version = "6.2.5";
```
