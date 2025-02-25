From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] freecad: vtk -> vtk_9_2
Date: Tue, 25 Feb 2025 18:36:04 +0000
Message-ID: <385080.patch.b8fa5bc249ac@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080/commits/b8fa5bc249ac5f26b4fcbe4bbc776b28d14986f5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 642c2fdf55a4..3b1d7c172472 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -28,7 +28,7 @@
   ifcSupport ? false,
   stdenv,
   swig,
-  vtk,
+  vtk_9_2,
   wrapGAppsHook3,
   xercesc,
   yaml-cpp,
@@ -113,7 +113,7 @@ freecad-utils.makeCustomizable (
         pyyaml # (at least for) PyrateWorkbench
         scipy
         swig
-        vtk
+        vtk_9_2
         xercesc
         yaml-cpp
         zlib
