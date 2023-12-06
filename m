From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tandoor-recipes: 1.5.6 -> 1.5.10
Date: Wed, 06 Dec 2023 22:31:47 +0000
Message-ID: <272557.rc1418052696@nixpkgs.nixlore.dev>
In-Reply-To: <272557.patch.7bb6e6f10b7d@nixpkgs.nixlore.dev>
References: <272557@nixpkgs.nixlore.dev> <272557.patch.7bb6e6f10b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272557#discussion_r1418052696
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -44,8 +23,8 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
>      ./media-root.patch
>      # https://github.com/TandoorRecipes/recipes/pull/2706
>      (fetchpatch {
> -      url = "https://github.com/TandoorRecipes/recipes/commit/8f66f5c3ca61751a80cc133ff4c59019d6fca406.patch";
> -      hash = "sha256-oF5YlPg1LEdLvKpxiSqjTmYPbrGquPlRIz6A05031gs=";
> +      url = "https://github.com/TandoorRecipes/recipes/commit/702c1d67d3b2d13cf471bf9daa1d2ef0f1837dec.patch";
> +      hash = "sha256-6vmtYs6b0d38Ojxxc2I7oxqpkIlyRVlhzURBOTO2VlQ=";

For the wandering reviewer: I just rebased the patch to be able to apply it to the 1.5.10 release.
