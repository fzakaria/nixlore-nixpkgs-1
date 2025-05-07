From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recipe-scrapers: 15.6.0 -> 15.7.1
Date: Wed, 07 May 2025 09:34:32 +0000
Message-ID: <404683.rc2077233568@nixpkgs.nixlore.dev>
In-Reply-To: <404683.patch.d5e59c70c04a@nixpkgs.nixlore.dev>
References: <404683@nixpkgs.nixlore.dev> <404683.patch.d5e59c70c04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404683#discussion_r2077233568
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
> @@ -64,7 +64,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Python package for scraping recipes data";
>      homepage = "https://github.com/hhursev/recipe-scrapers";
> -    changelog = "https://github.com/hhursev/recipe-scrapers/releases/tag/${version}";
> +    changelog = "https://github.com/hhursev/recipe-scrapers/releases/tag/${src.tag}";

Unless I'm mistaken, #367739 is still open. I'm opposed to using `src.tag` (even if `buildPythonPackage` doesn't _yet_ support `finalAttrs`).
