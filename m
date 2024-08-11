From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/93] gnome.atomix: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:13 +0000
Message-ID: <333917.patch.005b9b545b95@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/005b9b545b95cb888b3930a31d368154a2e7e6af
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/games/atomix/default.nix | 29 ++++++++++----------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/gnome/games/atomix/default.nix b/pkgs/desktops/gnome/games/atomix/default.nix
index 7b292054702b..2b6a5e72a708 100644
--- a/pkgs/desktops/gnome/games/atomix/default.nix
+++ b/pkgs/desktops/gnome/games/atomix/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchurl
-, meson
-, ninja
-, pkg-config
-, wrapGAppsHook3
-, python3
-, gettext
-, gnome
-, glib
-, gtk3
-, libgnome-games-support
-, gdk-pixbuf
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  python3,
+  gettext,
+  gnome,
+  glib,
+  gtk3,
+  libgnome-games-support,
+  gdk-pixbuf,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
