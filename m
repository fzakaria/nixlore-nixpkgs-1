From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: darwin support
Date: Fri, 05 Jul 2024 02:52:11 +0000
Message-ID: <324673.rc1666178527@nixpkgs.nixlore.dev>
In-Reply-To: <324673.patch.0da1ef93cb1c@nixpkgs.nixlore.dev>
References: <324673@nixpkgs.nixlore.dev> <324673.patch.0da1ef93cb1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324673#discussion_r1666178527
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
> @@ -88,6 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
>        benley
>        shamilton
>      ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Is there any Darwin maintainer to keep this running? 
I am tired of Darwin bitrot.
