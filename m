From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] python312Packages.pyogrio: 0.10.0 -> 0.11.0
Date: Fri, 09 May 2025 16:40:59 +0000
Message-ID: <405646.patch.5739f5e0744c@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646/commits/5739f5e0744cbcab1a2e7f5f38b1a4d665f181d2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geopandas/pyogrio/compare/refs/tags/v0.10.0...refs/tags/v0.11.0

Changelog: https://github.com/geopandas/pyogrio/blob/refs/tags/v0.11.0/CHANGES.md
---
 pkgs/development/python-modules/pyogrio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyogrio/default.nix b/pkgs/development/python-modules/pyogrio/default.nix
index ffba2dbdfcb9..3ada3c1488eb 100644
--- a/pkgs/development/python-modules/pyogrio/default.nix
+++ b/pkgs/development/python-modules/pyogrio/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pyogrio";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
   disabled = pythonOlder "3.9";
 
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "geopandas";
     repo = "pyogrio";
     tag = "v${version}";
-    hash = "sha256-AyKBktZWzUxD1HKKp89gQ97c4WPB5PkXnkFqN+RHx7c=";
+    hash = "sha256-3XrP3/sqGRtA+sfaoOV/ByGAtfpGZB5RYRr5lyYZUj0=";
   };
 
   postPatch = ''
