From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome.gnome-remote-desktop: Sort lists alphabetically
Date: Wed, 03 Jul 2024 15:09:35 +0000
Message-ID: <324361.patch.546ca0838acd@nixpkgs.nixlore.dev>
In-Reply-To: <324361@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361/commits/546ca0838acdb5c43ddc33dbb586ddd74e8dd3f2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For easier scanning.
---
 .../gn/gnome-remote-desktop/package.nix       | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-remote-desktop/package.nix b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
index 8e777477cd33..ce35f48917fa 100644
--- a/pkgs/by-name/gn/gnome-remote-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
@@ -1,32 +1,32 @@
 {
-  stdenv,
-  lib,
-  fetchurl,
-  cairo,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
   asciidoc,
-  wrapGAppsHook3,
+  cairo,
+  fdk_aac,
+  fetchurl,
+  freerdp3,
+  fuse3,
+  gdk-pixbuf,
   glib,
+  gnome,
+  lib,
+  libdrm,
   libei,
   libepoxy,
-  libdrm,
-  nv-codec-headers-11,
-  pipewire,
-  systemd,
-  libsecret,
   libnotify,
   libopus,
+  libsecret,
   libxkbcommon,
-  gdk-pixbuf,
-  freerdp3,
-  fdk_aac,
-  tpm2-tss,
-  fuse3,
-  gnome,
+  meson,
+  ninja,
+  nv-codec-headers-11,
+  pipewire,
+  pkg-config,
   polkit,
+  python3,
+  stdenv,
+  systemd,
+  tpm2-tss,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,33 +39,33 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    asciidoc
     meson
     ninja
     pkg-config
     python3
-    asciidoc
     wrapGAppsHook3
   ];
 
   buildInputs = [
     cairo
-    freerdp3
     fdk_aac
-    tpm2-tss
+    freerdp3
     fuse3
     gdk-pixbuf # For libnotify
     glib
+    libdrm
     libei
     libepoxy
-    libdrm
-    nv-codec-headers-11
     libnotify
     libopus
     libsecret
     libxkbcommon
+    nv-codec-headers-11
     pipewire
-    systemd
     polkit # For polkit-gobject
+    systemd
+    tpm2-tss
   ];
 
   mesonFlags = [
