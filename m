From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyblu: 1.0.4 -> 2.0.0
Date: Sat, 02 Nov 2024 23:51:42 +0000
Message-ID: <353245.patch.cb69ac6dbe4b@nixpkgs.nixlore.dev>
In-Reply-To: <353245@nixpkgs.nixlore.dev>
References: <353245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353245/commits/cb69ac6dbe4be6385df0970b7e0d4825d780444c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LouisChrist/pyblu/compare/refs/tags/v1.0.4...v2.0.0

Changelog: https://github.com/LouisChrist/pyblu/releases/tag/v2.0.0
---
 pkgs/development/python-modules/pyblu/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index c149661969ea..a8c8f4ec066a 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -12,18 +12,16 @@
 
 buildPythonPackage rec {
   pname = "pyblu";
-  version = "1.0.4";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LouisChrist";
     repo = "pyblu";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BDuptBC72XG+q/5MlbPMjYDIhWKg4gfEo2pLOflwQaM=";
+    hash = "sha256-Y/9mPaOgynQock8nakjQHCs9VUs7w7EysYsGsDOM87Y=";
   };
 
-  pythonRelaxDeps = [ "aiohttp" ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
