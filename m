From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.recipe-scrapers: 15.4.0 -> 15.6.0
Date: Sun, 23 Feb 2025 22:48:07 +0000
Message-ID: <384609.rc1966917154@nixpkgs.nixlore.dev>
In-Reply-To: <384609.rc1966891883@nixpkgs.nixlore.dev>
References: <384609@nixpkgs.nixlore.dev> <384609.rc1966891883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384609#discussion_r1966917154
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

There's been no changes to nixpkgs-update which would cause this https://github.com/nix-community/nixpkgs-update/commits/main
https://github.com/search?q=repo%3Anix-community%2Fnixpkgs-update%20%2Fsrc.tag%2F&type=code

`python3Packages.recipe-scrapers.passthru.updateScript` did this https://github.com/NixOS/nixpkgs/blob/794d83cb94e9e9e7ac8d340829d379ce4a472fce/pkgs/by-name/up/update-python-libraries/update-python-libraries.py#L503
