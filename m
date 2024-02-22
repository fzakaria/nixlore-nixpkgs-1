From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.lxml-stubs: 0.4.0 -> 0.5.1
Date: Thu, 22 Feb 2024 19:51:56 +0000
Message-ID: <290694.patch.3240619b686d@nixpkgs.nixlore.dev>
In-Reply-To: <290694@nixpkgs.nixlore.dev>
References: <290694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290694/commits/3240619b686d9ba7bfee49003c3fbe46f08b715c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxml-stubs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-stubs/default.nix b/pkgs/development/python-modules/lxml-stubs/default.nix
index 2cb09c9471ba..abb0d17f3918 100644
--- a/pkgs/development/python-modules/lxml-stubs/default.nix
+++ b/pkgs/development/python-modules/lxml-stubs/default.nix
@@ -1,10 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, setuptools
-, pytestCheckHook
-, pytest-mypy-plugins
 , lxml
+, pytest-mypy-plugins
+, pytestCheckHook
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Output difference
+    # Output difference, https://github.com/lxml/lxml-stubs/issues/101
     "etree_element_iterchildren"
   ];
 
