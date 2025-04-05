From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] meshlab: move vcg to native build inputs
Date: Sat, 05 Apr 2025 11:11:31 +0000
Message-ID: <396295.patch.94a720c49854@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295/commits/94a720c498547ed4cf610175764e6575aebc3155
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshlab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
index 952baf725407..02c320270d5a 100644
--- a/pkgs/by-name/me/meshlab/package.nix
+++ b/pkgs/by-name/me/meshlab/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     libsForQt5.wrapQtAppsHook
+    vcg # templated library
   ];
 
   buildInputs = [
@@ -89,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     xercesc
     tbb
     embree
-    vcg
     libigl
     corto
     openctm
