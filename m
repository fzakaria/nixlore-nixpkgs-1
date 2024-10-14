From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.paramiko: update dependencies
Date: Mon, 14 Oct 2024 02:35:31 +0000
Message-ID: <348408.patch.b2942d44c0aa@nixpkgs.nixlore.dev>
In-Reply-To: <348408@nixpkgs.nixlore.dev>
References: <348408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348408/commits/b2942d44c0aa63290d87c7db2e4b1bd3b3516f33
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paramiko/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index b72f2d9fa22c..6854ddf3931e 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -13,7 +13,6 @@
   pynacl,
   pytestCheckHook,
   pytest-relaxed,
-  six,
 }:
 
 buildPythonPackage rec {
@@ -38,8 +37,7 @@ buildPythonPackage rec {
   dependencies = [
     bcrypt
     cryptography
-    pyasn1
-    six
+    pynacl
   ];
 
   optional-dependencies = {
@@ -47,10 +45,7 @@ buildPythonPackage rec {
       pyasn1
       gssapi
     ];
-    ed25519 = [
-      pynacl
-      bcrypt
-    ];
+    ed25519 = [ ];
     invoke = [ invoke ];
   };
 
