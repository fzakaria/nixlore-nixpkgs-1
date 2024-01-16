From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.2.6 -> 1.3.1
Date: Tue, 16 Jan 2024 22:05:44 +0000
Message-ID: <278784.rc1454112687@nixpkgs.nixlore.dev>
In-Reply-To: <278784.rc1453925396@nixpkgs.nixlore.dev>
References: <278784@nixpkgs.nixlore.dev> <278784.rc1453925396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278784#discussion_r1454112687
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36625,7 +36625,6 @@ with pkgs;
>    xdg-desktop-portal-gtk = callPackage ../development/libraries/xdg-desktop-portal-gtk { };
>  
>    xdg-desktop-portal-hyprland = callPackage ../applications/window-managers/hyprwm/xdg-desktop-portal-hyprland {
> -    stdenv = gcc13Stdenv;

the one for xdg-desktop-portal-hyprland still needs to get re-added. ofborg still hasn't gotten around to building the aarch64-linux, but seems like it will break.
