From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.execnb: format with nixfmt
Date: Mon, 06 May 2024 09:14:16 +0000
Message-ID: <309513.patch.b9a3f504ce03@nixpkgs.nixlore.dev>
In-Reply-To: <309513@nixpkgs.nixlore.dev>
References: <309513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309513/commits/b9a3f504ce03135fbd56b8a7b632aa857d48bc11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/execnb/default.nix         | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
index ef4d3669b0d7..bd3d91a10e51 100644
--- a/pkgs/development/python-modules/execnb/default.nix
+++ b/pkgs/development/python-modules/execnb/default.nix
@@ -1,11 +1,12 @@
-{ lib
-, buildPythonPackage
-, fastcore
-, fetchPypi
-, ipython
-, pythonOlder
-, setuptools
-, traitlets
+{
+  lib,
+  buildPythonPackage,
+  fastcore,
+  fetchPypi,
+  ipython,
+  pythonOlder,
+  setuptools,
+  traitlets,
 }:
 
 buildPythonPackage rec {
@@ -20,9 +21,7 @@ buildPythonPackage rec {
     hash = "sha256-KJ2XEHqFY0SxbAiVPWBFO0cyC0EWgGDso8wt7lBLTgU=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     fastcore
@@ -33,9 +32,7 @@ buildPythonPackage rec {
   # no real tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "execnb"
-  ];
+  pythonImportsCheck = [ "execnb" ];
 
   meta = with lib; {
     description = "Execute a jupyter notebook, fast, without needing jupyter";
