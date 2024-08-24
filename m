From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymanopt: 2.2.0 -> 2.2.0-unstable-2024-07-10
Date: Sat, 24 Aug 2024 09:16:25 +0000
Message-ID: <336807.rc1729852148@nixpkgs.nixlore.dev>
In-Reply-To: <336807.patch.7c796f844574@nixpkgs.nixlore.dev>
References: <336807@nixpkgs.nixlore.dev> <336807.patch.7c796f844574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336807#discussion_r1729852148
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -8,20 +8,28 @@
> [...]
> +  setuptools-scm,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pymanopt";
> -  version = "2.2.0";
> -  format = "setuptools";
> +  version = "2.2.0.post20240710";

This should be `N-unstable-YYYY-MM-DD` if you are pinning a specific rev instead of a git tag. 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
