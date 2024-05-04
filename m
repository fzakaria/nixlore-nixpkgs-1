From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.click-spinner: format with nixfmt
Date: Sat, 04 May 2024 08:20:15 +0000
Message-ID: <309003.patch.e0098c24907c@nixpkgs.nixlore.dev>
In-Reply-To: <309003@nixpkgs.nixlore.dev>
References: <309003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309003/commits/e0098c24907cd49bc9cea846dfadbafcaf8d107e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click-spinner/default.nix  | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/click-spinner/default.nix b/pkgs/development/python-modules/click-spinner/default.nix
index 3afcd1e83a8d..dd9ee1c021f2 100644
--- a/pkgs/development/python-modules/click-spinner/default.nix
+++ b/pkgs/development/python-modules/click-spinner/default.nix
@@ -1,12 +1,13 @@
-{ lib
-, buildPythonPackage
-, click
-, fetchPypi
-, pytestCheckHook
-, pythonOlder
-, setuptools
-, six
-, versioneer
+{
+  lib,
+  buildPythonPackage,
+  click,
+  fetchPypi,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  six,
+  versioneer,
 }:
 
 buildPythonPackage rec {
@@ -36,9 +37,7 @@ buildPythonPackage rec {
     six
   ];
 
-  pythonImportsCheck = [
-    "click_spinner"
-  ];
+  pythonImportsCheck = [ "click_spinner" ];
 
   meta = with lib; {
     description = "Add support for showwing that command line app is active to Click";
