From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/93] gnome.hitori: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:37 +0000
Message-ID: <333917.patch.b0f258443f17@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/b0f258443f172aef285b4c387dd1de5c2711e35a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/games/hitori/default.nix | 33 ++++++++++----------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/desktops/gnome/games/hitori/default.nix b/pkgs/desktops/gnome/games/hitori/default.nix
index 77cc67f41a38..b46462c8be2b 100644
--- a/pkgs/desktops/gnome/games/hitori/default.nix
+++ b/pkgs/desktops/gnome/games/hitori/default.nix
@@ -1,19 +1,20 @@
-{ stdenv
-, lib
-, fetchurl
-, meson
-, ninja
-, pkg-config
-, gnome
-, glib
-, gtk3
-, cairo
-, wrapGAppsHook3
-, libxml2
-, python3
-, gettext
-, itstool
-, desktop-file-utils
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gnome,
+  glib,
+  gtk3,
+  cairo,
+  wrapGAppsHook3,
+  libxml2,
+  python3,
+  gettext,
+  itstool,
+  desktop-file-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
