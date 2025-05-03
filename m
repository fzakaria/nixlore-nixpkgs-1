From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cyclopts: 3.14.0 -> 3.14.2
Date: Sat, 03 May 2025 10:45:22 +0000
Message-ID: <403875.patch.12a188aaf060@nixpkgs.nixlore.dev>
In-Reply-To: <403875@nixpkgs.nixlore.dev>
References: <403875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403875/commits/12a188aaf0602e77a69f0dd35e3fef4b750ba10d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/refs/tags/v3.14.0...refs/tags/v3.14.2

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v3.14.2
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 2dadfebb67a9..8219db84dc34 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "cyclopts";
-  version = "3.14.0";
+  version = "3.14.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${version}";
-    hash = "sha256-alXKOlSM4QPkXEVhWHwoW+YxXOTQtOffbIuK8WCWTtA=";
+    hash = "sha256-vQTODRlHktmA+mf9Yy8ab8H+HVlQjK8MZ4XpjLHbozs=";
   };
 
   build-system = [
