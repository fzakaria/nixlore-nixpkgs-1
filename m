From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.marshmallow-oneofschema: 3.1.1 -> 3.2.0
Date: Tue, 20 May 2025 23:00:56 +0000
Message-ID: <409223.patch.220871565578@nixpkgs.nixlore.dev>
In-Reply-To: <409223@nixpkgs.nixlore.dev>
References: <409223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409223/commits/220871565578f817678abcb9fb42a27b1c45764b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marshmallow-code/marshmallow-oneofschema/blob/3.2.0/CHANGELOG.rst
---
 .../python-modules/marshmallow-oneofschema/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow-oneofschema/default.nix b/pkgs/development/python-modules/marshmallow-oneofschema/default.nix
index e1f06b4747f8..2bcd4c4037fc 100644
--- a/pkgs/development/python-modules/marshmallow-oneofschema/default.nix
+++ b/pkgs/development/python-modules/marshmallow-oneofschema/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "marshmallow-oneofschema";
-  version = "3.1.1";
+  version = "3.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "marshmallow-code";
     repo = "marshmallow-oneofschema";
     tag = version;
-    hash = "sha256-HXuyUxU8bT5arpUzmgv7m+X2fNT0qHY8S8Rz6klOGiA=";
+    hash = "sha256-Hk36wxZV1hVqIbqDOkEDlqABRKE6s/NyA/yBEXzj/yM=";
   };
 
   nativeBuildInputs = [ flit-core ];
