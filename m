From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir.lv2: use new src
Date: Tue, 06 Feb 2024 22:00:45 +0000
Message-ID: <286798.rc1480589095@nixpkgs.nixlore.dev>
In-Reply-To: <286798.patch.bd720a1050f3@nixpkgs.nixlore.dev>
References: <286798@nixpkgs.nixlore.dev> <286798.patch.bd720a1050f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286798#discussion_r1480589095
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ir.lv2/default.nix b/pkgs/applications/audio/ir.lv2/default.nix
> @@ -1,25 +1,24 @@
> -{ lib, stdenv, fetchFromGitHub, fftw, gtk2, lv2, libsamplerate, libsndfile, pkg-config, zita-convolver }:
> +{ lib, stdenv, fetchgit, fftw, gtk2, lv2, libsamplerate, libsndfile, pkg-config, zita-convolver }:
>  
>  stdenv.mkDerivation rec {
>    pname = "ir.lv2";
> -  version = "1.2.4";
> +  version = "unstable-2018-06-21";

```suggestion
  version = "0-unstable-2018-06-21";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
