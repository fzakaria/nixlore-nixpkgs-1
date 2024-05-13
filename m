From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.gmpy2: 2.1.2 -> 2.1.5
Date: Mon, 13 May 2024 09:50:51 +0000
Message-ID: <311306.patch.a446a041a4b2@nixpkgs.nixlore.dev>
In-Reply-To: <311306@nixpkgs.nixlore.dev>
References: <311306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311306/commits/a446a041a4b2a1772632304f2c0a662b1e654af1
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmpy2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gmpy2/default.nix b/pkgs/development/python-modules/gmpy2/default.nix
index 608e9639190a..8d1aea6fd286 100644
--- a/pkgs/development/python-modules/gmpy2/default.nix
+++ b/pkgs/development/python-modules/gmpy2/default.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "gmpy2";
-  version = "2.1.2";
+  version = "2.1.5";
   format = "setuptools";
 in
 
@@ -26,7 +26,7 @@ buildPythonPackage {
     owner = "aleaxit";
     repo = "gmpy";
     rev = "gmpy2-${version}";
-    hash = "sha256-ARCttNzRA+Ji2j2NYaSCDXgvoEg01T9BnYadyqON2o0=";
+    hash = "sha256-yzan3Hu8+ncM8tMAz594GwHXFWJJOJVJGlLHi7bfQDU=";
   };
 
   patches = [
