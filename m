From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dsda-doom: 0.29.0 -> 0.29.2
Date: Thu, 26 Jun 2025 14:13:35 +0000
Message-ID: <420253.patch.3dd0faac5107@nixpkgs.nixlore.dev>
In-Reply-To: <420253@nixpkgs.nixlore.dev>
References: <420253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420253/commits/3dd0faac5107c6f5493b034ed48499f0815007e7
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-doom/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-doom/package.nix b/pkgs/by-name/ds/dsda-doom/package.nix
index dde6e731f5c5..b9b11f7a9a40 100644
--- a/pkgs/by-name/ds/dsda-doom/package.nix
+++ b/pkgs/by-name/ds/dsda-doom/package.nix
@@ -8,7 +8,7 @@
   SDL2_image,
   fluidsynth,
   portmidi,
-  dumb,
+  libopenmpt,
   libvorbis,
   libmad,
   libGLU,
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dsda-doom";
-  version = "0.29.0";
+  version = "0.29.2";
 
   src = fetchFromGitHub {
     owner = "kraflab";
     repo = "dsda-doom";
-    rev = "v${version}";
-    hash = "sha256-mcg3GAQ90Qg7d1+/ci/XlTTF2q0tB6j+pp+Fb1Mpcao=";
+    tag = "v${version}";
+    hash = "sha256-KNF91ikLFJPjSSsoz01kwAG5aCoABFyIQ5ZzbshFlkI=";
   };
 
   sourceRoot = "${src.name}/prboom2";
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     alsa-lib
-    dumb
+    libopenmpt
     fluidsynth
     libGLU
     libmad
