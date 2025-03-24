From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.docling-ibm-models: relax jsonlines dependency
Date: Mon, 24 Mar 2025 21:46:56 +0000
Message-ID: <392882.patch.3a122b21d8c6@nixpkgs.nixlore.dev>
In-Reply-To: <392882@nixpkgs.nixlore.dev>
References: <392882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392882/commits/3a122b21d8c61f44dcbddce5eaf4ffc63e348ba0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-ibm-models/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docling-ibm-models/default.nix b/pkgs/development/python-modules/docling-ibm-models/default.nix
index 38137792b16c..7fecf2023d0d 100644
--- a/pkgs/development/python-modules/docling-ibm-models/default.nix
+++ b/pkgs/development/python-modules/docling-ibm-models/default.nix
@@ -58,8 +58,9 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
-    "transformers"
+    "jsonlines"
     "numpy"
+    "transformers"
   ];
 
   pythonImportsCheck = [
