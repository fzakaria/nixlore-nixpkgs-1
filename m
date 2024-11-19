From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Tue, 19 Nov 2024 12:46:45 +0000
Message-ID: <356862.rc1848298326@nixpkgs.nixlore.dev>
In-Reply-To: <356862.rc1848263220@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev> <356862.rc1848263220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#discussion_r1848298326
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -1,4 +1,18 @@
> -{ lib, fetchFromGitHub, rustPlatform, alsa-lib, atk, cairo, dbus, gdk-pixbuf, glib, gtk3, pango, pkg-config, makeDesktopItem }:

Look above.
