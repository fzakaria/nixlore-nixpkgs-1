From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/93] gnome.gnome-notes: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:48 +0000
Message-ID: <333917.patch.3ed981036c90@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/3ed981036c9002a828efbaa101434893db00f3ea
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/apps/gnome-notes/default.nix        | 57 +++++++++----------
 1 file changed, 28 insertions(+), 29 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-notes/default.nix b/pkgs/desktops/gnome/apps/gnome-notes/default.nix
index eb3e67a47a69..80c94c76afd3 100644
--- a/pkgs/desktops/gnome/apps/gnome-notes/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-notes/default.nix
@@ -1,29 +1,30 @@
-{ stdenv
-, lib
-, meson
-, ninja
-, gettext
-, fetchurl
-, fetchpatch
-, pkg-config
-, wrapGAppsHook3
-, itstool
-, desktop-file-utils
-, python3
-, glib
-, gtk3
-, evolution-data-server
-, gnome-online-accounts
-, json-glib
-, libuuid
-, curl
-, libhandy
-, webkitgtk
-, gnome
-, adwaita-icon-theme
-, libxml2
-, gsettings-desktop-schemas
-, tracker
+{
+  stdenv,
+  lib,
+  meson,
+  ninja,
+  gettext,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  wrapGAppsHook3,
+  itstool,
+  desktop-file-utils,
+  python3,
+  glib,
+  gtk3,
+  evolution-data-server,
+  gnome-online-accounts,
+  json-glib,
+  libuuid,
+  curl,
+  libhandy,
+  webkitgtk,
+  gnome,
+  adwaita-icon-theme,
+  libxml2,
+  gsettings-desktop-schemas,
+  tracker,
 }:
 
 stdenv.mkDerivation rec {
@@ -78,9 +79,7 @@ stdenv.mkDerivation rec {
     adwaita-icon-theme
   ];
 
-  mesonFlags = [
-    "-Dupdate_mimedb=false"
-  ];
+  mesonFlags = [ "-Dupdate_mimedb=false" ];
 
   passthru = {
     updateScript = gnome.updateScript {
