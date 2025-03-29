From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gst-plugins-bad: remove xvidcore dependency
Date: Sat, 29 Mar 2025 20:03:14 +0000
Message-ID: <394423.patch.21b2f1997292@nixpkgs.nixlore.dev>
In-Reply-To: <394423@nixpkgs.nixlore.dev>
References: <394423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394423/commits/21b2f1997292f1eb84693886e8d1d4820c1b5e31
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed upstream in 9b5de053995488d5ddc78c1bf4df651101271d70 [1].
Took effect in release 1.11.1 released Jan 2017 [2].

[1] https://github.com/GStreamer/gst-plugins-bad/commit/9b5de053995488d5ddc78c1bf4df651101271d70
[2] https://github.com/GStreamer/gst-plugins-bad/releases/tag/1.11.1
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index e98da16477d3..8f676f3356b5 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -80,7 +80,6 @@
 , libva
 , wayland
 , libwebp
-, xvidcore
 , gnutls
 , mjpegtools
 , libGL
@@ -196,7 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
     srtp
     fluidsynth
     libwebp
-    xvidcore
     gnutls
     game-music-emu
     openssl
