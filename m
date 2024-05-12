From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.language-data: format with nixfmt
Date: Sun, 12 May 2024 14:12:14 +0000
Message-ID: <311075.patch.0313582186c6@nixpkgs.nixlore.dev>
In-Reply-To: <311075@nixpkgs.nixlore.dev>
References: <311075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311075/commits/0313582186c63dd525743d1dd75c1bf3f4eec99b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/language-data/default.nix  | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/language-data/default.nix b/pkgs/development/python-modules/language-data/default.nix
index 674ddbca331c..3a051afba1d8 100644
--- a/pkgs/development/python-modules/language-data/default.nix
+++ b/pkgs/development/python-modules/language-data/default.nix
@@ -1,10 +1,11 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, marisa-trie
-, poetry-core
-, pythonOlder
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  marisa-trie,
+  poetry-core,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -26,16 +27,12 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  dependencies = [
-    marisa-trie
-  ];
+  dependencies = [ marisa-trie ];
 
   # Module has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "language_data"
-  ];
+  pythonImportsCheck = [ "language_data" ];
 
   meta = with lib; {
     description = "Supplement module for langcodes";
