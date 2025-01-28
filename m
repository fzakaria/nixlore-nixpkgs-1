From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Tue, 28 Jan 2025 14:18:09 +0000
Message-ID: <377421.rc1932251954@nixpkgs.nixlore.dev>
In-Reply-To: <377421.patch.d8fbfa958a28@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev> <377421.patch.d8fbfa958a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#discussion_r1932251954
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchurl, SDL, SDL_ttf, jack2, libmpg123, ffmpeg, cdparanoia }:

Please format with nixfmt-rfc-style
