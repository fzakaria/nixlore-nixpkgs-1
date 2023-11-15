From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add missing gstreamer dependencies
Date: Wed, 15 Nov 2023 19:11:59 +0000
Message-ID: <267722.rc1394665911@nixpkgs.nixlore.dev>
In-Reply-To: <267722.rc1394654839@nixpkgs.nixlore.dev>
References: <267722@nixpkgs.nixlore.dev> <267722.rc1394654839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267722#discussion_r1394665911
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

virt-viewer has the hook

https://github.com/NixOS/nixpkgs/blob/d4b5a67bbe9ef750bd2fdffd4cad400dd5553af8/pkgs/applications/virtualization/virt-viewer/default.nix#L32
