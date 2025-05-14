From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] python313Packages.botocore-stubs: 1.38.13 -> 1.38.15
Date: Wed, 14 May 2025 18:36:16 +0000
Message-ID: <407103.patch.ac7dbf0bb833@nixpkgs.nixlore.dev>
In-Reply-To: <407103@nixpkgs.nixlore.dev>
References: <407103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407103/commits/ac7dbf0bb833935ce0fc6590258be6eac91d96d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index e5f55369f333..40a82bfba5cc 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "botocore-stubs";
-  version = "1.38.13";
+  version = "1.38.15";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit version;
-    hash = "sha256-x2bLqukcE3oc5RYGAfTMIzEuvWCece16Pbz2qJazs1A=";
+    hash = "sha256-+Epu/HuVVP7N9Nh1kJoovIvWOn3vI91c6ttbd1nqBSQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
