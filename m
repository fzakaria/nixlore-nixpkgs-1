From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.dask-image: 2024.5.2 -> 2024.5.3
Date: Wed, 22 May 2024 05:43:41 +0000
Message-ID: <313574.patch.6a74d71938ab@nixpkgs.nixlore.dev>
In-Reply-To: <313574@nixpkgs.nixlore.dev>
References: <313574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313574/commits/6a74d71938ab28e3e90631aa8bb7014807f29bde
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask-image/compare/refs/tags/v2024.5.2...v2024.5.3
---
 pkgs/development/python-modules/dask-image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
index b2d93687988d..c7f57622801f 100644
--- a/pkgs/development/python-modules/dask-image/default.nix
+++ b/pkgs/development/python-modules/dask-image/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "dask-image";
-  version = "2024.5.2";
+  version = "2024.5.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "dask";
     repo = "dask-image";
     rev = "refs/tags/v${version}";
-    hash = "sha256-smoiGSY7ou4zPRf0+6bRoViZDwNFBIwq+Mk8Tc9vniM=";
+    hash = "sha256-kXCAqJ2Zgo/2Khvo2YcK+n4oGM219GyQ2Hsq9re1Lac=";
   };
 
   build-system = [
