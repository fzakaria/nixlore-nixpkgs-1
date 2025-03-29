From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gst-plugins-bad: remove kate dependency
Date: Sat, 29 Mar 2025 20:03:15 +0000
Message-ID: <394423.patch.a542c8b88734@nixpkgs.nixlore.dev>
In-Reply-To: <394423@nixpkgs.nixlore.dev>
References: <394423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394423/commits/a542c8b88734347bfa63e9aa454bb61b2a49d244
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kate plugin was removed upstream in 3438b7a88085bf37dfd25ffcae941cdf7617e9dd [1].
This took effect in 1.24.x releases.

[1] https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/3438b7a88085bf37dfd25ffcae941cdf7617e9dd
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 8f676f3356b5..fb8c76b45c33 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -23,7 +23,6 @@
 , ldacbt
 , liblc3
 , libass
-, libkate
 , lrdf
 , ladspaH
 , lcms2
@@ -165,7 +164,6 @@ stdenv.mkDerivation (finalAttrs: {
     ldacbt
     liblc3
     libass
-    libkate
     webrtc-audio-processing_1
     libbs2b
     libmodplug
