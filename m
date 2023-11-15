From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add missing gstreamer dependencies
Date: Wed, 15 Nov 2023 19:46:28 +0000
Message-ID: <267722.rc1394716111@nixpkgs.nixlore.dev>
In-Reply-To: <267722.rc1394654839@nixpkgs.nixlore.dev>
References: <267722@nixpkgs.nixlore.dev> <267722.rc1394654839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267722#discussion_r1394716111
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

But maybe it's because gst is a dependency of either virt-viewer or virt-manager and thus removing the propagation breaks the package 🤔
