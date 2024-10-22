From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helm: nixfmt
Date: Tue, 22 Oct 2024 10:31:31 +0000
Message-ID: <350450.patch.57488cbc4691@nixpkgs.nixlore.dev>
In-Reply-To: <350450@nixpkgs.nixlore.dev>
References: <350450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350450/commits/57488cbc46917dbfe0854a1db9748f3ac60c0db0
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm/package.nix | 45 ++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/he/helm/package.nix b/pkgs/by-name/he/helm/package.nix
index b6331fd21392..183e73bcd76d 100644
--- a/pkgs/by-name/he/helm/package.nix
+++ b/pkgs/by-name/he/helm/package.nix
@@ -1,18 +1,20 @@
-{ lib, stdenv
-, fetchFromGitHub
-, fetchpatch
-, xorg
-, freetype
-, alsa-lib
-, curl
-, libjack2
-, lv2
-, pkg-config
-, libGLU
-, libGL
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  xorg,
+  freetype,
+  alsa-lib,
+  curl,
+  libjack2,
+  lv2,
+  pkg-config,
+  libGLU,
+  libGL,
 }:
 
-  stdenv.mkDerivation {
+stdenv.mkDerivation {
   version = "0.9.0";
   pname = "helm";
 
@@ -24,9 +26,20 @@
   };
 
   buildInputs = [
-    xorg.libX11 xorg.libXcomposite xorg.libXcursor xorg.libXext
-    xorg.libXinerama xorg.libXrender xorg.libXrandr
-    freetype alsa-lib curl libjack2 libGLU libGL lv2
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXinerama
+    xorg.libXrender
+    xorg.libXrandr
+    freetype
+    alsa-lib
+    curl
+    libjack2
+    libGLU
+    libGL
+    lv2
   ];
   nativeBuildInputs = [ pkg-config ];
 
