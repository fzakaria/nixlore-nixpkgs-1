From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-rapidjson: 1.16 -> 1.18
Date: Thu, 18 Jul 2024 14:44:19 +0000
Message-ID: <328194.patch.67c2c1057b4e@nixpkgs.nixlore.dev>
In-Reply-To: <328194@nixpkgs.nixlore.dev>
References: <328194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328194/commits/67c2c1057b4e016b638008701334fdf266353139
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-rapidjson/python-rapidjson/compare/refs/tags/v1.16...v1.18

Changelog: https://github.com/python-rapidjson/python-rapidjson/blob/refs/tags/v1.18/CHANGES.rst
---
 .../development/python-modules/python-rapidjson/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-rapidjson/default.nix b/pkgs/development/python-modules/python-rapidjson/default.nix
index d6efce383b80..3ea015c19d51 100644
--- a/pkgs/development/python-modules/python-rapidjson/default.nix
+++ b/pkgs/development/python-modules/python-rapidjson/default.nix
@@ -30,7 +30,7 @@ let
   });
 in
 buildPythonPackage rec {
-  version = "1.16";
+  version = "1.18";
   pname = "python-rapidjson";
   disabled = pythonOlder "3.8";
 
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "python-rapidjson";
     repo = "python-rapidjson";
     rev = "refs/tags/v${version}";
-    hash = "sha256-4Z8cNu6tK5/yAu6b9Vb/EdXQj+fQgeT0QIszTEUurVM=";
+    hash = "sha256-4gJm6EnT6YNg+EkkBPiPQ4TBGG/u+FZTK4bKWyqw1pM=";
   };
 
   patches = [
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     pytestCheckHook
