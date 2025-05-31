From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd: add OpenGL, OpusFile and LZO as dependencies
Date: Sat, 31 May 2025 20:25:02 +0000
Message-ID: <412757.patch.72159abfb412@nixpkgs.nixlore.dev>
In-Reply-To: <412757@nixpkgs.nixlore.dev>
References: <412757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412757/commits/72159abfb41255783934b10348045ff1b61e8e35
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 1f797e5fbc7a..096118c54836 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -6,7 +6,9 @@
   cmake,
   pkg-config,
   SDL2,
+  libglvnd,
   libpng,
+  lzo,
   zlib,
   xz,
   freetype,
@@ -31,6 +33,7 @@
   libvorbis,
   libopus,
   libmpg123,
+  opusfile,
   pulseaudio,
   alsa-lib,
   libjack2,
@@ -80,7 +83,9 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       SDL2
+      libglvnd
       libpng
+      lzo
       xz
       zlib
       freetype
@@ -102,6 +107,7 @@ stdenv.mkDerivation rec {
       libvorbis
       libopus
       libmpg123
+      opusfile
       pulseaudio
       alsa-lib
       libjack2
