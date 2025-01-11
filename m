From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.types-setuptools: 75.1.0.20240917 -> 75.8.0.20250110
Date: Sat, 11 Jan 2025 09:29:50 +0000
Message-ID: <372882.patch.9acfad59c9ee@nixpkgs.nixlore.dev>
In-Reply-To: <372882@nixpkgs.nixlore.dev>
References: <372882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372882/commits/9acfad59c9ee399fdd61d0f9f0d20ea86be7b927
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-setuptools/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-setuptools/default.nix b/pkgs/development/python-modules/types-setuptools/default.nix
index d5b91eb17203..cfea4f817fd9 100644
--- a/pkgs/development/python-modules/types-setuptools/default.nix
+++ b/pkgs/development/python-modules/types-setuptools/default.nix
@@ -7,12 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-setuptools";
-  version = "75.1.0.20240917";
+  version = "75.8.0.20250110";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-EvEqFl5+04PzHe9wXlwPocJiFd1GawrzS9BC99UzH1U=";
+    pname = "types_setuptools";
+    inherit version;
+    hash = "sha256-lvfsi71uClTqGA1mrWiteh15VOcoGnEOot5141VUUnE=";
   };
 
   nativeBuildInputs = [ setuptools ];
