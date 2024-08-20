From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Tue, 20 Aug 2024 11:53:59 +0000
Message-ID: <335545.rc1723183417@nixpkgs.nixlore.dev>
In-Reply-To: <335545.patch.d1d8d02beace@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev> <335545.patch.d1d8d02beace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#discussion_r1723183417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "StreamController";
> +      desktopName = "StreamController";
> +      exec = "streamcontroller";
> +      icon = "${src}/flatpak/icon_256.png";

Please copy the icon to the correct location and reference the filename here https://github.com/NixOS/nixpkgs/blob/21576aba43e604a95cc45c25248f39f3989ebe36/pkgs/applications/audio/jamesdsp/default.nix#L78-L79
