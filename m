From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.azure-keyvault-keys: 4.9.0 -> 4.10.0
Date: Thu, 21 Nov 2024 10:35:54 +0000
Message-ID: <357863.patch.bdc85f481948@nixpkgs.nixlore.dev>
In-Reply-To: <357863@nixpkgs.nixlore.dev>
References: <357863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357863/commits/bdc85f4819486792fb4029c859a5a76a50406049
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/tree/azure-keyvault-keys_4.10.0/sdk/keyvault/azure-keyvault-keys
---
 .../python-modules/azure-keyvault-keys/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-keys/default.nix b/pkgs/development/python-modules/azure-keyvault-keys/default.nix
index 54200ab0e0ff..3e53dd4ce7df 100644
--- a/pkgs/development/python-modules/azure-keyvault-keys/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-keys/default.nix
@@ -13,14 +13,15 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-keys";
-  version = "4.9.0";
+  version = "4.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-CGMtzW7OKGVyBOmiVq1kNp/isOOF7UM0n5MvAH2J93Q=";
+    pname = "azure_keyvault_keys";
+    inherit version;
+    hash = "sha256-URIGrpCuwXJqTW/1qS11S9DA8eh1GJE2jTD7cLYpVfE=";
   };
 
   build-system = [ setuptools ];
