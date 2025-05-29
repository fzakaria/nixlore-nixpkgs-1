From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardugotools: 0.6.1 -> 0.6.2
Date: Thu, 29 May 2025 02:03:02 +0000
Message-ID: <411946.patch.d82afb1322cc@nixpkgs.nixlore.dev>
In-Reply-To: <411946@nixpkgs.nixlore.dev>
References: <411946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411946/commits/d82afb1322ccfbbb97dddea7bf2df6208c64dc34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardugotools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/ardugotools/package.nix b/pkgs/by-name/ar/ardugotools/package.nix
index 16191343ab64..2f87b74ef480 100644
--- a/pkgs/by-name/ar/ardugotools/package.nix
+++ b/pkgs/by-name/ar/ardugotools/package.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  version = "0.6.1";
+  version = "0.6.2";
 in
 buildGoModule {
   pname = "ardugotools";
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "randomouscrap98";
     repo = "ardugotools";
     rev = "v${version}";
-    hash = "sha256-SqeUcYa8XscwaJaCSIoZ9lEtRJ0hN01XJDyCJFX2dTc=";
+    hash = "sha256-kqFXJIHyPvm3Fq/qsojdltS99Wb4Qc/wPc6tw4n9pKs=";
   };
 
-  vendorHash = "sha256-Z9ObsS+GwVsz6ZlXCgN0WlShHzbmx4WLa/1/XLSSAAs=";
+  vendorHash = "sha256-sC47I3dKmQrF1ux+yYRyl6xB+cU1Yve/K+9wh3HQyik=";
 
   checkFlags =
     let
