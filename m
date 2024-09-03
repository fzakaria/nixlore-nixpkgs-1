From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add additional nvidia options
Date: Tue, 03 Sep 2024 17:54:52 +0000
Message-ID: <338687.rc1742458138@nixpkgs.nixlore.dev>
In-Reply-To: <338687.rc1742019992@nixpkgs.nixlore.dev>
References: <338687@nixpkgs.nixlore.dev> <338687.rc1742019992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338687#discussion_r1742458138
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, buildPackages, removeReferencesTo, addDriverRunpath, pkg-config, perl, texinfo, texinfo6, yasm
> +{ lib, config, stdenv, buildPackages, removeReferencesTo, addDriverRunpath, pkg-config, perl, texinfo, texinfo6, yasm

I think adding that as an option would be a bit confusing, as we already support some cuda features on our full FFmpeg version.
