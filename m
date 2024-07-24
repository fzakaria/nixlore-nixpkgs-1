From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-storage-file-share: 12.16.0 -> 12.17.0
Date: Wed, 24 Jul 2024 19:32:39 +0000
Message-ID: <329723.patch.1bf2468c335f@nixpkgs.nixlore.dev>
In-Reply-To: <329723@nixpkgs.nixlore.dev>
References: <329723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329723/commits/1bf2468c335fd383cb4f32e66bb923771040d854
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-storage-file-share/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-file-share/default.nix b/pkgs/development/python-modules/azure-storage-file-share/default.nix
index 1f47df6c9e73..12d69e33acb6 100644
--- a/pkgs/development/python-modules/azure-storage-file-share/default.nix
+++ b/pkgs/development/python-modules/azure-storage-file-share/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "azure-storage-file-share";
-  version = "12.16.0";
+  version = "12.17.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QS+35sPCj29yKvmBlapZQHqqMjI6+hOkoB9i0Lh3TrM=";
+    hash = "sha256-97LGz8G3y4AJelOx7S76nlRbSaKRQw02nNtJ+vvIQdY=";
   };
 
   build-system = [ setuptools ];
