From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysyncobj: 0.3.13 -> 0.3.14
Date: Sat, 22 Feb 2025 20:25:22 +0000
Message-ID: <384332.patch.87449fe7e5f4@nixpkgs.nixlore.dev>
In-Reply-To: <384332@nixpkgs.nixlore.dev>
References: <384332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384332/commits/87449fe7e5f4e8d7e6aafcaf7cd0e78e9d774bbc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bakwc/PySyncObj/compare/refs/tags/v0.3.13...v0.3.14

Changelog: https://github.com/bakwc/PySyncObj/releases/tag/v0.3.14
---
 pkgs/development/python-modules/pysyncobj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysyncobj/default.nix b/pkgs/development/python-modules/pysyncobj/default.nix
index a8c1e3dbbe20..bcfa0a5b4311 100644
--- a/pkgs/development/python-modules/pysyncobj/default.nix
+++ b/pkgs/development/python-modules/pysyncobj/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pysyncobj";
-  version = "0.3.13";
+  version = "0.3.14";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "bakwc";
     repo = "PySyncObj";
     tag = "v${version}";
-    hash = "sha256-ZWzvvv13g/iypm+MIl5q0Y8ekqzZEY5upSTPk3MFTPI=";
+    hash = "sha256-a1fECsLIEFu9Wwai0viR/lkqWVWBKs+OdxHey3Pltmo=";
   };
 
   build-system = [ setuptools ];
