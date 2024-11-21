From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.azure-keyvault-administration: 4.4.0 -> 4.5.0
Date: Thu, 21 Nov 2024 10:35:52 +0000
Message-ID: <357863.patch.4057acc55bb9@nixpkgs.nixlore.dev>
In-Reply-To: <357863@nixpkgs.nixlore.dev>
References: <357863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357863/commits/4057acc55bb961e8160b8232a46ee4c2cc772915
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-keyvault-administration_4.5.0/sdk/keyvault/azure-keyvault-administration/CHANGELOG.md
---
 .../azure-keyvault-administration/default.nix              | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-administration/default.nix b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
index f8bf2b1c83f6..fc667dbcbf1e 100644
--- a/pkgs/development/python-modules/azure-keyvault-administration/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
@@ -11,14 +11,15 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-administration";
-  version = "4.4.0";
+  version = "4.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ems2y59UTzV1D/L6lMg7l7PvIMH+G0JOpoAY7ucD8d8=";
+    pname = "azure_keyvault_administration";
+    inherit version;
+    hash = "sha256-ZTlnbspwVgrXaruNW9OviuyxcVgX7ZFe5gCGfyZbfpU=";
   };
 
   nativeBuildInputs = [ setuptools ];
