From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.tensorboard: 2.14.0 -> 2.15.0
Date: Fri, 27 Oct 2023 11:20:16 +0000
Message-ID: <263770.patch.6c23a04e9881@nixpkgs.nixlore.dev>
In-Reply-To: <263770@nixpkgs.nixlore.dev>
References: <263770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263770/commits/6c23a04e9881650e4f59364f228a2a96b26b357d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/tensorflow/tensorboard/releases/tag/2.15.0
---
 pkgs/development/python-modules/tensorboard/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
index 73c76d74771c..c5dd5ee55aa9 100644
--- a/pkgs/development/python-modules/tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorboard/default.nix
@@ -23,15 +23,15 @@
 
 buildPythonPackage rec {
   pname = "tensorboard";
-  version = "2.14.0";
+  version = "2.15.0";
   format = "wheel";
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version format;
     dist = "py3";
     python = "py3";
-    hash = "sha256-Nmf5dF2ZKAg2rWcwIjYshA9g7Y/v1aPjC/Bx9aj9ABc=";
+    hash = "sha256-wFtNAqOp/UvWwlJlCH1StJt5Cocd35j0+zL+l8u8etA=";
   };
 
   nativeBuildInputs = [
