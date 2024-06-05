From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 11:14:17 +0000
Message-ID: <289690.rc1627550284@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623398642@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623398642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1627550284
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, texinfo6_5, libXext, xorgproto, libX11
> +{ lib, stdenv, fetchurl, texinfo_6_5, libXext, xorgproto, libX11

No.
