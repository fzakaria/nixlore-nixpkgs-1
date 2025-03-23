From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-ai-documentintelligence: 1.0.0 -> 1.0.1
Date: Sun, 23 Mar 2025 21:39:10 +0000
Message-ID: <392521.patch.4d164383eb17@nixpkgs.nixlore.dev>
In-Reply-To: <392521@nixpkgs.nixlore.dev>
References: <392521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392521/commits/4d164383eb1700cd04c83c9cbdfefafc3c7161b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-ai-documentintelligence/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-ai-documentintelligence/default.nix b/pkgs/development/python-modules/azure-ai-documentintelligence/default.nix
index faf767c4fe0c..9ecf3f8ffeec 100644
--- a/pkgs/development/python-modules/azure-ai-documentintelligence/default.nix
+++ b/pkgs/development/python-modules/azure-ai-documentintelligence/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-ai-documentintelligence";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_ai_documentintelligence";
     inherit version;
-    hash = "sha256-yLbvwPx+ZdeJLJWFz9JW99iz8rRs7PksdauC5inqwlM=";
+    hash = "sha256-JG7E2VMWWFF1s49of/3hezlGICIa+Wb2Nc7BWoHFt8w=";
   };
 
   build-system = [ setuptools ];
