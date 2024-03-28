From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.boto3: 1.34.58 -> 1.34.73
Date: Thu, 28 Mar 2024 21:15:32 +0000
Message-ID: <299842.patch.28f589dcd1b7@nixpkgs.nixlore.dev>
In-Reply-To: <299842@nixpkgs.nixlore.dev>
References: <299842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299842/commits/28f589dcd1b7cc189280c439fecd9c4e697f0701
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boto/boto3/compare/refs/tags/1.34.58...1.34.73

Changelog: https://github.com/boto/boto3/blob/1.34.73/CHANGELOG.rst
---
 pkgs/development/python-modules/boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index e4995ea24473..6496f4834b39 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "boto3";
-  version = "1.34.58"; # N.B: if you change this, change botocore and awscli to a matching version
+  version = "1.34.73"; # N.B: if you change this, change botocore and awscli to a matching version
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "boto";
     repo = "boto3";
     rev = "refs/tags/${version}";
-    hash = "sha256-2L4pHjrDoy7dPZm0nx+NXZV/K3ZVx7FrNGYZTMrwAs4=";
+    hash = "sha256-v/pk9j7fschNJvDI7oXXyfU4jjDKDoh/jsH1MdfMFjs=";
   };
 
   pythonRelaxDeps = [
