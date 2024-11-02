From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sat, 02 Nov 2024 05:43:04 +0000
Message-ID: <351902.rc1826502709@nixpkgs.nixlore.dev>
In-Reply-To: <351902.patch.e2a21bddefb8@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.patch.e2a21bddefb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1826502709
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -51,13 +51,13 @@ in
>  
>  buildPythonPackage rec {
>    pname = "openusd";
> -  version = "24.05";
> +  version = "24.08";

```suggestion
  version = "24.08";
  pyproject = false;
```
instead of `format`
