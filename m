From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: Rename maintainer soispha to bpeetz
Date: Sat, 22 Feb 2025 18:21:09 +0000
Message-ID: <384309.patch.5aafcb338bc4@nixpkgs.nixlore.dev>
In-Reply-To: <384309@nixpkgs.nixlore.dev>
References: <384309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384309/commits/5aafcb338bc47bfaf870cbb6a25adb235e42cb07
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/redlib.nix                                    | 2 +-
 pkgs/by-name/li/licensure/package.nix                     | 2 +-
 pkgs/by-name/mi/migra/package.nix                         | 2 +-
 pkgs/by-name/re/redlib/package.nix                        | 2 +-
 pkgs/development/python-modules/manim-slides/default.nix  | 2 +-
 pkgs/development/python-modules/schemainspect/default.nix | 2 +-
 pkgs/development/python-modules/sqlbag/default.nix        | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/redlib.nix b/nixos/tests/redlib.nix
index c3a948c43795..55bfd6be4720 100644
--- a/nixos/tests/redlib.nix
+++ b/nixos/tests/redlib.nix
@@ -3,7 +3,7 @@ import ./make-test-python.nix (
   {
     name = "redlib";
     meta.maintainers = with lib.maintainers; [
-      soispha
+      bpeetz
       Guanran928
     ];
 
diff --git a/pkgs/by-name/li/licensure/package.nix b/pkgs/by-name/li/licensure/package.nix
index 413cd0d4ebf0..8438746d5b28 100644
--- a/pkgs/by-name/li/licensure/package.nix
+++ b/pkgs/by-name/li/licensure/package.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/chasinglogic/licensure";
     license = licenses.gpl3Plus;
     mainProgram = "licensure";
-    maintainers = [ maintainers.soispha ];
+    maintainers = [ maintainers.bpeetz ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/mi/migra/package.nix b/pkgs/by-name/mi/migra/package.nix
index f911232a55d7..48fa2a1e5c07 100644
--- a/pkgs/by-name/mi/migra/package.nix
+++ b/pkgs/by-name/mi/migra/package.nix
@@ -54,6 +54,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Like diff but for PostgreSQL schemas";
     homepage = "https://github.com/djrobstep/migra";
     license = with licenses; [ unlicense ];
-    maintainers = with maintainers; [ soispha ];
+    maintainers = with maintainers; [ bpeetz ];
   };
 }
diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index c13778255085..ccef1c4376ce 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.agpl3Only;
     mainProgram = "redlib";
     maintainers = with lib.maintainers; [
-      soispha
+      bpeetz
       Guanran928
     ];
   };
diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
index bfcbbcbe874b..fba53e41110f 100644
--- a/pkgs/development/python-modules/manim-slides/default.nix
+++ b/pkgs/development/python-modules/manim-slides/default.nix
@@ -95,6 +95,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jeertmans/manim-slides";
     license = lib.licenses.mit;
     mainProgram = "manim-slides";
-    maintainers = with lib.maintainers; [ soispha ];
+    maintainers = with lib.maintainers; [ bpeetz ];
   };
 }
diff --git a/pkgs/development/python-modules/schemainspect/default.nix b/pkgs/development/python-modules/schemainspect/default.nix
index 65077eb806d8..bca42664cc18 100644
--- a/pkgs/development/python-modules/schemainspect/default.nix
+++ b/pkgs/development/python-modules/schemainspect/default.nix
@@ -108,6 +108,6 @@ buildPythonPackage rec {
     description = "Schema inspection for PostgreSQL, and potentially others";
     homepage = "https://github.com/djrobstep/schemainspect";
     license = with licenses; [ unlicense ];
-    maintainers = with maintainers; [ soispha ];
+    maintainers = with maintainers; [ bpeetz ];
   };
 }
diff --git a/pkgs/development/python-modules/sqlbag/default.nix b/pkgs/development/python-modules/sqlbag/default.nix
index 3915bf562e0f..1915296ca390 100644
--- a/pkgs/development/python-modules/sqlbag/default.nix
+++ b/pkgs/development/python-modules/sqlbag/default.nix
@@ -82,7 +82,7 @@ buildPythonPackage rec {
     description = "Handy python code for doing database things";
     homepage = "https://github.com/djrobstep/sqlbag";
     license = with licenses; [ unlicense ];
-    maintainers = with maintainers; [ soispha ];
+    maintainers = with maintainers; [ bpeetz ];
     broken = true; # Fails to build against the current flask version
   };
 }
