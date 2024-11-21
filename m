From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.azure-keyvault-certificates: 4.8.0 -> 4.9.0
Date: Thu, 21 Nov 2024 10:35:53 +0000
Message-ID: <357863.patch.ad58af67b2f6@nixpkgs.nixlore.dev>
In-Reply-To: <357863@nixpkgs.nixlore.dev>
References: <357863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357863/commits/ad58af67b2f6e4c400346d76fe7deb0cdccbe366
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-keyvault-certificates_4.9.0/sdk/keyvault/azure-keyvault-certificates/CHANGELOG.md
---
 .../python-modules/azure-keyvault-certificates/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-certificates/default.nix b/pkgs/development/python-modules/azure-keyvault-certificates/default.nix
index 66e16fbee10c..00f6225f7674 100644
--- a/pkgs/development/python-modules/azure-keyvault-certificates/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-certificates/default.nix
@@ -12,14 +12,15 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-certificates";
-  version = "4.8.0";
+  version = "4.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-xWEnPkQCwlEUhzSGyYv6GyxHiGIp1BAOh9rxAO4Edyg=";
+    pname = "azure_keyvault_certificates";
+    inherit version;
+    hash = "sha256-ndBPj/5AkViCgut1SAuzHlhN2ZQNCfnepn+sg2Ppflk=";
   };
 
   nativeBuildInputs = [ setuptools ];
