From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/93] gnome.gnome-remote-desktop: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:09 +0000
Message-ID: <333917.patch.591060cf881a@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/591060cf881adea044a03b1e28f1d8fdd6b3f8cb
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core/gnome-remote-desktop/default.nix     | 63 ++++++++++---------
 1 file changed, 32 insertions(+), 31 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
index 1c88978fcd75..2d80375c167f 100644
--- a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
@@ -1,31 +1,32 @@
-{ stdenv
-, lib
-, fetchurl
-, cairo
-, meson
-, ninja
-, pkg-config
-, python3
-, asciidoc
-, wrapGAppsHook3
-, glib
-, libei
-, libepoxy
-, libdrm
-, nv-codec-headers-11
-, pipewire
-, systemd
-, libsecret
-, libnotify
-, libopus
-, libxkbcommon
-, gdk-pixbuf
-, freerdp3
-, fdk_aac
-, tpm2-tss
-, fuse3
-, gnome
-, polkit
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cairo,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  asciidoc,
+  wrapGAppsHook3,
+  glib,
+  libei,
+  libepoxy,
+  libdrm,
+  nv-codec-headers-11,
+  pipewire,
+  systemd,
+  libsecret,
+  libnotify,
+  libopus,
+  libxkbcommon,
+  gdk-pixbuf,
+  freerdp3,
+  fdk_aac,
+  tpm2-tss,
+  fuse3,
+  gnome,
+  polkit,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
   version = "46.4";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-remote-desktop/${lib.versions.major version}/gnome-remote-desktop-${version}.tar.xz";
     hash = "sha256-KLwH6W2qFJy45NCldN8KLObsbOZHutyGFUzmEoIsxR4=";
   };
 
@@ -80,8 +81,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-remote-desktop";
+      attrPath = "gnome.gnome-remote-desktop";
     };
   };
 
