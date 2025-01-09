From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spade: 0.11.0 -> 0.12.0
Date: Thu, 09 Jan 2025 16:56:36 +0000
Message-ID: <372429.patch.fe6a7e4860eb@nixpkgs.nixlore.dev>
In-Reply-To: <372429@nixpkgs.nixlore.dev>
References: <372429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372429/commits/fe6a7e4860ebdf5473fa0e354cfda86e357772d0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/spade-lang/spade/-/blob/v0.12.0/CHANGELOG.md
---
 pkgs/by-name/sp/spade/Cargo.lock  | 32 +++++++++++++++----------------
 pkgs/by-name/sp/spade/package.nix |  4 ++--
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sp/spade/Cargo.lock b/pkgs/by-name/sp/spade/Cargo.lock
index 3b6de9a3a94a..81dbb43b5b7a 100644
--- a/pkgs/by-name/sp/spade/Cargo.lock
+++ b/pkgs/by-name/sp/spade/Cargo.lock
@@ -991,7 +991,7 @@ checksum = "3c5e1a9a646d36c3599cd173a41282daf47c44583ad367b8e6837255952e5c67"
 
 [[package]]
 name = "spade"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "clap",
  "codespan",
@@ -1025,7 +1025,7 @@ dependencies = [
 
 [[package]]
 name = "spade-ast"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "itertools",
  "num",
@@ -1034,7 +1034,7 @@ dependencies = [
 
 [[package]]
 name = "spade-ast-lowering"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "itertools",
  "local-impl",
@@ -1052,7 +1052,7 @@ dependencies = [
 
 [[package]]
 name = "spade-common"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1077,7 +1077,7 @@ dependencies = [
 
 [[package]]
 name = "spade-diagnostics"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1088,7 +1088,7 @@ dependencies = [
 
 [[package]]
 name = "spade-hir"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "colored",
  "itertools",
@@ -1104,7 +1104,7 @@ dependencies = [
 
 [[package]]
 name = "spade-hir-lowering"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "colored",
  "itertools",
@@ -1125,7 +1125,7 @@ dependencies = [
 
 [[package]]
 name = "spade-macros"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -1135,7 +1135,7 @@ dependencies = [
 
 [[package]]
 name = "spade-mir"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1154,7 +1154,7 @@ dependencies = [
 
 [[package]]
 name = "spade-parser"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "codespan",
  "colored",
@@ -1172,7 +1172,7 @@ dependencies = [
 
 [[package]]
 name = "spade-python"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "color-eyre",
@@ -1201,7 +1201,7 @@ dependencies = [
 
 [[package]]
 name = "spade-simulation-ext"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "color-eyre",
@@ -1230,7 +1230,7 @@ dependencies = [
 
 [[package]]
 name = "spade-tests"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "colored",
@@ -1258,7 +1258,7 @@ dependencies = [
 
 [[package]]
 name = "spade-typeinference"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "assert_matches",
  "colored",
@@ -1278,7 +1278,7 @@ dependencies = [
 
 [[package]]
 name = "spade-types"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "num",
  "serde",
@@ -1287,7 +1287,7 @@ dependencies = [
 
 [[package]]
 name = "spade-wordlength-inference"
-version = "0.11.0"
+version = "0.12.0"
 dependencies = [
  "num",
  "spade-common",
diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 220b605f0970..f05406c70ac9 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "spade";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitLab {
     owner = "spade-lang";
     repo = "spade";
     rev = "v${version}";
-    hash = "sha256-JqKcW6xrb9XBHuwR0/EytZmYUV++N69R7wBNoHv9xJU=";
+    hash = "sha256-AarFH0D0ApZ+i6qtKy7zM2iwg/QeYoLwOHbg+d6Q78k=";
     # only needed for vatch, which contains test data
     fetchSubmodules = true;
   };
