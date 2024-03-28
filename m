From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.smart-open: 7.0.1 -> 7.0.4
Date: Thu, 28 Mar 2024 17:11:01 +0000
Message-ID: <299803.patch.e448740e99ee@nixpkgs.nixlore.dev>
In-Reply-To: <299803@nixpkgs.nixlore.dev>
References: <299803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299803/commits/e448740e99ee7655293455eb723354612aaf4828
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RaRe-Technologies/smart_open/compare/refs/tags/v7.0.1...v7.0.4

Changelog: https://github.com/piskvorky/smart_open/releases/tag/v7.0.4
---
 pkgs/development/python-modules/smart-open/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 53aa2d76f6aa..9caed11c1015 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "smart-open";
-  version = "7.0.1";
+  version = "7.0.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "RaRe-Technologies";
     repo = "smart_open";
     rev = "refs/tags/v${version}";
-    hash = "sha256-yGy4xNoHCE+LclBBTMVtTKP6GYZ5w09NJ0OmsUPnir4=";
+    hash = "sha256-4HOTaF6AKXGlVCvSGKnnaH73aa4IO0aRxz03XQ4gSd8=";
   };
 
   build-system = [
@@ -90,6 +90,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library for efficient streaming of very large file";
     homepage = "https://github.com/RaRe-Technologies/smart_open";
+    changelog = "https://github.com/piskvorky/smart_open/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ jyp ];
   };
