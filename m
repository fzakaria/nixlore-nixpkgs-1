From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.albumentations: 1.4.17 -> 1.4.18
Date: Sun, 20 Oct 2024 17:08:05 +0000
Message-ID: <350060.patch.3a424b8d3d74@nixpkgs.nixlore.dev>
In-Reply-To: <350060@nixpkgs.nixlore.dev>
References: <350060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350060/commits/3a424b8d3d7473298f84f57b77d0bed2c92a1e06
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/albumentations-team/albumentations/compare/refs/tags/1.4.17...1.4.18

Changelog: https://github.com/albumentations-team/albumentations/releases/tag/1.4.18
---
 pkgs/development/python-modules/albumentations/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index 200b56ee89e1..1f44d339500d 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -15,6 +15,7 @@
   pydantic,
   pyyaml,
   scikit-image,
+  scipy,
 
   # optional dependencies
   huggingface-hub,
@@ -30,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "albumentations";
-  version = "1.4.17";
+  version = "1.4.18";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -39,7 +40,7 @@ buildPythonPackage rec {
     owner = "albumentations-team";
     repo = "albumentations";
     rev = "refs/tags/${version}";
-    hash = "sha256-4JOqaSpBXSrAR3qrOeab+PvhXPcoEnblO0n9TSqW0bY=";
+    hash = "sha256-uAYnbglBT1mduyRnsWWjZ8axG7DzZEVcgAVeMLF48oM=";
   };
 
   patches = [
@@ -58,6 +59,7 @@ buildPythonPackage rec {
     pydantic
     pyyaml
     scikit-image
+    scipy
   ];
 
   optional-dependencies = {
