From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.yolink-api: 0.5.0 -> 0.5.1
Date: Tue, 08 Apr 2025 15:41:42 +0000
Message-ID: <397147.patch.39c3365e9a27@nixpkgs.nixlore.dev>
In-Reply-To: <397147@nixpkgs.nixlore.dev>
References: <397147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397147/commits/39c3365e9a27d9ad8ed0a64f7b5317df03dec0af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/YoSmart-Inc/yolink-api/compare/refs/tags/v0.5.0...v0.5.1

Changelog: https://github.com/YoSmart-Inc/yolink-api/releases/tag/v0.5.1
---
 pkgs/development/python-modules/yolink-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index 7da9f5c0eea9..41f87abf5c9d 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "yolink-api";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "YoSmart-Inc";
     repo = "yolink-api";
     tag = "v${version}";
-    hash = "sha256-04Hx1Rl15yH0VB5sCyDymRXBSOQ1wnmZOfy6PUKTGWg=";
+    hash = "sha256-pxVa0zNIw7X1XqDpk90eJFxMCyoidWGrm4Z4+v9SYxU=";
   };
 
   build-system = [ setuptools ];
