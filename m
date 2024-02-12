From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pylutron: 0.2.11 -> 0.2.12
Date: Mon, 12 Feb 2024 20:24:20 +0000
Message-ID: <288332.rc1486732601@nixpkgs.nixlore.dev>
In-Reply-To: <288332.patch.cab6b256b98b@nixpkgs.nixlore.dev>
References: <288332@nixpkgs.nixlore.dev> <288332.patch.cab6b256b98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288332#discussion_r1486732601
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylutron/default.nix b/pkgs/development/python-modules/pylutron/default.nix
> @@ -5,12 +5,12 @@
>  
>  buildPythonPackage rec {
>    pname = "pylutron";
> -  version = "0.2.11";
> +  version = "0.2.12";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
