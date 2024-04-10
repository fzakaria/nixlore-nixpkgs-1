From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: unstable-2022-02-03 -> 1.5
Date: Wed, 10 Apr 2024 09:43:21 +0000
Message-ID: <303030.rc1559154907@nixpkgs.nixlore.dev>
In-Reply-To: <303030.rc1559058544@nixpkgs.nixlore.dev>
References: <303030@nixpkgs.nixlore.dev> <303030.rc1559058544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303030#discussion_r1559154907
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -1,4 +1,4 @@
> -{ config, lib, stdenv, fetchurl, fetchsvn, pkg-config, freetype, yasm, ffmpeg_4
> +{ config, lib, stdenv, fetchurl, pkg-config, freetype, yasm, ffmpeg_4

ffmpeg_5 can be done as part of different PR
