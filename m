From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitkraken: order attributes alphabetically
Date: Sun, 20 Apr 2025 00:18:01 +0000
Message-ID: <400203.patch.04db8541906d@nixpkgs.nixlore.dev>
In-Reply-To: <400203@nixpkgs.nixlore.dev>
References: <400203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400203/commits/04db8541906db5e2e0e1594203882ffd37c525dc
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 78 +++++++++++++--------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 8f3d34548a38..a3b747682e9a 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -1,58 +1,58 @@
 {
   lib,
   stdenv,
-  libXcomposite,
-  libgnome-keyring,
+  buildPackages,
+  copyDesktopItems,
+  fetchzip,
+  makeDesktopItem,
   makeWrapper,
-  udev,
-  curlWithGnuTls,
+  nix-update-script,
+  adwaita-icon-theme,
   alsa-lib,
-  libXfixes,
+  at-spi2-atk,
+  at-spi2-core,
   atk,
-  gtk3,
-  libXrender,
-  pango,
-  adwaita-icon-theme,
+  cacert,
   cairo,
-  freetype,
-  fontconfig,
-  libX11,
-  libXi,
-  libxcb,
-  libXext,
-  libXcursor,
-  glib,
-  libXScrnSaver,
-  libxkbfile,
-  libXtst,
-  nss,
-  nspr,
   cups,
-  fetchzip,
+  curlWithGnuTls,
+  dbus,
+  e2fsprogs,
   expat,
+  fontconfig,
+  freetype,
   gdk-pixbuf,
+  git,
+  glib,
+  gtk3,
+  krb5,
+  libGL,
+  libX11,
+  libXScrnSaver,
+  libXcomposite,
+  libXcursor,
   libXdamage,
+  libXext,
+  libXfixes,
+  libXi,
   libXrandr,
-  dbus,
-  makeDesktopItem,
-  openssl,
-  wrapGAppsHook3,
-  buildPackages,
-  at-spi2-atk,
-  at-spi2-core,
-  libuuid,
-  e2fsprogs,
-  krb5,
+  libXrender,
+  libXtst,
   libdrm,
   libgbm,
-  unzip,
-  copyDesktopItems,
-  libxshmfence,
+  libgnome-keyring,
+  libuuid,
+  libxcb,
   libxkbcommon,
-  git,
-  libGL,
+  libxkbfile,
+  libxshmfence,
+  nspr,
+  nss,
+  openssl,
+  pango,
+  udev,
+  unzip,
   zlib,
-  cacert,
 }:
 
 let
