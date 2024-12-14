From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] inflate64: init at 1.0.0
Date: Sat, 14 Dec 2024 05:03:32 +0000
Message-ID: <365111.patch.3ce8ae1c5f0f@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/3ce8ae1c5f0f6c61e56f4f089e44b71340b1bcd7
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inflate64/default.nix          | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
index 01a31c00b3cb..8befd68f54a9 100644
--- a/pkgs/development/python-modules/inflate64/default.nix
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -1,9 +1,9 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-
-, setuptools
-, setuptools-scm
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
@@ -14,7 +14,6 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-
     hash = "sha256-MniCe4A88Aah3yUfPhM3TH0m23eeWjMynMEXibgEvC0=";
   };
   build-system = [
@@ -28,7 +27,7 @@ buildPythonPackage rec {
     homepage = "https://codeberg.org/miurahr/inflate64";
     description = "Compress and decompress with Enhanced Deflate compression algorithm";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ByteSudoer ];
+    maintainers = with lib.maintainers; [ PopeRigby ];
   };
 
 }
