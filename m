From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] SDL2: 2.30.6 -> 2.30.9
Date: Sat, 02 Nov 2024 10:36:23 +0000
Message-ID: <340077.rc1826543625@nixpkgs.nixlore.dev>
In-Reply-To: <340077.rc1752241811@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev> <340077.rc1752241811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077#discussion_r1826543625
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
> @@ -189,19 +189,18 @@ stdenv.mkDerivation (finalAttrs: {
>      + "\n" +
>      ''moveToOutput bin/sdl2-config "$dev"'';
>  
> -  # SDL is weird in that instead of just dynamically linking with

Solved.
But ugly.
