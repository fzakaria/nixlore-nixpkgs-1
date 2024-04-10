From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: unstable-2022-02-03 -> 1.5
Date: Wed, 10 Apr 2024 13:16:08 +0000
Message-ID: <303030.rc1559419973@nixpkgs.nixlore.dev>
In-Reply-To: <303030.rc1559058544@nixpkgs.nixlore.dev>
References: <303030@nixpkgs.nixlore.dev> <303030.rc1559058544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303030#discussion_r1559419973
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -1,4 +1,4 @@
> -{ config, lib, stdenv, fetchurl, fetchsvn, pkg-config, freetype, yasm, ffmpeg_4
> +{ config, lib, stdenv, fetchurl, pkg-config, freetype, yasm, ffmpeg_4

i am fine with doing it here: compile error was fixed here svn://svn.mplayerhq.hu/mplayer/trunk@38361 i tried it and it seems to work
