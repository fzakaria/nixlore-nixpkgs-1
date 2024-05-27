From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] supergfxctl-plasmoid: removed whitespaces
Date: Mon, 27 May 2024 21:51:47 +0000
Message-ID: <315196.patch.2d67c1170209@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/2d67c1170209ddfa0c075a66cc19ef5b3b60f483
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/supergfxctl-plasmoid/default.nix     | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
index 859a2414f358..50f7afa51389 100644
--- a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
+++ b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
@@ -1,16 +1,16 @@
 { lib,
-  stdenv, 
-  fetchFromGitLab, 
-  cmake, 
-  gcc, 
-  hicolor-icon-theme, 
-  kdePackages 
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  gcc,
+  hicolor-icon-theme,
+  kdePackages
 }:
 
 stdenv.mkDerivation rec {
   pname = "supergfxctl-plasmoid";
   version = "2.0.0";
-  
+
   src = fetchFromGitLab {
     owner = "jhyub";
     repo = pname;
@@ -21,12 +21,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
-    gcc	
+    gcc
   ];
 
-  buildInputs = [ 
+  buildInputs = [
     hicolor-icon-theme
-    kdePackages.wrapQtAppsHook 
+    kdePackages.wrapQtAppsHook
     kdePackages.kcoreaddons
     kdePackages.kconfig
     kdePackages.ki18n
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     kdePackages.ksvg
     kdePackages.libplasma
     kdePackages.full
-    kdePackages.frameworkintegration 
+    kdePackages.frameworkintegration
   ];
 
   buildPhase = ''
