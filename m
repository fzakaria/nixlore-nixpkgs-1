From: "Nojus" <contact@nojus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsec-bin: 150_95 -> 150_97c
Date: Wed, 26 Feb 2025 23:01:29 +0000
Message-ID: <385410.patch.c74ef836d0be@nixpkgs.nixlore.dev>
In-Reply-To: <385410@nixpkgs.nixlore.dev>
References: <385410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385410/commits/c74ef836d0be78a02a0a1b3b6ea75544fe5fd65f
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/parsec/bin.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index a1aa2bf422ed..e1ebad558ae1 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -17,7 +17,7 @@
   libXfixes,
   libpulseaudio,
   libva,
-  ffmpeg_6,
+  ffmpeg_7,
   libpng,
   libjpeg8,
   curl,
@@ -27,11 +27,11 @@
 
 stdenvNoCC.mkDerivation {
   pname = "parsec-bin";
-  version = "150_95";
+  version = "150_97c";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20240725203323/https://builds.parsec.app/package/parsec-linux.deb";
-    sha256 = "sha256-9F56u+jYj2CClhbnGlLi65FxS1Vq00coxwu7mjVTY1w=";
+    url = "https://web.archive.org/web/20250226223019/https://builds.parsec.app/package/parsec-linux.deb";
+    sha256 = "sha256-8Wkbo6l1NGBPX2QMJszq+u9nLM96tu7WYRTQq6/CzM8=";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ stdenvNoCC.mkDerivation {
     alsa-lib
     libpulseaudio
     libva
-    ffmpeg_6
+    ffmpeg_7
     libpng
     libjpeg8
     curl
