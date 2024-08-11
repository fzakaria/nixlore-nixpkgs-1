From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/93] gnome.gnome-contacts: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:00 +0000
Message-ID: <333917.patch.a95a3350d889@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/a95a3350d8898839e7feecdd19929c45f9bbd438
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/core/gnome-contacts/default.nix     | 51 ++++++++++---------
 1 file changed, 26 insertions(+), 25 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-contacts/default.nix b/pkgs/desktops/gnome/core/gnome-contacts/default.nix
index 5dd008cc5c03..b06350742473 100644
--- a/pkgs/desktops/gnome/core/gnome-contacts/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-contacts/default.nix
@@ -1,27 +1,28 @@
-{ lib
-, stdenv
-, gettext
-, fetchurl
-, evolution-data-server-gtk4
-, pkg-config
-, libxslt
-, docbook-xsl-nons
-, docbook_xml_dtd_42
-, desktop-file-utils
-, gtk4
-, glib
-, libportal-gtk4
-, gnome-online-accounts
-, qrencode
-, wrapGAppsHook4
-, folks
-, libxml2
-, gnome
-, vala
-, meson
-, ninja
-, libadwaita
-, gsettings-desktop-schemas
+{
+  lib,
+  stdenv,
+  gettext,
+  fetchurl,
+  evolution-data-server-gtk4,
+  pkg-config,
+  libxslt,
+  docbook-xsl-nons,
+  docbook_xml_dtd_42,
+  desktop-file-utils,
+  gtk4,
+  glib,
+  libportal-gtk4,
+  gnome-online-accounts,
+  qrencode,
+  wrapGAppsHook4,
+  folks,
+  libxml2,
+  gnome,
+  vala,
+  meson,
+  ninja,
+  libadwaita,
+  gsettings-desktop-schemas,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +30,7 @@ stdenv.mkDerivation rec {
   version = "46.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-contacts/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-contacts/${lib.versions.major version}/gnome-contacts-${version}.tar.xz";
     hash = "sha256-cK606DWhx3+bzH5XotzCN22TvbYXVxYYJXRF9WxjcN8=";
   };
 
