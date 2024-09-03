From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.pysigma: 0.11.7 -> 0.11.12
Date: Tue, 03 Sep 2024 19:37:05 +0000
Message-ID: <339325.patch.593e05212f7a@nixpkgs.nixlore.dev>
In-Reply-To: <339325@nixpkgs.nixlore.dev>
References: <339325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339325/commits/593e05212f7a6ba4ea7b432df23176b05857ea7b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma/compare/refs/tags/v0.11.7...v0.11.12

Changelog: https://github.com/SigmaHQ/pySigma/releases/tag/v0.11.12
---
 pkgs/development/python-modules/pysigma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index 3ccbefb250e3..66afdc0ff080 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pysigma";
-  version = "0.11.7";
+  version = "0.11.12";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "SigmaHQ";
     repo = "pySigma";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vc2f5qrPHSU/CUENj+MuD0rjsEj68JPnL39fuOOcRCU=";
+    hash = "sha256-1FQSs5+rRLkJg3G+GGeA4OMuNrXsodvX70nDRoaYBAY=";
   };
 
   pythonRelaxDeps = [
