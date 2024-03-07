From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.boto3: 1.34.49 -> 1.34.57
Date: Thu, 07 Mar 2024 08:45:14 +0000
Message-ID: <294002.patch.b77704cc48d0@nixpkgs.nixlore.dev>
In-Reply-To: <294002@nixpkgs.nixlore.dev>
References: <294002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294002/commits/b77704cc48d0f8bf1ed8dce3373c616b523ce224
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boto/boto3/compare/refs/tags/1.34.49...1.34.57

Changelog: https://github.com/boto/boto3/blob/1.34.57/CHANGELOG.rst
---
 pkgs/development/python-modules/boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index f1ab0c4f28e3..c93b632ad487 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "boto3";
-  version = "1.34.49"; # N.B: if you change this, change botocore and awscli to a matching version
+  version = "1.34.57"; # N.B: if you change this, change botocore and awscli to a matching version
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "boto";
     repo = "boto3";
     rev = "refs/tags/${version}";
-    hash = "sha256-/pgbLSL5RJ5RrKUAfQ1QNJykBdICrpqnuziHOVHt1JI=";
+    hash = "sha256-ExKj7NfRp3f+uECOpedlnkSpeF+4XiJwm4GWOpCBJ+M=";
   };
 
   nativeBuildInputs = [
