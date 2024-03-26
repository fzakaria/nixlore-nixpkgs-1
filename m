From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python312Packages.querystring-parser: format with nixfmt
Date: Tue, 26 Mar 2024 15:01:02 +0000
Message-ID: <299213.patch.08498b536660@nixpkgs.nixlore.dev>
In-Reply-To: <299213@nixpkgs.nixlore.dev>
References: <299213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299213/commits/08498b53666081e19472925f11336d61cd1b5bc4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../querystring-parser/default.nix            | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/querystring-parser/default.nix b/pkgs/development/python-modules/querystring-parser/default.nix
index 25dd806c439f..0e104dd1fdde 100644
--- a/pkgs/development/python-modules/querystring-parser/default.nix
+++ b/pkgs/development/python-modules/querystring-parser/default.nix
@@ -1,10 +1,11 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, python
-, pythonOlder
-, setuptools
-, six
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  pythonOlder,
+  setuptools,
+  six,
 }:
 
 buildPythonPackage rec {
@@ -20,20 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-ZE/OHP/gUwRTtDqDo4CU2+QizLqMmy8qHAAoDhTKimI=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [
-    six
-  ];
+  dependencies = [ six ];
 
   # https://github.com/bernii/querystring-parser/issues/35
   doCheck = false;
 
-  pythonImportsCheck = [
-    "querystring_parser"
-  ];
+  pythonImportsCheck = [ "querystring_parser" ];
 
   meta = with lib; {
     description = "Module to handle nested dictionaries";
