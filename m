From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.responses: 0.25.3 -> 0.25.6
Date: Wed, 22 Jan 2025 11:43:39 +0000
Message-ID: <375797.patch.485b2e563134@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/485b2e56313497303cebd261fa98d02ccb117ce7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getsentry/responses/blob/0.25.6/CHANGES
---
 pkgs/development/python-modules/responses/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
index 0043ad6881a4..1df41f053201 100644
--- a/pkgs/development/python-modules/responses/default.nix
+++ b/pkgs/development/python-modules/responses/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "responses";
-  version = "0.25.3";
+  version = "0.25.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "getsentry";
     repo = pname;
     tag = version;
-    hash = "sha256-+iRrmRAe8RWcts2LMFvykroQ5sL7+hW6Wrs7Kd1mzBM=";
+    hash = "sha256-Y7q1tN4bQmGV9sryMJRXi1ztoACHdBb0Sa4c35E1Nps=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -54,7 +54,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module for mocking out the requests Python library";
     homepage = "https://github.com/getsentry/responses";
-    changelog = "https://github.com/getsentry/responses/blob/${version}/CHANGES";
+    changelog = "https://github.com/getsentry/responses/blob/${src.tag}/CHANGES";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
