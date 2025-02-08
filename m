From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.azure-mgmt-storage: 21.2.1 -> 22.0.0
Date: Sat, 08 Feb 2025 12:29:55 +0000
Message-ID: <380343.patch.3d37a547f26a@nixpkgs.nixlore.dev>
In-Reply-To: <380343@nixpkgs.nixlore.dev>
References: <380343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380343/commits/3d37a547f26af0ad2bdab2ddfc282dccafc7fcfc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-storage_22.0.0/sdk/storage/azure-mgmt-storage/CHANGELOG.md
---
 .../python-modules/azure-mgmt-storage/default.nix          | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-storage/default.nix b/pkgs/development/python-modules/azure-mgmt-storage/default.nix
index 1349ea2c4c24..400d15771baa 100644
--- a/pkgs/development/python-modules/azure-mgmt-storage/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-storage/default.nix
@@ -11,14 +11,15 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-storage";
-  version = "21.2.1";
+  version = "22.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-UDp/+cMSVAkrBlZEX1cov9/aLQnUaoLpcBnqqaHs7GQ=";
+    pname = "azure_mgmt_storage";
+    inherit version;
+    hash = "sha256-9npGgbcVt5uDDln07+1v2s0sJizoYiJvbMXO+FIpa3A=";
   };
 
   build-system = [ setuptools ];
