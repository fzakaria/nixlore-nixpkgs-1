From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-wormhole: 0.15.0 -> 0.16.0
Date: Mon, 07 Oct 2024 09:07:34 +0000
Message-ID: <347047.patch.12b4087d5885@nixpkgs.nixlore.dev>
In-Reply-To: <347047@nixpkgs.nixlore.dev>
References: <347047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347047/commits/12b4087d5885f19decb1bf8f5980ef817e6639a8
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/magic-wormhole/magic-wormhole/blob/0.16.0/NEWS.md
https://github.com/magic-wormhole/magic-wormhole/compare/refs/tags/0.15.0...refs/tags/0.16.0
---
 .../development/python-modules/magic-wormhole/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index 81cd8589605b..5abdff45c6d1 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -36,12 +36,12 @@
 
 buildPythonPackage rec {
   pname = "magic-wormhole";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-viVjtcVUe6MzvGYI8EgATI821VYTm/L/49n0HaJ5cAY=";
+    hash = "sha256-FObBRomNvaem0ZAmJiOmlBmVU2Pn5DTWSq0tIz1tlMk=";
   };
 
   postPatch =
@@ -58,10 +58,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "spake2"
-  ];
-
   dependencies = [
     attrs
     autobahn
