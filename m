From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] flatpak: reorganize arguments
Date: Tue, 11 Jun 2024 23:33:26 +0000
Message-ID: <319161.patch.0949980cd29f@nixpkgs.nixlore.dev>
In-Reply-To: <319161@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161/commits/0949980cd29f2c242c3048f8297b2618e8121247
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 66 ++++++++++++++---------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index afcb3234f0e1..fc109bf50834 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -2,58 +2,58 @@
   lib,
   stdenv,
   fetchurl,
-  autoreconfHook,
-  docbook_xml_dtd_45,
-  docbook-xsl-nons,
-  which,
-  libxml2,
-  gobject-introspection,
-  gtk-doc,
-  intltool,
-  libxslt,
-  pkg-config,
-  xmlto,
-  substituteAll,
   runCommand,
-  bison,
-  xdg-dbus-proxy,
-  p11-kit,
   appstream,
+  autoreconfHook,
+  bison,
   bubblewrap,
   bzip2,
+  coreutils,
   curl,
   dbus,
+  dconf,
+  desktop-file-utils,
+  docbook_xml_dtd_45,
+  docbook-xsl-nons,
+  fuse3,
+  gettext,
   glib,
+  glib-networking,
+  gobject-introspection,
   gpgme,
+  gsettings-desktop-schemas,
+  gtk3,
+  gtk-doc,
+  hicolor-icon-theme,
+  intltool,
   json-glib,
   libarchive,
   libcap,
+  librsvg,
   libseccomp,
-  coreutils,
-  socat,
-  gettext,
-  hicolor-icon-theme,
-  shared-mime-info,
-  desktop-file-utils,
-  gtk3,
-  fuse3,
-  testers,
+  libxml2,
+  libxslt,
+  nix-update-script,
   nixosTests,
-  xz,
-  zstd,
+  nixos-icons,
   ostree,
+  p11-kit,
+  pkg-config,
   polkit,
   python3,
+  shared-mime-info,
+  socat,
+  substituteAll,
   systemd,
-  xorg,
+  testers,
   valgrind,
-  glib-networking,
+  which,
   wrapGAppsNoGuiHook,
-  dconf,
-  gsettings-desktop-schemas,
-  librsvg,
-  nix-update-script,
-  nixos-icons
+  xdg-dbus-proxy,
+  xmlto,
+  xorg,
+  xz,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
