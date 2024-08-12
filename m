From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.keras: 3.4.1 -> 3.5.0
Date: Mon, 12 Aug 2024 20:58:43 +0000
Message-ID: <334236.patch.d779469fdd0a@nixpkgs.nixlore.dev>
In-Reply-To: <334236@nixpkgs.nixlore.dev>
References: <334236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334236/commits/d779469fdd0a6f2a5a661341dd11f69336365ab0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keras-team/keras/compare/refs/tags/v3.4.1...v3.5.0

Changelog: https://github.com/keras-team/keras/releases/tag/v3.5.0
---
 pkgs/development/python-modules/keras/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index b7256ec3ccd9..ac5d47623a8a 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -19,11 +19,12 @@
   packaging,
   rich,
   tensorflow,
+  tf-keras,
 }:
 
 buildPythonPackage rec {
   pname = "keras";
-  version = "3.4.1";
+  version = "3.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -32,7 +33,7 @@ buildPythonPackage rec {
     owner = "keras-team";
     repo = "keras";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Pp84wTvcrWnxuksYUrzs9amapwBC8yU1PA0PE5dRl6k=";
+    hash = "sha256-hp+kKsKI2Jmh30/KeUZ+uBW0MG49+QgsyR5yCS63p08=";
   };
 
   build-system = [
@@ -51,6 +52,7 @@ buildPythonPackage rec {
     packaging
     rich
     tensorflow
+    tf-keras
   ];
 
   pythonImportsCheck = [
