From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.recipe-scrapers: 15.4.0 -> 15.6.0
Date: Sun, 23 Feb 2025 22:49:15 +0000
Message-ID: <384609.rc1966917441@nixpkgs.nixlore.dev>
In-Reply-To: <384609.rc1966891883@nixpkgs.nixlore.dev>
References: <384609@nixpkgs.nixlore.dev> <384609.rc1966891883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384609#discussion_r1966917441
X-GitHub-Login: Artturin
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

Also it's fine to do that since finalAttrs isn't used but someone could change it to use finalAttrs without knowing it causes issues
