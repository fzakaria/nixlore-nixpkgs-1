From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bite-parser: 0.2.4 -> 0.2.5
Date: Sun, 27 Oct 2024 15:42:01 +0000
Message-ID: <351686.rc1818127166@nixpkgs.nixlore.dev>
In-Reply-To: <351686.patch.c7d00bca5ea1@nixpkgs.nixlore.dev>
References: <351686@nixpkgs.nixlore.dev> <351686.patch.c7d00bca5ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351686#discussion_r1818127166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bite-parser/default.nix b/pkgs/development/python-modules/bite-parser/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "bite-parser";
> -  version = "0.2.4";
> +  version = "0.2.5";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
