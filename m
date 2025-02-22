From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.msticpy: 2.15.0 -> 2.16.0
Date: Sat, 22 Feb 2025 01:54:13 +0000
Message-ID: <384110.patch.3ecd9a8608f8@nixpkgs.nixlore.dev>
In-Reply-To: <384110@nixpkgs.nixlore.dev>
References: <384110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384110/commits/3ecd9a8608f8668f0c39928d9e3d68eb407d382e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/msticpy/compare/refs/tags/v2.15.0...v2.16.0

Changelog: https://github.com/microsoft/msticpy/releases/tag/v2.16.0
---
 pkgs/development/python-modules/msticpy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msticpy/default.nix b/pkgs/development/python-modules/msticpy/default.nix
index 1c2e0f469ac4..9a48d42592bb 100644
--- a/pkgs/development/python-modules/msticpy/default.nix
+++ b/pkgs/development/python-modules/msticpy/default.nix
@@ -35,6 +35,7 @@
   networkx,
   packaging,
   pandas,
+  panel,
   pydantic,
   pygments,
   pyjwt,
@@ -49,7 +50,7 @@
 
 buildPythonPackage rec {
   pname = "msticpy";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -58,7 +59,7 @@ buildPythonPackage rec {
     owner = "microsoft";
     repo = "msticpy";
     tag = "v${version}";
-    hash = "sha256-jYLAF+6yhZo74LYDaoA/+JTd05s6VCheYpHk6ilufBM=";
+    hash = "sha256-At7jYWrMcMVb2rWoQbtSAAqw1WRKLndPtn9qgmg03oI=";
   };
 
   pythonRelaxDeps = [ "bokeh" ];
@@ -97,6 +98,7 @@ buildPythonPackage rec {
     networkx
     packaging
     pandas
+    panel
     pydantic
     pygments
     pyjwt
