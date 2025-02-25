From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mirtk: vtk -> vtk_9_2
Date: Tue, 25 Feb 2025 18:36:05 +0000
Message-ID: <385080.patch.8a975c6a46f1@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080/commits/8a975c6a46f1210af75fa9e4c450149306ed7768
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/biology/mirtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/biology/mirtk/default.nix b/pkgs/development/libraries/science/biology/mirtk/default.nix
index 6726fe3002bf..86bf1a1a93b7 100644
--- a/pkgs/development/libraries/science/biology/mirtk/default.nix
+++ b/pkgs/development/libraries/science/biology/mirtk/default.nix
@@ -9,7 +9,7 @@
   libGLU,
   fltk,
   itk,
-  vtk,
+  vtk_9_2,
   zlib,
   tbb,
 }:
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     libGLU
     python3
     tbb
-    vtk
+    vtk_9_2
     zlib
   ];
 
