From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledfx: 2.0.105 -> 2.0.108
Date: Tue, 08 Apr 2025 16:18:33 +0000
Message-ID: <397168.patch.32fbf415698b@nixpkgs.nixlore.dev>
In-Reply-To: <397168@nixpkgs.nixlore.dev>
References: <397168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397168/commits/32fbf415698bea8608fc403bc1444ed6b1746578
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LedFx/LedFx/blob/2.0.108/CHANGELOG.rst
---
 pkgs/by-name/le/ledfx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
index e9281a67f171..acb5f4e1923c 100644
--- a/pkgs/by-name/le/ledfx/package.nix
+++ b/pkgs/by-name/le/ledfx/package.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "ledfx";
-  version = "2.0.105";
+  version = "2.0.108";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-S/ZlEFgcFiLr0V7g0X0bjWU0YNVzA0JctFaJTK/QkpI=";
+    hash = "sha256-wfp6u2YIliufjkaLBlLVFw2/dqpHYFAfcow4iyOB2ME=";
   };
 
   pythonRelaxDeps = true;
@@ -23,7 +23,7 @@ python3.pkgs.buildPythonPackage rec {
 
   build-system = with python3.pkgs; [
     cython
-    poetry-core
+    pdm-backend
   ];
 
   dependencies = with python3.pkgs; [
