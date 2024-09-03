From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add additional nvidia options
Date: Tue, 03 Sep 2024 12:58:41 +0000
Message-ID: <338687.rc1742019992@nixpkgs.nixlore.dev>
In-Reply-To: <338687.patch.18d3b57fa0b3@nixpkgs.nixlore.dev>
References: <338687@nixpkgs.nixlore.dev> <338687.patch.18d3b57fa0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338687#discussion_r1742019992
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, buildPackages, removeReferencesTo, addDriverRunpath, pkg-config, perl, texinfo, texinfo6, yasm
> +{ lib, config, stdenv, buildPackages, removeReferencesTo, addDriverRunpath, pkg-config, perl, texinfo, texinfo6, yasm

Many packages have a `cudaSupport ? config.cudaSupport`, i.e. `cudaSupport` is also a top-level parameter. Not sure which pattern is preferred.
