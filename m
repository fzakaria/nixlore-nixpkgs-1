From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.casa-formats-io: format with nixfmt
Date: Sat, 04 May 2024 13:19:22 +0000
Message-ID: <309039.patch.e5a8b8d6fc39@nixpkgs.nixlore.dev>
In-Reply-To: <309039@nixpkgs.nixlore.dev>
References: <309039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309039/commits/e5a8b8d6fc39994c4f2751a837a29033b454acd7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../casa-formats-io/default.nix               | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/casa-formats-io/default.nix b/pkgs/development/python-modules/casa-formats-io/default.nix
index 343cf99139cd..49f1b18dc8bd 100644
--- a/pkgs/development/python-modules/casa-formats-io/default.nix
+++ b/pkgs/development/python-modules/casa-formats-io/default.nix
@@ -1,12 +1,13 @@
-{ lib
-, astropy
-, buildPythonPackage
-, dask
-, fetchPypi
-, numpy
-, oldest-supported-numpy
-, pythonOlder
-, setuptools-scm
+{
+  lib,
+  astropy,
+  buildPythonPackage,
+  dask,
+  fetchPypi,
+  numpy,
+  oldest-supported-numpy,
+  pythonOlder,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
@@ -22,13 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-FpQj0XeZ7vvOzUM/+5qG6FRwNXl3gzoUBItYdQ1M4m4=";
   };
 
-  build-system = [
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
-  nativeBuildInputs = [
-    oldest-supported-numpy
-  ];
+  nativeBuildInputs = [ oldest-supported-numpy ];
 
   dependencies = [
     astropy
