From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xarcan: build with mesa-gl-headers
Date: Wed, 05 Mar 2025 13:35:49 +0000
Message-ID: <387292.patch.971bb439e075@nixpkgs.nixlore.dev>
In-Reply-To: <387292@nixpkgs.nixlore.dev>
References: <387292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387292/commits/971bb439e075ce0f75b98d968fb288299cfb9a10
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xarcan/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index bcd244f75960..39fa30efddb1 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -5,6 +5,7 @@
   arcan,
   audit,
   dbus,
+  dri-pkgconfig-stub,
   libepoxy,
   fontutil,
   libGL,
@@ -21,7 +22,7 @@
   libxkbfile,
   libxshmfence,
   libgbm,
-  mesa,
+  mesa-gl-headers,
   meson,
   nettle,
   ninja,
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalPackages: {
     arcan
     audit
     dbus
+    dri-pkgconfig-stub
     libepoxy
     fontutil
     libGL
@@ -76,7 +78,7 @@ stdenv.mkDerivation (finalPackages: {
     libxkbfile
     libxshmfence
     libgbm
-    mesa # uses dri_interface.h
+    mesa-gl-headers
     nettle
     openssl
     pixman
