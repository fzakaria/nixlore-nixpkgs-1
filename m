From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aiostreammagic: 2.6.0 -> 2.8.1
Date: Wed, 16 Oct 2024 07:55:34 +0000
Message-ID: <348974.patch.5ece10ef7bdc@nixpkgs.nixlore.dev>
In-Reply-To: <348974@nixpkgs.nixlore.dev>
References: <348974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348974/commits/5ece10ef7bdce536c640dca4cae6b8b7a5b49c2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noahhusby/aiostreammagic/compare/refs/tags/2.6.0...2.8.1

Changelog: https://github.com/noahhusby/aiostreammagic/releases/tag/2.8.1
---
 pkgs/development/python-modules/aiostreammagic/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiostreammagic/default.nix b/pkgs/development/python-modules/aiostreammagic/default.nix
index 0cc0cc13243f..112e84f2d469 100644
--- a/pkgs/development/python-modules/aiostreammagic/default.nix
+++ b/pkgs/development/python-modules/aiostreammagic/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
@@ -13,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "aiostreammagic";
-  version = "2.6.0";
+  version = "2.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,7 +21,7 @@ buildPythonPackage rec {
     owner = "noahhusby";
     repo = "aiostreammagic";
     rev = "refs/tags/${version}";
-    hash = "sha256-Clio8JBxlZillqZIYuM8rLcXJeAIS81iXJiopevgpjc=";
+    hash = "sha256-xXKI7qbIAyG957TTZHoA23sQvvom2TNDGSGSTlRcZUQ=";
   };
 
   pythonRelaxDeps = [ "websockets" ];
@@ -30,7 +29,6 @@ buildPythonPackage rec {
   build-system = [ poetry-core ];
 
   dependencies = [
-    aiohttp
     mashumaro
     orjson
     websockets
