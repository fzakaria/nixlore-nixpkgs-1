From: "damccull" <401104+damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] filebot: remove zenity and openjfx
Date: Sat, 28 Sep 2024 11:05:22 +0000
Message-ID: <345071.patch.b09e73895a33@nixpkgs.nixlore.dev>
In-Reply-To: <345071@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071/commits/b09e73895a331544cae2171513cb66fa3c029d07
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebot/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index 41505c1923ed..0868c2f1eeda 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -15,10 +15,8 @@
   glib,
   genericUpdater,
   writeShellScript,
-  openjfx,
   p7zip,
   unrar,
-  zenity,
 }:
 
 let
@@ -41,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     autoPatchelfHook
-    zenity
   ];
 
   buildInputs = [
@@ -51,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     curlWithGnuTls
     libmms
     glib
-    zenity
   ];
 
   postPatch = ''
@@ -75,10 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
           chromaprint
           libmediainfo
           openjdk17
-          openjfx
           p7zip
           unrar
-          zenity
         ]
       }
     # Expose the binary in bin to make runnable.
