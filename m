From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.docling: 2.26.0 -> 2.28.1
Date: Tue, 25 Mar 2025 20:17:12 +0000
Message-ID: <393189.patch.51a98fb60955@nixpkgs.nixlore.dev>
In-Reply-To: <393189@nixpkgs.nixlore.dev>
References: <393189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393189/commits/51a98fb60955795b607e134a88d811abda5915e3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index 9e792da7e8de..6b6074c03837 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -26,6 +26,7 @@
   pyarrow,
   pydantic,
   pydantic-settings,
+  pylatexenc,
   pypdfium2,
   python-docx,
   python-pptx,
@@ -49,14 +50,14 @@
 
 buildPythonPackage rec {
   pname = "docling";
-  version = "2.26.0";
+  version = "2.28.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "DS4SD";
+    owner = "docling-project";
     repo = "docling";
     tag = "v${version}";
-    hash = "sha256-MFMOxNXA/QwQJt/WZmtmmD+OxYxY2LCnutPT4PkZzkw=";
+    hash = "sha256-PVUBwxKa9yKVtXpnyzfZvcfwEndE614N8ElXxqjabZw=";
   };
 
   build-system = [
@@ -82,6 +83,7 @@ buildPythonPackage rec {
     pyarrow
     pydantic
     pydantic-settings
+    pylatexenc
     pypdfium2
     python-docx
     python-pptx
@@ -156,6 +158,7 @@ buildPythonPackage rec {
 
     # requires network access
     "test_page_range"
+    "test_parser_backends"
 
     # AssertionError: pred_itxt==true_itxt
     "test_e2e_valid_csv_conversions"
