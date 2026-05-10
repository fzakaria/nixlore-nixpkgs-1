From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-netapp: 16.0.0 -> 19.1.0
Date: Sun, 10 May 2026 03:28:57 +0000
Message-ID: <518565.patch.09ec9e870ed9@nixpkgs.nixlore.dev>
In-Reply-To: <518565@nixpkgs.nixlore.dev>
References: <518565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518565/commits/09ec9e870ed995dfb20ea69b2d67b60e7c5b17a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-mgmt-netapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-netapp/default.nix b/pkgs/development/python-modules/azure-mgmt-netapp/default.nix
index 98a144f91a66..e14fa2b1e352 100644
--- a/pkgs/development/python-modules/azure-mgmt-netapp/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-netapp/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-netapp";
-  version = "16.0.0";
+  version = "19.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_netapp";
     inherit (finalAttrs) version;
-    hash = "sha256-/tcO1+pIMcB2e+T1f2ClHxLjSzqv0PherTPMgI12/BY=";
+    hash = "sha256-WMKeSVE0LKM0pkPyWxNAPhvK2ZS07iR4qIfl7BVX7ss=";
   };
 
   build-system = [ setuptools ];
