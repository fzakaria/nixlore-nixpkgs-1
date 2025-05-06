From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiovodafone: 0.9.0 -> 0.11.0
Date: Tue, 06 May 2025 15:32:53 +0000
Message-ID: <401806.rc2075740902@nixpkgs.nixlore.dev>
In-Reply-To: <401806.patch.8ae7b882ad47@nixpkgs.nixlore.dev>
References: <401806@nixpkgs.nixlore.dev> <401806.patch.8ae7b882ad47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401806#discussion_r2075740902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiovodafone";
> -  version = "0.9.0";
> +  version = "0.11.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.12";
```
