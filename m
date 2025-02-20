From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.botocore-stubs: 1.36.23 -> 1.36.24
Date: Thu, 20 Feb 2025 19:24:44 +0000
Message-ID: <383735.patch.ad38cdf9ee43@nixpkgs.nixlore.dev>
In-Reply-To: <383735@nixpkgs.nixlore.dev>
References: <383735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383735/commits/ad38cdf9ee43f6bfec0bcb7cb91ad7f71e770740
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 8578be6c480b..928826db2835 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "botocore-stubs";
-  version = "1.36.23";
+  version = "1.36.24";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit version;
-    hash = "sha256-IoPPbpJqMj0qK6AyIiiWDbf0AGHf7hl4WBGDWdhAKBY=";
+    hash = "sha256-AXym9yHIg2Z56eHYPSkDsJUNjK8ShgvGxX2fzeFblv4=";
   };
 
   nativeBuildInputs = [ setuptools ];
