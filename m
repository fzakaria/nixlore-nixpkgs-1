From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.aioamazondevices: 18.0.4 -> 18.1.2
Date: Fri, 11 Dec 2026 15:52:14 +0000
Message-ID: <600860.patch.07b879c7181a@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/07b879c7181aad6df555a5914edbbea52793f4ff
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aioamazondevices/compare/v18.0.4...v18.1.2

Changelog: https://github.com/chemelli74/aioamazondevices/blob/v18.1.2/CHANGELOG.md
---
 .../development/python-modules/aioamazondevices/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index fe75b440d3d3..c1d212544087 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioamazondevices";
-  version = "18.0.4";
+  version = "18.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fzjI8xNUFO/F5k2SN+CHb6lLvqFx0tjEF9Tv3QHYBOE=";
+    hash = "sha256-P8YZFInfnz6UMH+o3/E7qX9AQPNVQDAL4jyWezXrsDg=";
   };
 
   postPatch = ''
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
-    "orjson"
+    "anyio"
   ];
 
   build-system = [ poetry-core ];
