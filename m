From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pano: 22 -> v23-alpha3
Date: Sat, 16 Nov 2024 16:49:17 +0000
Message-ID: <352899.rc1845075727@nixpkgs.nixlore.dev>
In-Reply-To: <352899.patch.b51666b2cc4e@nixpkgs.nixlore.dev>
References: <352899@nixpkgs.nixlore.dev> <352899.patch.b51666b2cc4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352899#discussion_r1845075727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/pano_at_elhan.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/pano_at_elhan.io.patch
> @@ -1,27 +0,0 @@
> [...]
> -@@ -1,3 +1,4 @@
> -+import './__nix-prepend-search-paths.js';
> - import Gio from 'gi://Gio';
> - import GLib from 'gi://GLib';
> - import Shell from 'gi://Shell';
> -diff --git a/prefs.js b/prefs.js
> -index 5dd94eb..634b2ef 100644
> ---- a/prefs.js

Do the preferences still work?
