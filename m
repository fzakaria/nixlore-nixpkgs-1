From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sun, 02 Jun 2024 18:32:29 +0000
Message-ID: <289690.rc1623631485@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623398642@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623398642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1623631485
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, texinfo6_5, libXext, xorgproto, libX11
> +{ lib, stdenv, fetchurl, texinfo_6_5, libXext, xorgproto, libX11

Is `texinfo ? texinfo_6_5` compatible with having a default top-level texinfo version though?
