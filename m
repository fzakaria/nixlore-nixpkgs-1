From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add missing gstreamer dependencies
Date: Wed, 15 Nov 2023 19:05:32 +0000
Message-ID: <267722.rc1394659773@nixpkgs.nixlore.dev>
In-Reply-To: <267722.rc1394654839@nixpkgs.nixlore.dev>
References: <267722@nixpkgs.nixlore.dev> <267722.rc1394654839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267722#discussion_r1394659773
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
> @@ -89,16 +88,18 @@ stdenv.mkDerivation rec {
>      python3.pkgs.pyparsing
>      python3.pkgs.six
>      vala
> -    wrapGAppsHook

Removing and rebuilding yields the same result.

![20231115_20h04m53s_grim](https://github.com/NixOS/nixpkgs/assets/34864484/7bd74d86-a816-4dc6-8b31-b303d8fa062a)
