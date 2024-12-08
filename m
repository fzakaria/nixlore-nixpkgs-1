From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pallets-sphinx-themes: 2.1.3 -> 2.3.0
Date: Sun, 08 Dec 2024 03:55:15 +0000
Message-ID: <362785.rc1874607035@nixpkgs.nixlore.dev>
In-Reply-To: <362785.patch.fcdc5ba4805b@nixpkgs.nixlore.dev>
References: <362785@nixpkgs.nixlore.dev> <362785.patch.fcdc5ba4805b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362785#discussion_r1874607035
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pallets-sphinx-themes/default.nix b/pkgs/development/python-modules/pallets-sphinx-themes/default.nix
> @@ -4,33 +4,38 @@
> [...]
> +  sphinx-notfound-page,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pallets-sphinx-themes";
> -  version = "2.1.3";
> -  format = "setuptools";
> +  version = "2.3.0";

Indicate bumping version instead of fixing build
