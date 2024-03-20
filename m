From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.aionotion: 2024.03.0 -> 2024.03.1
Date: Wed, 20 Mar 2024 05:29:50 +0000
Message-ID: <297375.patch.7a367267af0d@nixpkgs.nixlore.dev>
In-Reply-To: <297375@nixpkgs.nixlore.dev>
References: <297375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297375/commits/7a367267af0d42d4acdf1223fb7d1fa745ed4fe4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bachya/aionotion/compare/refs/tags/2024.03.0...2024.03.1

Changelog: https://github.com/bachya/aionotion/releases/tag/2024.03.1
---
 pkgs/development/python-modules/aionotion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionotion/default.nix b/pkgs/development/python-modules/aionotion/default.nix
index 918900c34a47..f998fbdb3e55 100644
--- a/pkgs/development/python-modules/aionotion/default.nix
+++ b/pkgs/development/python-modules/aionotion/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aionotion";
-  version = "2024.03.0";
+  version = "2024.03.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "bachya";
     repo = "aionotion";
     rev = "refs/tags/${version}";
-    hash = "sha256-BsbfLb5wCVxR8v2U2Zzt7LMl7XJcZWfVjZN47VDkhFc=";
+    hash = "sha256-FPXltYgjU6ym/UhWEEbMBIJ+7REf+m5t0FnB/ZBeiM8=";
   };
 
   nativeBuildInputs = [
