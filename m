From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.para: Remove nose dependency
Date: Fri, 26 Jul 2024 17:53:58 +0000
Message-ID: <330229.patch.c2c274094798@nixpkgs.nixlore.dev>
In-Reply-To: <330229@nixpkgs.nixlore.dev>
References: <330229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330229/commits/c2c2740947982fe4153a32beffcea57c9ce5fc2d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/para/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/para/default.nix b/pkgs/development/python-modules/para/default.nix
index c5ef2bcdc1a7..26f3d441d583 100644
--- a/pkgs/development/python-modules/para/default.nix
+++ b/pkgs/development/python-modules/para/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  nose,
   pytestCheckHook,
 }:
 
@@ -17,7 +16,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    nose
     pytestCheckHook
   ];
 
