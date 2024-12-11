From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calf: format
Date: Wed, 11 Dec 2024 07:01:47 +0000
Message-ID: <364140.patch.90f8d8da312d@nixpkgs.nixlore.dev>
In-Reply-To: <364140@nixpkgs.nixlore.dev>
References: <364140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364140/commits/90f8d8da312d1db7b20bb6abed54ea9a35790617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/calf/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/calf/default.nix b/pkgs/applications/audio/calf/default.nix
index 36b6bf4d3de7..e35471d223fb 100644
--- a/pkgs/applications/audio/calf/default.nix
+++ b/pkgs/applications/audio/calf/default.nix
@@ -14,7 +14,6 @@
   lv2,
   pkg-config,
 }:
-
 stdenv.mkDerivation rec {
   pname = "calf";
   version = "0.90.3";
@@ -32,6 +31,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     cairo
     expat
@@ -45,12 +45,12 @@ stdenv.mkDerivation rec {
     lv2
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://calf-studio-gear.org";
     description = "Set of high quality open source audio plugins for musicians";
-    license = licenses.lgpl2;
+    license = lib.licenses.lgpl2;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "calfjackhost";
   };
 }
