From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.pyqtdatavisualization: 5.15.5 -> 5.15.6
Date: Wed, 02 Oct 2024 14:11:38 +0000
Message-ID: <345933.patch.60390cffa15a@nixpkgs.nixlore.dev>
In-Reply-To: <345933@nixpkgs.nixlore.dev>
References: <345933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345933/commits/60390cffa15a12d388ac68fd16ff8b24b5c21d9b
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a6a68ec60f1a7e50a9d549eb7edefb059566339)
---
 .../python-modules/pyqtdatavisualization/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtdatavisualization/default.nix b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
index 09d1ad6c752e..0d6514761f3b 100644
--- a/pkgs/development/python-modules/pyqtdatavisualization/default.nix
+++ b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pyqtdatavisualization";
-  version = "5.15.5";
+  version = "5.15.6";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "PyQtDataVisualization";
     inherit version;
-    hash = "sha256-iSf496pwhX7wDFHj379vg92fOFX0FuDVMVknYcu53H8=";
+    hash = "sha256-ntM7IOdHvGnh1hnxR7sWJcwA1u9ATb8Ha6E6n/b2Bh0=";
   };
 
   postPatch = ''
