From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] media-downloader: format with nixfmt-rfc-style
Date: Sun, 16 Jun 2024 20:23:20 +0000
Message-ID: <320357.patch.d7dcb48bf4ff@nixpkgs.nixlore.dev>
In-Reply-To: <320357@nixpkgs.nixlore.dev>
References: <320357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320357/commits/d7dcb48bf4ffdc3651c97baec38a0907f0def724
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-downloader/package.nix | 29 ++++++++++----------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index a816496a258c..bb4375f467cb 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -1,12 +1,13 @@
-{ aria2
-, cmake
-, fetchFromGitHub
-, ffmpeg
-, lib
-, libsForQt5
-, python3
-, stdenv
-, yt-dlp
+{
+  aria2,
+  cmake,
+  fetchFromGitHub,
+  ffmpeg,
+  lib,
+  libsForQt5,
+  python3,
+  stdenv,
+  yt-dlp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,17 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.wrapQtAppsHook
   ];
 
-  buildInputs = [
-    libsForQt5.qtbase
-  ];
+  buildInputs = [ libsForQt5.qtbase ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [
+    "--prefix PATH : ${
+      lib.makeBinPath [
         aria2
         ffmpeg
         python3
         yt-dlp
-      ]}"
+      ]
+    }"
   ];
 
   meta = {
