From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.imgtool: 1.10.0 -> 2.0.0
Date: Sun, 19 Nov 2023 10:00:07 +0000
Message-ID: <268482.patch.8956b5625630@nixpkgs.nixlore.dev>
In-Reply-To: <268482@nixpkgs.nixlore.dev>
References: <268482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268482/commits/8956b5625630e6081ff1b65cf4e3496a8cfbfad8
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imgtool/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imgtool/default.nix b/pkgs/development/python-modules/imgtool/default.nix
index 88ceeb233706..54bd8026d9a6 100644
--- a/pkgs/development/python-modules/imgtool/default.nix
+++ b/pkgs/development/python-modules/imgtool/default.nix
@@ -7,18 +7,19 @@
 , click
 , cryptography
 , intelhex
+, pyyaml
 }:
 
 buildPythonPackage rec {
   pname = "imgtool";
-  version = "1.10.0";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-A7NOdZNKw9lufEK2vK8Rzq9PRT98bybBfXJr0YMQS0A=";
+    hash = "sha256-elQSVeae7B8Sqjjc4fHU/iDYISZ3xoqbbsY0ypGgZhI=";
   };
 
   nativeBuildInputs = [
@@ -30,6 +31,7 @@ buildPythonPackage rec {
     click
     cryptography
     intelhex
+    pyyaml
   ];
 
   pythonImportsCheck = [
