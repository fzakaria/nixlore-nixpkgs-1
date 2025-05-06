From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.inkbird-ble: 0.10.1 -> 0.13.0
Date: Tue, 06 May 2025 16:06:34 +0000
Message-ID: <399678.rc2075803715@nixpkgs.nixlore.dev>
In-Reply-To: <399678.patch.ba9ef5d509ff@nixpkgs.nixlore.dev>
References: <399678@nixpkgs.nixlore.dev> <399678.patch.ba9ef5d509ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399678#discussion_r2075803715
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inkbird-ble/default.nix b/pkgs/development/python-modules/inkbird-ble/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "inkbird-ble";
> -  version = "0.10.1";
> +  version = "0.13.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.11";
```
