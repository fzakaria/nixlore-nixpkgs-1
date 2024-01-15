From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aws-sam-translator: 1.82.0 -> 1.83.0
Date: Mon, 15 Jan 2024 11:54:08 +0000
Message-ID: <281118.patch.726fa50e0345@nixpkgs.nixlore.dev>
In-Reply-To: <281118@nixpkgs.nixlore.dev>
References: <281118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281118/commits/726fa50e0345ce5d68f59768689fd0342beb66c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/serverless-application-model/compare/refs/tags/v1.82.0...v1.83.0

Changelog: https://github.com/aws/serverless-application-model/releases/tag/v1.83.0
---
 .../development/python-modules/aws-sam-translator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 12e0a8803552..eb1be0458dc2 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.82.0";
+  version = "1.83.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "serverless-application-model";
     rev = "refs/tags/v${version}";
-    hash = "sha256-xAbFF4bKHFv5YAOlMA28lW1Xc37xV83X4r19MdubvFs=";
+    hash = "sha256-uULmYCJ/saAErFwZdgNBQ1oY1NjP0t0NzUt1yr7vxlA=";
   };
 
   postPatch = ''
