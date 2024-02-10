From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pillow-jpls: Don't use alias setuptools_scm
Date: Sat, 10 Feb 2024 15:30:08 +0000
Message-ID: <287802.patch.023403745b23@nixpkgs.nixlore.dev>
In-Reply-To: <287802@nixpkgs.nixlore.dev>
References: <287802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287802/commits/023403745b231d7ba3bc7a39869558610f7424a9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 09a086209247c1b8.
---
 pkgs/development/python-modules/pillow-jpls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow-jpls/default.nix b/pkgs/development/python-modules/pillow-jpls/default.nix
index e6d65ac381f0..cc4d7cde5c51 100644
--- a/pkgs/development/python-modules/pillow-jpls/default.nix
+++ b/pkgs/development/python-modules/pillow-jpls/default.nix
@@ -17,7 +17,7 @@
 , setuptools
 , pathspec
 , pyproject-metadata
-, setuptools_scm
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     pybind11
     scikit-build-core
     setuptools
-    setuptools_scm
+    setuptools-scm
   ];
   buildInputs = [
     charls
