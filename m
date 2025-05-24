From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-search-documents: 14.0.0 -> 36.0.0
Date: Sat, 24 May 2025 15:50:14 +0000
Message-ID: <410568.patch.6e58e8d404e0@nixpkgs.nixlore.dev>
In-Reply-To: <410568@nixpkgs.nixlore.dev>
References: <410568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410568/commits/6e58e8d404e09b60ca4c2604d86cf30b0c59c7b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-search-documents/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-search-documents/default.nix b/pkgs/development/python-modules/azure-search-documents/default.nix
index 243d8d82ff09..5282eda3cada 100644
--- a/pkgs/development/python-modules/azure-search-documents/default.nix
+++ b/pkgs/development/python-modules/azure-search-documents/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "azure-search-documents";
-  version = "14.0.0";
+  version = "36.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-python";
-    tag = "azure-mgmt-containerregistry_${version}";
-    hash = "sha256-FRdXdk3+G/xPraB2laTV6Xs/yNY65gebvMCKPOgby1g=";
+    tag = "azure-mgmt-containerservice_${version}";
+    hash = "sha256-MnutSwx4mNDR9ofIRkAx6qJy0UH18+F9BY5oOn46tR0=";
   };
 
   sourceRoot = "${src.name}/sdk/search/azure-search-documents";
