From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.docling-ibm-models: 2.0.3 -> 2.0.4
Date: Tue, 19 Nov 2024 03:53:49 +0000
Message-ID: <357147.patch.44b90a2cc040@nixpkgs.nixlore.dev>
In-Reply-To: <357147@nixpkgs.nixlore.dev>
References: <357147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357147/commits/44b90a2cc0406459c79c3e454ab191f1effd7233
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-ibm-models/default.nix          | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/docling-ibm-models/default.nix b/pkgs/development/python-modules/docling-ibm-models/default.nix
index 166bc362b6fa..5e68e388bf3d 100644
--- a/pkgs/development/python-modules/docling-ibm-models/default.nix
+++ b/pkgs/development/python-modules/docling-ibm-models/default.nix
@@ -5,7 +5,6 @@
   poetry-core,
   huggingface-hub,
   jsonlines,
-  lxml,
   mean-average-precision,
   numpy,
   opencv-python-headless,
@@ -18,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "docling-ibm-models";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DS4SD";
     repo = "docling-ibm-models";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vSEW1+mFTjUvjjUOoX3aGgT/y8iwP3JGIZaPh9RbX5I=";
+    hash = "sha256-QZvkkazxgkGuSQKIYI+YghH7pLlDSEbCGhg89gZsOpk=";
   };
 
   build-system = [
@@ -35,7 +34,6 @@ buildPythonPackage rec {
   dependencies = [
     huggingface-hub
     jsonlines
-    lxml
     mean-average-precision
     numpy
     opencv-python-headless
@@ -46,7 +44,6 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
-    "lxml"
     "mean_average_precision"
     "pillow"
     "torchvision"
