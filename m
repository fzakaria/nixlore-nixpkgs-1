From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ch9344: 2.0 -> 0-unstable-2024-11-15
Date: Wed, 04 Dec 2024 05:17:40 +0000
Message-ID: <354536.rc1868732164@nixpkgs.nixlore.dev>
In-Reply-To: <354536.rc1868067830@nixpkgs.nixlore.dev>
References: <354536@nixpkgs.nixlore.dev> <354536.rc1868067830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354536#discussion_r1868732164
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
> @@ -34,13 +35,12 @@ stdenv.mkDerivation rec {
> [...]
> +    downloadPage = "https://github.com/WCHSoftGroup/ch9344ser_linux";
>      description = "WCH CH9344/CH348 UART driver";
>      longDescription = ''
>        A kernel module for WinChipHead CH9344/CH348 USB To Multi Serial Ports controller.
>      '';
> -    # Archive contains no license.
> -    license = licenses.unfree;
> +    license = licenses.gpl2;

`gpl2` was chosen since that's the exact match to the header's SPDX ID, even though I knew it was deprecated.
