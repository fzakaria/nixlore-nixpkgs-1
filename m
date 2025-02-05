From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aionut: 4.3.3 -> 4.3.4
Date: Wed, 05 Feb 2025 08:18:46 +0000
Message-ID: <379532.patch.ba5ef115ad5a@nixpkgs.nixlore.dev>
In-Reply-To: <379532@nixpkgs.nixlore.dev>
References: <379532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379532/commits/ba5ef115ad5af3f2923ddcf37f288d07aa86d615
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/aionut/compare/refs/tags/v4.3.3...v4.3.4

Changelog: https://github.com/bdraco/aionut/blob/4.3.4/CHANGELOG.md
---
 pkgs/development/python-modules/aionut/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionut/default.nix b/pkgs/development/python-modules/aionut/default.nix
index d20e73abf85d..565ed0e89ecc 100644
--- a/pkgs/development/python-modules/aionut/default.nix
+++ b/pkgs/development/python-modules/aionut/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aionut";
-  version = "4.3.3";
+  version = "4.3.4";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "aionut";
     tag = "v${version}";
-    hash = "sha256-DCWfa5YfrB7MTf78AeSHDgiZzLNXoiNLnty9a+Sr9tQ=";
+    hash = "sha256-mpWAxv6RUTecGp6Zdka+gC+12JWcPQaKgJlqGgEINu0=";
   };
 
   build-system = [ poetry-core ];
