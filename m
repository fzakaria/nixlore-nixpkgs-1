From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 3.1.4 -> 3.1.5
Date: Thu, 15 May 2025 14:32:54 +0000
Message-ID: <406820.rc2091335323@nixpkgs.nixlore.dev>
In-Reply-To: <406820.patch.35e29819e3cc@nixpkgs.nixlore.dev>
References: <406820@nixpkgs.nixlore.dev> <406820.patch.35e29819e3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406820#discussion_r2091335323
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
> @@ -79,7 +78,6 @@ stdenv.mkDerivation rec {
>        SDL2_image
>        SDL2_ttf
>        SDL2_gfx
> -      libX11 # can be removed when https://github.com/freeciv/freeciv/commit/00a9d69fa38d8618893e1eaad2830abb395ef25b is tagged, likely in 3.2.0

Confirmed included in this release as https://github.com/freeciv/freeciv/commit/a73590ea2cfdd8c98342ed8b44e0d3050a0fd7b1
