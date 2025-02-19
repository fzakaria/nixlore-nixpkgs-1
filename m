From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysmi: 1.5.9 -> 1.5.10
Date: Wed, 19 Feb 2025 09:57:34 +0000
Message-ID: <383309.patch.aec7733ebf63@nixpkgs.nixlore.dev>
In-Reply-To: <383309@nixpkgs.nixlore.dev>
References: <383309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383309/commits/aec7733ebf636c13e2b8e093543941f99f09dd75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lextudio/pysmi/compare/refs/tags/v1.5.9...v1.5.10

Changelog: https://github.com/lextudio/pysmi/blob/v1.5.10/CHANGES.rst
---
 pkgs/development/python-modules/pysmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmi/default.nix b/pkgs/development/python-modules/pysmi/default.nix
index 1f2d73a22adb..194182525b88 100644
--- a/pkgs/development/python-modules/pysmi/default.nix
+++ b/pkgs/development/python-modules/pysmi/default.nix
@@ -13,7 +13,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.5.9";
+  version = "1.5.10";
   pname = "pysmi";
   pyproject = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "lextudio";
     repo = "pysmi";
     tag = "v${version}";
-    hash = "sha256-cAeLoDwAf56aWWKKUjOB0fpy7C3gBJchJJtQ6986thc=";
+    hash = "sha256-fJwMkOzI5IrDEyH6wV/zD79k6rzuuqDvfZkuHC44TGY=";
   };
 
   build-system = [ poetry-core ];
