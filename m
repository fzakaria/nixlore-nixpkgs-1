From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ropper: 1.3.8 -> 1.3.10
Date: Tue, 12 Nov 2024 18:29:08 +0000
Message-ID: <355042.rc1838582562@nixpkgs.nixlore.dev>
In-Reply-To: <355042.patch.a3f5de3a736f@nixpkgs.nixlore.dev>
References: <355042@nixpkgs.nixlore.dev> <355042.patch.a3f5de3a736f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355042#discussion_r1838582562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ropper/default.nix b/pkgs/development/python-modules/ropper/default.nix
> @@ -6,23 +6,26 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "ropper";
> -  version = "1.13.8";
> -  format = "setuptools";
> +  version = "1.13.10";
> +  format = "pyproject";

This should be pyproject = true
