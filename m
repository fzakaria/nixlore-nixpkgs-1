From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python313Packages.boto3-stubs: 1.37.9 -> 1.37.10
Date: Tue, 11 Mar 2025 20:04:20 +0000
Message-ID: <389065.patch.3acdee128c74@nixpkgs.nixlore.dev>
In-Reply-To: <389065@nixpkgs.nixlore.dev>
References: <389065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389065/commits/3acdee128c740b499ab7ffd8fffd8cb6d332ee43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 4c64f87c1c51..1d5973d3d3fc 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -359,7 +359,7 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.37.9";
+  version = "1.37.10";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -367,7 +367,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-mIwymkihvjP/IQ4gQQiutrJfIG3VNWYE0XBteGii6tA=";
+    hash = "sha256-2lkqOPtm3a4MrgpYQs5q4ltPIG0mgkc1DBVYD+vzKyY=";
   };
 
   build-system = [ setuptools ];
