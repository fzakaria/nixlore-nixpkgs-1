From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Syntax improvment. Merge ready.
Date: Sun, 13 Oct 2024 10:21:30 +0000
Message-ID: <348231.patch.8fb17afb8fef@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/8fb17afb8fefbbc0c7a8134dbef336103a12facb
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index ae147d3afe7c..cad3382f1415 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -1,16 +1,16 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bash,
-  fzf,
-  jq,
-  micro,
-  git,
-  nix-tree,
-  coreutils,
-  makeWrapper,
-  dialog,
+  lib
+, stdenv
+, fetchFromGitHub
+, bash
+, fzf
+, jq
+, micro
+, git
+, nix-tree
+, coreutils
+, makeWrapper
+, dialog
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "fndov";
     repo = "nixedit";
-    rev = "195a07064ff5e8224244605b7944cea3652f8df5";
-    hash = "sha256-XLzaQm8tpAZxvwjRW6eIJkmtv7LNHDAFUK82hj1VUYY=";
+    rev = "72b7ca8933efbf0d4295b7c7704eac2fb66d9b69";
+    hash = "sha256-MUFzvb+pSNWQ1bKd15zaJt+0Z2aUg/7zeOdUH4GJRmk=";
   };
 
   nativeBuildInputs = [
