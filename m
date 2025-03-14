From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Fri, 14 Mar 2025 15:08:41 +0000
Message-ID: <389259.rc1995751700@nixpkgs.nixlore.dev>
In-Reply-To: <389259.patch.2096eeca7b4e@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.patch.2096eeca7b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r1995751700
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -54,7 +62,7 @@ stdenv.mkDerivation rec {
>      mkdir -p "$out/etc/udev/rules.d"
>      cp ./udev.rules $out/etc/udev/rules.d/70-streamcontroller.rules
>  
> -    install -D ./flatpak/icon_256.png $out/share/icons/hicolor/256x256/apps/streamcontroller.png
> +    install -D ./flatpak/icon_256.png $out/share/icons/hicolor/256x256/apps/com.core447.StreamController.png

This name is picked up for the trayicon as well so I'm just following the upstream name
