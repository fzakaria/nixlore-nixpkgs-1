From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python311Packages.aiobotocore: 2.9.1 -> 2.11.2
Date: Sat, 24 Feb 2024 11:05:19 +0000
Message-ID: <291110.patch.b3d33e184fb7@nixpkgs.nixlore.dev>
In-Reply-To: <291110@nixpkgs.nixlore.dev>
References: <291110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291110/commits/b3d33e184fb7849be86abeb2459fdf8a5692ba71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiobotocore/compare/refs/tags/2.9.1...2.11.2

Changelog: https://github.com/aio-libs/aiobotocore/releases/tag/2.11.2
---
 pkgs/development/python-modules/aiobotocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index a4fc2ce3973b..15eeb18989cc 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "2.9.1";
+  version = "2.11.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "aiobotocore";
     rev = "refs/tags/${version}";
-    hash = "sha256-cODdmP/O24fNIugzl4AYdf3g4Gzwx3JseYKbZKgEPbc=";
+    hash = "sha256-H9nsLPxjv3H5y6+5piBt6Pb+Wks4vwOitM+WQtyViPs=";
   };
 
   # Relax version constraints: aiobotocore works with newer botocore versions
