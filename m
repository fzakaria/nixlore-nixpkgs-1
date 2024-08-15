From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python312Packages.boto3-stubs: 1.35.14 -> 1.35.19
Date: Thu, 15 Aug 2024 05:49:06 +0000
Message-ID: <334781.patch.c869fbe4a5e7@nixpkgs.nixlore.dev>
In-Reply-To: <334781@nixpkgs.nixlore.dev>
References: <334781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334781/commits/c869fbe4a5e792c25aad420a0b42659a813c1b49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 1c386e51fdb4..695e2ce0df1f 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -359,7 +359,7 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.35.14";
+  version = "1.35.19";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -367,7 +367,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-z6DXGJhiy9AsbO8cbOWXcoNABWaHVH6KLFDSAzv5ebY=";
+    hash = "sha256-xYQs2C1KFXBhPxeIMcK20bYPURuH9WzAFPKiFsA+z1o=";
   };
 
   build-system = [ setuptools ];
