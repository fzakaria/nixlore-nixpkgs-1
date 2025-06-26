From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.license-expression: 30.4.1 -> 30.4.3
Date: Thu, 26 Jun 2025 09:35:08 +0000
Message-ID: <420175.patch.c8a94ee0ce0c@nixpkgs.nixlore.dev>
In-Reply-To: <420175@nixpkgs.nixlore.dev>
References: <420175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420175/commits/c8a94ee0ce0c09772605ad26a9cc2f9f8e55f64e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aboutcode-org/license-expression/compare/refs/tags/v30.4.1...refs/tags/v30.4.3

Changelog: https://github.com/aboutcode-org/license-expression/blob/v30.4.3/CHANGELOG.rst
---
 .../development/python-modules/license-expression/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/license-expression/default.nix b/pkgs/development/python-modules/license-expression/default.nix
index ae8c7ca7c835..977c377cb88a 100644
--- a/pkgs/development/python-modules/license-expression/default.nix
+++ b/pkgs/development/python-modules/license-expression/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "license-expression";
-  version = "30.4.1";
+  version = "30.4.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "aboutcode-org";
     repo = "license-expression";
     tag = "v${version}";
-    hash = "sha256-H1IAA/fxQkMMsvCv02gLXE3odokNejPRGZVZnhE61II=";
+    hash = "sha256-e/pu2Mhy3E4ddGUGkVF7M9UFlB1IlXDPTReSh5gKwbE=";
   };
 
   dontConfigure = true;
