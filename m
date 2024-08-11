From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/93] gnome.gnome-sudoku: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:31 +0000
Message-ID: <333917.patch.10a82e5f278c@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/10a82e5f278c1f73106841a62c16b158e619bec4
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/games/gnome-sudoku/default.nix      | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/desktops/gnome/games/gnome-sudoku/default.nix b/pkgs/desktops/gnome/games/gnome-sudoku/default.nix
index 39eaa426c365..1dcb1f6d5733 100644
--- a/pkgs/desktops/gnome/games/gnome-sudoku/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-sudoku/default.nix
@@ -1,22 +1,23 @@
-{ stdenv
-, lib
-, fetchurl
-, meson
-, ninja
-, vala
-, pkg-config
-, gobject-introspection
-, gettext
-, gtk4
-, gnome
-, wrapGAppsHook4
-, libadwaita
-, libgee
-, json-glib
-, qqwing
-, itstool
-, libxml2
-, desktop-file-utils
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  vala,
+  pkg-config,
+  gobject-introspection,
+  gettext,
+  gtk4,
+  gnome,
+  wrapGAppsHook4,
+  libadwaita,
+  libgee,
+  json-glib,
+  qqwing,
+  itstool,
+  libxml2,
+  desktop-file-utils,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
   version = "46.4";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-sudoku/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-sudoku/${lib.versions.major version}/gnome-sudoku-${version}.tar.xz";
     hash = "sha256-SmsMRQbolRIlOxyZO3P2QOjv2awfHrUqAkgZCHYjpKI=";
   };
 
