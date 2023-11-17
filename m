From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.shapely: rename shapely18 to shapely_1_8
Date: Fri, 17 Nov 2023 16:00:14 +0000
Message-ID: <268130.patch.8b5d46f1ce15@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130/commits/8b5d46f1ce15b75312c17b999a47fdd351a3b0a9
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix  | 4 ++--
 pkgs/top-level/python-packages.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 9d6d8375e634..886cca973837 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -16,7 +16,7 @@
 , pcbnew-transition
 , pybars3
 , versioneer
-, shapely18
+, shapely_1_8
 }:
 let
   solidpython = callPackage ./solidpython { };
@@ -46,7 +46,7 @@ buildPythonApplication rec {
     pcbnew-transition
     pybars3
     # https://github.com/yaqwsx/KiKit/issues/574
-    shapely18
+    shapely_1_8
     # https://github.com/yaqwsx/KiKit/issues/576
     solidpython
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cebbd1d18198..85771452287d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12933,7 +12933,7 @@ self: super: with self; {
 
   shapely = callPackage ../development/python-modules/shapely { };
 
-  shapely18 = callPackage ../development/python-modules/shapely/1.8.nix { };
+  shapely_1_8 = callPackage ../development/python-modules/shapely/1.8.nix { };
 
   shaperglot = callPackage ../development/python-modules/shaperglot { };
 
