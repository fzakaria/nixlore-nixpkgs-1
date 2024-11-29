From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spade: 0.10.0 -> 0.11.0
Date: Fri, 29 Nov 2024 11:36:44 +0000
Message-ID: <360110.patch.221a776add17@nixpkgs.nixlore.dev>
In-Reply-To: <360110@nixpkgs.nixlore.dev>
References: <360110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360110/commits/221a776add173eeb5848ceac70699c51ceae5bba
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/spade-lang/spade/-/blob/v0.11.0/CHANGELOG.md
---
 pkgs/by-name/sp/spade/Cargo.lock  | 33 ++++++++++++++++---------------
 pkgs/by-name/sp/spade/package.nix |  4 ++--
 2 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sp/spade/Cargo.lock b/pkgs/by-name/sp/spade/Cargo.lock
index 274d64e6947b..3b6de9a3a94a 100644
--- a/pkgs/by-name/sp/spade/Cargo.lock
+++ b/pkgs/by-name/sp/spade/Cargo.lock
@@ -991,7 +991,7 @@ checksum = "3c5e1a9a646d36c3599cd173a41282daf47c44583ad367b8e6837255952e5c67"
 
 [[package]]
 name = "spade"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "clap",
  "codespan",
@@ -1025,7 +1025,7 @@ dependencies = [
 
 [[package]]
 name = "spade-ast"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "itertools",
  "num",
@@ -1034,7 +1034,7 @@ dependencies = [
 
 [[package]]
 name = "spade-ast-lowering"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "itertools",
  "local-impl",
@@ -1052,7 +1052,7 @@ dependencies = [
 
 [[package]]
 name = "spade-common"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1077,7 +1077,7 @@ dependencies = [
 
 [[package]]
 name = "spade-diagnostics"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1088,7 +1088,7 @@ dependencies = [
 
 [[package]]
 name = "spade-hir"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "colored",
  "itertools",
@@ -1104,7 +1104,7 @@ dependencies = [
 
 [[package]]
 name = "spade-hir-lowering"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "colored",
  "itertools",
@@ -1125,7 +1125,7 @@ dependencies = [
 
 [[package]]
 name = "spade-macros"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -1135,7 +1135,7 @@ dependencies = [
 
 [[package]]
 name = "spade-mir"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1154,7 +1154,7 @@ dependencies = [
 
 [[package]]
 name = "spade-parser"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "codespan",
  "colored",
@@ -1172,7 +1172,7 @@ dependencies = [
 
 [[package]]
 name = "spade-python"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "color-eyre",
@@ -1201,7 +1201,7 @@ dependencies = [
 
 [[package]]
 name = "spade-simulation-ext"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "color-eyre",
@@ -1221,6 +1221,7 @@ dependencies = [
  "spade-parser",
  "spade-typeinference",
  "spade-types",
+ "thiserror",
  "tracing",
  "tracing-subscriber",
  "tracing-tree",
@@ -1229,7 +1230,7 @@ dependencies = [
 
 [[package]]
 name = "spade-tests"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "colored",
@@ -1257,7 +1258,7 @@ dependencies = [
 
 [[package]]
 name = "spade-typeinference"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "assert_matches",
  "colored",
@@ -1277,7 +1278,7 @@ dependencies = [
 
 [[package]]
 name = "spade-types"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "num",
  "serde",
@@ -1286,7 +1287,7 @@ dependencies = [
 
 [[package]]
 name = "spade-wordlength-inference"
-version = "0.10.0"
+version = "0.11.0"
 dependencies = [
  "num",
  "spade-common",
diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index b312ce8683a4..220b605f0970 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "spade";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitLab {
     owner = "spade-lang";
     repo = "spade";
     rev = "v${version}";
-    hash = "sha256-IAb9Vj5KwyXpARD2SIgYRXhz1ihwcgCTwx3zbgoN6dE=";
+    hash = "sha256-JqKcW6xrb9XBHuwR0/EytZmYUV++N69R7wBNoHv9xJU=";
     # only needed for vatch, which contains test data
     fetchSubmodules = true;
   };
