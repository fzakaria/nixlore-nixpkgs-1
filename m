From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] enlightenment.efl: use mesa-gl-headers
Date: Wed, 19 Feb 2025 17:13:00 +0000
Message-ID: <383432.patch.e3d253138dbb@nixpkgs.nixlore.dev>
In-Reply-To: <383432@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432/commits/e3d253138dbbec8d6981ce17672ac8a35e292970
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 6e7b77e2089d..fc5853479f46 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -27,6 +27,7 @@
   jbig2dec,
   libGL,
   libdrm,
+  libgbm,
   libinput,
   libjpeg,
   libpng,
@@ -40,7 +41,7 @@
   libxkbcommon,
   lua,
   lz4,
-  mesa,
+  mesa-gl-headers,
   mint-x-icons,
   openjpeg,
   openssl,
@@ -91,7 +92,7 @@ stdenv.mkDerivation rec {
     libsndfile
     libtiff
     lz4
-    mesa # actually uses eglmesaext
+    mesa-gl-headers
     openssl
     systemd
     udev
@@ -118,6 +119,7 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme # for the icon theme
     jbig2dec
     libdrm
+    libgbm
     libinput
     libjpeg
     libraw
