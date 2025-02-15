From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gzdoom: add darwin support
Date: Sat, 15 Feb 2025 01:54:05 +0000
Message-ID: <382087.rc1956983377@nixpkgs.nixlore.dev>
In-Reply-To: <382087.rc1956761232@nixpkgs.nixlore.dev>
References: <382087@nixpkgs.nixlore.dev> <382087.rc1956761232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382087#discussion_r1956983377
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
> @@ -85,43 +93,75 @@ stdenv.mkDerivation rec {
> [...]
> -      desktopName = "GZDoom";
> -      comment = meta.description;
> -      icon = "gzdoom";
> -      categories = [ "Game" ];
> -    })
> -  ];
> +in
> +stdenv.mkDerivation (

I've changed it to just conditions in places of attributes. Could you look again please?
