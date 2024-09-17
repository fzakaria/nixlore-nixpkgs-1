From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyqt3d: 5.15.6 -> 5.15.7
Date: Tue, 17 Sep 2024 00:51:56 +0000
Message-ID: <342427.patch.c7874e771601@nixpkgs.nixlore.dev>
In-Reply-To: <342427@nixpkgs.nixlore.dev>
References: <342427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342427/commits/c7874e7716019e907aecf578e969535a9f83471c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57b0f80b637ffc890532c00242a205e26a12f8c1)
---
 pkgs/development/python-modules/pyqt3d/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt3d/default.nix b/pkgs/development/python-modules/pyqt3d/default.nix
index 5c26e705bea6..02eae06bd616 100644
--- a/pkgs/development/python-modules/pyqt3d/default.nix
+++ b/pkgs/development/python-modules/pyqt3d/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pyqt3d";
-  version = "5.15.6";
+  version = "5.15.7";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "PyQt3D";
     inherit version;
-    hash = "sha256-fWxtVc2PwiGzE8mVwPhymjdxFJJvA3f46QEdRevziBw=";
+    hash = "sha256-6ng+tUbH2tLV6q+C6lBQ3eRSVamELgoddYSIHp4lqVE=";
   };
 
   postPatch = ''
