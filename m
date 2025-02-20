From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.boto3-stubs: 1.36.23 -> 1.36.24
Date: Thu, 20 Feb 2025 19:24:43 +0000
Message-ID: <383735.patch.67af6191bf25@nixpkgs.nixlore.dev>
In-Reply-To: <383735@nixpkgs.nixlore.dev>
References: <383735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383735/commits/67af6191bf25146acaaf86bae10089cfc8831a00
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 3c149cd96a0a..166db0ef33f7 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -359,7 +359,7 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.36.23";
+  version = "1.36.24";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -367,7 +367,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-4JAW8G2vd5TRGBWJG5YvWIxRPF9e5sCrLARcN195jJo=";
+    hash = "sha256-LUgKFQlkM+jkoSk+IJFo4k8w5jl1+6BJBlRqmTI5V1g=";
   };
 
   build-system = [ setuptools ];
