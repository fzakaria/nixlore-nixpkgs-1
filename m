From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: remove chewblacka as package maintainer
Date: Fri, 14 Mar 2025 19:46:14 +0000
Message-ID: <389919.patch.49c183865fc6@nixpkgs.nixlore.dev>
In-Reply-To: <389919@nixpkgs.nixlore.dev>
References: <389919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389919/commits/49c183865fc639eb934f00345536cfa820ce0fbd
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix            | 1 -
 pkgs/applications/science/math/mathematica/default.nix | 1 -
 pkgs/by-name/cl/clamtk/package.nix                     | 1 -
 pkgs/by-name/on/onedrivegui/package.nix                | 2 +-
 pkgs/by-name/re/refind/package.nix                     | 2 +-
 5 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 43defb195023..4d26bf266e5d 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -158,7 +158,6 @@ python3.pkgs.buildPythonApplication rec {
       joachifm
       np
       prusnak
-      chewblacka
     ];
     mainProgram = "electrum";
   };
diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 29e7aa77cc02..6ce5ee7a4eb0 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -78,7 +78,6 @@ callPackage ./generic.nix {
     maintainers = with maintainers; [
       herberteuler
       rafaelrc
-      chewblacka
     ];
     platforms = [ "x86_64-linux" ];
   };
diff --git a/pkgs/by-name/cl/clamtk/package.nix b/pkgs/by-name/cl/clamtk/package.nix
index 32d807ee32f7..d9f7821bad0b 100644
--- a/pkgs/by-name/cl/clamtk/package.nix
+++ b/pkgs/by-name/cl/clamtk/package.nix
@@ -90,7 +90,6 @@ perlPackages.buildPerlPackage rec {
     homepage = "https://github.com/dave-theunsub/clamtk";
     platforms = platforms.linux;
     maintainers = with maintainers; [
-      chewblacka
       ShamrockLee
     ];
   };
diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index 92ba53477e9c..d03bc1e07943 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -100,7 +100,7 @@ python3Packages.buildPythonApplication rec {
     description = "Simple GUI for Linux OneDrive Client, with multi-account support";
     mainProgram = "onedrivegui";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ chewblacka ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
index c9d351eaaae6..2b77b5b7916e 100644
--- a/pkgs/by-name/re/refind/package.nix
+++ b/pkgs/by-name/re/refind/package.nix
@@ -173,7 +173,7 @@ stdenv.mkDerivation rec {
       Linux kernels that provide EFI stub support.
     '';
     homepage = "http://refind.sourceforge.net/";
-    maintainers = with maintainers; [ chewblacka ];
+    maintainers = with maintainers; [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
