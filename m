From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.yangson: drop setuptools
Date: Sun, 23 Feb 2025 17:44:24 +0000
Message-ID: <384569.patch.c4be0b174db0@nixpkgs.nixlore.dev>
In-Reply-To: <384569@nixpkgs.nixlore.dev>
References: <384569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384569/commits/c4be0b174db0a78d83b80655935ef5880cbd33e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yangson/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/yangson/default.nix b/pkgs/development/python-modules/yangson/default.nix
index 7d2d68747795..b72e32eea1b0 100644
--- a/pkgs/development/python-modules/yangson/default.nix
+++ b/pkgs/development/python-modules/yangson/default.nix
@@ -5,7 +5,6 @@
   poetry-core,
   elementpath,
   pyyaml,
-  setuptools,
   pytestCheckHook,
 }:
 
@@ -23,14 +22,9 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [
-    "setuptools"
-  ];
-
   dependencies = [
     elementpath
     pyyaml
-    setuptools
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
