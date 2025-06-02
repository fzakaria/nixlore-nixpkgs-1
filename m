From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.edk2-pytool-library: 0.23.2 -> 0.23.3
Date: Mon, 02 Jun 2025 23:56:47 +0000
Message-ID: <413407.rc2122354088@nixpkgs.nixlore.dev>
In-Reply-To: <413407.patch.b30b02460358@nixpkgs.nixlore.dev>
References: <413407@nixpkgs.nixlore.dev> <413407.patch.b30b02460358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413407#discussion_r2122354088
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edk2-pytool-library/default.nix b/pkgs/development/python-modules/edk2-pytool-library/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "edk2-pytool-library";
> -  version = "0.23.2";
> +  version = "0.23.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.10";
```
according to https://github.com/tianocore/edk2-pytool-library/blob/v0.23.3/pyproject.toml#L12
