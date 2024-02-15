From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-prefetch-github: v7.0.0 -> v7.1.0
Date: Thu, 15 Feb 2024 23:00:41 +0000
Message-ID: <289125.rc1491768757@nixpkgs.nixlore.dev>
In-Reply-To: <289125.rc1491570477@nixpkgs.nixlore.dev>
References: <289125@nixpkgs.nixlore.dev> <289125.rc1491570477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289125#discussion_r1491768757
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -5,23 +5,31 @@
> [...]
> +, parameterized
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nix-prefetch-github";
> -  version = "7.0.0";
> +  version = "7.1.0";
>    format = "setuptools";

Thanks. I changed the PR accordingly.
