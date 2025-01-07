From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymc: 5.20.1 -> 5.21.0
Date: Tue, 07 Jan 2025 22:30:04 +0000
Message-ID: <371939.patch.e0525d061a3d@nixpkgs.nixlore.dev>
In-Reply-To: <371939@nixpkgs.nixlore.dev>
References: <371939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371939/commits/e0525d061a3d1e0a1771cbcb0a2b3a6155f6628c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/refs/tags/v5.20.1...v5.21.0

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v5.21.0
---
 pkgs/development/python-modules/pymc/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index 4ac12b51bddb..031a08ff866e 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "pymc";
-  version = "5.20.1";
+  version = "5.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${version}";
-    hash = "sha256-Vc+yjMd5XCM97Y0JIfII+PfNz0rx1hi9N370mgBbO+8=";
+    hash = "sha256-Zn6Yyacq7k+Xzu2VwdvXl5IRZbgYUIiOkZ0Q87I/BXo=";
   };
 
   postPatch = ''
@@ -42,10 +42,6 @@ buildPythonPackage rec {
     versioneer
   ];
 
-  pythonRelaxDeps = [
-    "pytensor"
-  ];
-
   dependencies = [
     arviz
     cachetools
