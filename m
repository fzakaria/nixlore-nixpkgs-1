From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.trectools: 0.0.49 -> 0.0.50
Date: Sat, 18 Jan 2025 16:11:17 +0000
Message-ID: <373708.rc1921098710@nixpkgs.nixlore.dev>
In-Reply-To: <373708.patch.29f35b5482bc@nixpkgs.nixlore.dev>
References: <373708@nixpkgs.nixlore.dev> <373708.patch.29f35b5482bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373708#discussion_r1921098710
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
> @@ -12,29 +12,31 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "trectools";
> -  version = "0.0.49";
> -  format = "setuptools";
> +  version = "0.0.50";
> +  build-system = [ setuptools ];

Move this before dependencies.
