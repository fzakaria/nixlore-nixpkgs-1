From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.bleach: 6.1.0 -> 6.2.0
Date: Wed, 27 Nov 2024 17:51:56 +0000
Message-ID: <359636.patch.71a170ef424b@nixpkgs.nixlore.dev>
In-Reply-To: <359636@nixpkgs.nixlore.dev>
References: <359636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359636/commits/71a170ef424bd6b92af4ad607c4fa48c9d231ca1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mozilla/bleach/blob/v6.2.0/CHANGES
---
 pkgs/development/python-modules/bleach/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bleach/default.nix b/pkgs/development/python-modules/bleach/default.nix
index 5adbde446d95..290aa1913b81 100644
--- a/pkgs/development/python-modules/bleach/default.nix
+++ b/pkgs/development/python-modules/bleach/default.nix
@@ -3,25 +3,21 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  six,
   html5lib,
   setuptools,
   tinycss2,
   packaging,
-  pythonOlder,
   webencodings,
 }:
 
 buildPythonPackage rec {
   pname = "bleach";
-  version = "6.1.0";
+  version = "6.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-CjHxg3ljxB1Gu/EzG4d44TCOoHkdsDzE5zV7l89CqP4=";
+    hash = "sha256-Ej6JQRi4pZn9gNPsGm1Mx85OWIKxMXp+G6abVulfmR8=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -30,7 +26,6 @@ buildPythonPackage rec {
     html5lib
     packaging
     setuptools
-    six
     webencodings
   ];
 
