From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.s3transfer: 0.9.0 -> 0.10.0
Date: Thu, 21 Dec 2023 16:35:26 +0000
Message-ID: <275860.patch.d59d1d5689a2@nixpkgs.nixlore.dev>
In-Reply-To: <275860@nixpkgs.nixlore.dev>
References: <275860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275860/commits/d59d1d5689a257cbbc583b5b35456bbef3bcb0d8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boto/s3transfer/compare/refs/tags/0.9.0...0.10.0

Changelog: https://github.com/boto/s3transfer/blob/0.10.0/CHANGELOG.rst
---
 pkgs/development/python-modules/s3transfer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
index 3488142a7981..91c2de0a9dd1 100644
--- a/pkgs/development/python-modules/s3transfer/default.nix
+++ b/pkgs/development/python-modules/s3transfer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "s3transfer";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "boto";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-NdPvNvUTcWwcmoBJjWbj2wBiM1E3JKSpklCyllEqUH4=";
+    hash = "sha256-21xycx1+84uY4gFr7N+ra98dpsEwxy9zeSl4QA66nUc=";
   };
 
   nativeBuildInputs = [ setuptools ];
