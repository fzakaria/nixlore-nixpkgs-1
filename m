From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-mgmt-netapp: 13.2.0 -> 13.3.0
Date: Mon, 28 Oct 2024 15:37:12 +0000
Message-ID: <351918.patch.6f957d360832@nixpkgs.nixlore.dev>
In-Reply-To: <351918@nixpkgs.nixlore.dev>
References: <351918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351918/commits/6f957d360832f4f7d2d2038a12c60ee7bb818df0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-netapp_13.3.0/sdk/netapp/azure-mgmt-netapp/CHANGELOG.md
---
 .../python-modules/azure-mgmt-netapp/default.nix           | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-netapp/default.nix b/pkgs/development/python-modules/azure-mgmt-netapp/default.nix
index 0a5ca8dcfefc..dfe2a9772b89 100644
--- a/pkgs/development/python-modules/azure-mgmt-netapp/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-netapp/default.nix
@@ -11,14 +11,15 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-netapp";
-  version = "13.2.0";
+  version = "13.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-31wzzDeQrs04AL8Qsz050RY/AllvXwy+8Ng+QbUihjo=";
+    pname = "azure_mgmt_netapp";
+    inherit version;
+    hash = "sha256-N0Fnnigw6sk5M2Cx9T2CtMAe0S64WN73shukkWMkiEk=";
   };
 
   build-system = [ setuptools ];
