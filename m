From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 07 Jun 2025 06:03:12 +0000
Message-ID: <404045.rc2133438726@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2133438726
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14902,6 +14902,8 @@ with pkgs;
>    amoeba-data = callPackage ../games/amoeba/data.nix { };
>  
>    anki = callPackage ../games/anki { };
> +  anki-utils = callPackage ../games/anki/addons/anki-utils.nix { };
> +  ankiAddons = recurseIntoAttrs (callPackage ../games/anki/addons { });

This doesn't match the commit messages which say `anki-addons`.
