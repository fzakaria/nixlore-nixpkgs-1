From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.datashader: 0.18.0 -> 0.18.1
Date: Mon, 02 Jun 2025 23:55:34 +0000
Message-ID: <413406.rc2122353216@nixpkgs.nixlore.dev>
In-Reply-To: <413406.patch.b6827f586b28@nixpkgs.nixlore.dev>
References: <413406@nixpkgs.nixlore.dev> <413406.patch.b6827f586b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413406#discussion_r2122353216
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
> @@ -24,7 +24,7 @@
>  
>  buildPythonPackage rec {
>    pname = "datashader";
> -  version = "0.18.0";
> +  version = "0.18.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
or remove
