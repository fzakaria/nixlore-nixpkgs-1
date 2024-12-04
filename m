From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python312Packages.astropy-iers-data: 0.2024.9.23.0.31.43 -> 0.2024.12.9.0.36.21
Date: Wed, 04 Dec 2024 21:19:56 +0000
Message-ID: <361878.patch.ee5fabe3d259@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/ee5fabe3d259fd43d75ffe5f5d80b51011a4f08a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/astropy/astropy-iers-data/compare/refs/tags/v0.2024.9.23.0.31.43...v0.2024.12.9.0.36.21
---
 .../python-modules/astropy-iers-data/default.nix          | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/astropy-iers-data/default.nix b/pkgs/development/python-modules/astropy-iers-data/default.nix
index 62c728f2f931..633ebaec21ca 100644
--- a/pkgs/development/python-modules/astropy-iers-data/default.nix
+++ b/pkgs/development/python-modules/astropy-iers-data/default.nix
@@ -5,12 +5,11 @@
   pythonOlder,
   setuptools,
   setuptools-scm,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "astropy-iers-data";
-  version = "0.2024.9.23.0.31.43";
+  version = "0.2024.12.9.0.36.21";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,13 +18,12 @@ buildPythonPackage rec {
     owner = "astropy";
     repo = "astropy-iers-data";
     rev = "refs/tags/v${version}";
-    hash = "sha256-PGr8meqVs9l15+k5DHmcPcGK96ydN0nRUOBVfvCtRUg=";
+    hash = "sha256-SN4qDBY3hi0Gj+AH3SSDi5+hKrHMNgPR/Y6HR2Vid0A=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
   pythonImportsCheck = [ "astropy_iers_data" ];
