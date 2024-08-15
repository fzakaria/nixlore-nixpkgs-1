From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python312Packages.boto3-stubs: 1.34.161 -> 1.35.0
Date: Thu, 15 Aug 2024 05:49:01 +0000
Message-ID: <334781.patch.7d99796fac40@nixpkgs.nixlore.dev>
In-Reply-To: <334781@nixpkgs.nixlore.dev>
References: <334781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334781/commits/7d99796fac4049b7b8ebad0a5fe082e05955a5df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index e9a2513c6255..af9a6bc71a48 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -359,7 +359,7 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.34.161";
+  version = "1.35.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -367,7 +367,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-WCkcEFAwq1ic8wwC37SN8eI8ur3G6eD8NEaYKoMoDtw=";
+    hash = "sha256-eG2T7J34v9t+4h5OTsrc8L5OZ8vgnRYUjOuibxcG2eE=";
   };
 
   build-system = [ setuptools ];
