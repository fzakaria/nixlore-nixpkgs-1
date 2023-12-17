From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libpeas, libpeas2: Fix Python loader
Date: Sun, 17 Dec 2023 15:40:40 +0000
Message-ID: <273060.rc1429193765@nixpkgs.nixlore.dev>
In-Reply-To: <273060.patch.3a50e0e6cba8@nixpkgs.nixlore.dev>
References: <273060@nixpkgs.nixlore.dev> <273060.patch.3a50e0e6cba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273060#discussion_r1429193765
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/totem/default.nix b/pkgs/desktops/gnome/core/totem/default.nix
> @@ -91,9 +91,7 @@ stdenv.mkDerivation rec {
>      adwaita-icon-theme
>      gnome-desktop
>      gsettings-desktop-schemas
> -    # for plug-ins
>      python3Packages.pygobject3
> -    python3Packages.dbus-python

Yeah in xplayer packaging (as a fork of old totem) this is documented to be used for dbusservice plugin but this plugin is likely gone in new totem these days :shrug: : https://github.com/GNOME/totem/commit/166e95afd34e389121a5050cce677fb6ae90ce8a
