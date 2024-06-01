From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.upcloud-api: 2.5.1 -> 2.6.0
Date: Sat, 01 Jun 2024 12:12:43 +0000
Message-ID: <316381.rc1623211652@nixpkgs.nixlore.dev>
In-Reply-To: <316381.patch.c6a0c0178d7b@nixpkgs.nixlore.dev>
References: <316381@nixpkgs.nixlore.dev> <316381.patch.c6a0c0178d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316381#discussion_r1623211652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/upcloud-api/default.nix b/pkgs/development/python-modules/upcloud-api/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "upcloud-api";
> -  version = "2.5.1";
> +  version = "2.6.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
