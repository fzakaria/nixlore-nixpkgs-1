From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.glueviz: 1.17.1 -> 1.21.0
Date: Fri, 12 Apr 2024 12:50:28 +0000
Message-ID: <303606.patch.8bb1d4527b0d@nixpkgs.nixlore.dev>
In-Reply-To: <303606@nixpkgs.nixlore.dev>
References: <303606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303606/commits/8bb1d4527b0d35b15808fd8cdc6079a4fb300e6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glueviz/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glueviz/default.nix b/pkgs/development/python-modules/glueviz/default.nix
index bb25d2edd3a9..bdab86b5ccfc 100644
--- a/pkgs/development/python-modules/glueviz/default.nix
+++ b/pkgs/development/python-modules/glueviz/default.nix
@@ -22,6 +22,7 @@
 , pvextractor
 , openpyxl
 , echo
+, fast-histogram
 , pytest
 , pytest-flakes
 , pytest-cov
@@ -29,7 +30,7 @@
 
 buildPythonPackage rec {
   pname = "glueviz";
-  version = "1.17.1";
+  version = "1.21.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -38,7 +39,7 @@ buildPythonPackage rec {
     owner = "glue-viz";
     repo = "glue";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-nr84GJAGnpKzjZEFNsQujPysSQENwGxdNfPIYUCJkK4=";
+    sha256 = "sha256-C9UqDdhPcaznidiDlQO27Vgct2MT9gVlH740hoYg3Bc=";
   };
 
   buildInputs = [ pyqt-builder ];
@@ -61,6 +62,7 @@ buildPythonPackage rec {
     pvextractor
     openpyxl
     echo
+    fast-histogram
   ];
 
   dontConfigure = true;
