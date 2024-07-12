From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.devito: 4.8.9 -> 4.8.10
Date: Fri, 12 Jul 2024 06:38:55 +0000
Message-ID: <326490.patch.dd99a18bb975@nixpkgs.nixlore.dev>
In-Reply-To: <326490@nixpkgs.nixlore.dev>
References: <326490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326490/commits/dd99a18bb975b42f470340c5b57ed071b45e72ca
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/devitocodes/devito/compare/refs/tags/v4.8.9...v4.8.10

Changelog: https://github.com/devitocodes/devito/releases/tag/v4.8.10
---
 pkgs/development/python-modules/devito/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
index 10f33e1155d3..492998653c3e 100644
--- a/pkgs/development/python-modules/devito/default.nix
+++ b/pkgs/development/python-modules/devito/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "devito";
-  version = "4.8.9";
+  version = "4.8.10";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "devitocodes";
     repo = "devito";
     rev = "refs/tags/v${version}";
-    hash = "sha256-uCZBCq1Lzc2IwjvqAY+wZzyEOeYraegt0242aI5CPUI=";
+    hash = "sha256-r3HsVZo+2WnjxIToGTOR/xp1l4G2a3+sHslBA8iEdSo=";
   };
 
   pythonRemoveDeps = [
@@ -46,7 +46,6 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = true;
 
-
   dependencies = [
     anytree
     cached-property
