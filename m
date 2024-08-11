From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/93] gnome.gnome-maps: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:42 +0000
Message-ID: <333917.patch.10192d932c9a@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/10192d932c9a2f712b557efa2b7965f9d129ca0e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/apps/gnome-maps/default.nix         | 55 ++++++++++---------
 1 file changed, 28 insertions(+), 27 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-maps/default.nix b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
index 7bc6880496c4..b51a1661d609 100644
--- a/pkgs/desktops/gnome/apps/gnome-maps/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
@@ -1,30 +1,31 @@
-{ stdenv
-, lib
-, fetchurl
-, meson
-, ninja
-, gettext
-, python3
-, pkg-config
-, gnome
-, glib
-, gtk4
-, gobject-introspection
-, gdk-pixbuf
-, librest_1_0
-, libgweather
-, geoclue2
-, wrapGAppsHook4
-, desktop-file-utils
-, libportal
-, libshumate
-, libsecret
-, libsoup_3
-, gsettings-desktop-schemas
-, gjs
-, libadwaita
-, geocode-glib_2
-, tzdata
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  gettext,
+  python3,
+  pkg-config,
+  gnome,
+  glib,
+  gtk4,
+  gobject-introspection,
+  gdk-pixbuf,
+  librest_1_0,
+  libgweather,
+  geoclue2,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libportal,
+  libshumate,
+  libsecret,
+  libsoup_3,
+  gsettings-desktop-schemas,
+  gjs,
+  libadwaita,
+  geocode-glib_2,
+  tzdata,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
