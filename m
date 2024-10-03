From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin-movie-reborn: pin FFmpeg 6
Date: Thu, 03 Oct 2024 20:42:46 +0000
Message-ID: <346241.patch.7d01328ba028@nixpkgs.nixlore.dev>
In-Reply-To: <346241@nixpkgs.nixlore.dev>
References: <346241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346241/commits/7d01328ba0288f71f6c538c2e541634cbb21f2dd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is not yet ready for FFmpeg 7.
---
 pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix b/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix
index cb87e366304e..be2af30cc3a2 100644
--- a/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix
@@ -15,7 +15,7 @@
   qtdbusextended,
   gsettings-qt,
   elfutils,
-  ffmpeg,
+  ffmpeg_6,
   ffmpegthumbnailer,
   mpv,
   xorg,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
       qtmpris
       gsettings-qt
       elfutils
-      ffmpeg
+      ffmpeg_6
       ffmpegthumbnailer
       xorg.libXtst
       xorg.libXdmcp
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
     "--prefix LD_LIBRARY_PATH : ${
       lib.makeLibraryPath [
         mpv
-        ffmpeg
+        ffmpeg_6
         ffmpegthumbnailer
         gst_all_1.gstreamer
         gst_all_1.gst-plugins-base
