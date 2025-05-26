From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.bunch: drop
Date: Mon, 26 May 2025 06:48:39 +0000
Message-ID: <410862.rc2106670249@nixpkgs.nixlore.dev>
In-Reply-To: <410862.patch.3153fa49db2f@nixpkgs.nixlore.dev>
References: <410862@nixpkgs.nixlore.dev> <410862.patch.3153fa49db2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410862#discussion_r2106670249
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bunch/default.nix b/pkgs/development/python-modules/bunch/default.nix
> @@ -3,30 +3,29 @@
> [...]
> +  python,
>  }:
>  
>  buildPythonPackage {
>    pname = "bunch";
> -  version = "unstable-2017-11-21";
> -  format = "setuptools";
> +  version = "unstable-2024-10-20";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
