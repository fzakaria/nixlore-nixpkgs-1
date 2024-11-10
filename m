From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkquake: 1.31.2 -> 1.31.3
Date: Sun, 10 Nov 2024 08:15:51 +0000
Message-ID: <354942.patch.872d4bf33ed0@nixpkgs.nixlore.dev>
In-Reply-To: <354942@nixpkgs.nixlore.dev>
References: <354942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354942/commits/872d4bf33ed0c7998c7726b295ba8c445cf25b3d
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 10c647fb17aa..4c84267c1d4c 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -1,33 +1,33 @@
 {
-  lib,
-  stdenv,
+  SDL2,
   fetchFromGitHub,
-  meson,
-  ninja,
-  glslang,
-  pkg-config,
   flac,
-  libopus,
-  opusfile,
-  makeWrapper,
-  SDL2,
+  glslang,
   gzip,
+  lib,
+  libmpg123,
+  libopus,
   libvorbis,
-  libmad,
+  makeWrapper,
+  meson,
+  moltenvk,
+  ninja,
+  opusfile,
+  pkg-config,
+  stdenv,
   vulkan-headers,
   vulkan-loader,
-  moltenvk,
 }:
 
 stdenv.mkDerivation rec {
   pname = "vkquake";
-  version = "1.31.2";
+  version = "1.31.3";
 
   src = fetchFromGitHub {
     owner = "Novum";
     repo = "vkQuake";
     rev = version;
-    sha256 = "sha256-7JE1KBavZt8u55KpWMmQOJJuxlW99ICnaQI4MbTgGdw=";
+    sha256 = "sha256-VqTfcwt6/VTotD2Y7x7WiVwISRGOLfmMWh6EO5DSMX4=";
   };
 
   nativeBuildInputs = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     SDL2
     flac
     gzip
-    libmad
+    libmpg123
     libopus
     libvorbis
     opusfile
