From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.werkzeug: 3.0.4 -> 3.0.6
Date: Fri, 01 Nov 2024 17:54:15 +0000
Message-ID: <352939.patch.50b920e62d13@nixpkgs.nixlore.dev>
In-Reply-To: <352939@nixpkgs.nixlore.dev>
References: <352939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352939/commits/50b920e62d134f9405def9204a7e3442ee89e495
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://werkzeug.palletsprojects.com/en/3.0.x/changes/#version-3-0-5
https://werkzeug.palletsprojects.com/en/stable/changes/#version-3-0-6
(cherry picked from commit 0b96d8b9a46a67429bdd757b99431f0378691632)
---
 pkgs/development/python-modules/werkzeug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index dbd79284dd6f..5fcf13a5e2d1 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "werkzeug";
-  version = "3.0.4";
+  version = "3.0.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NPI3FQayUN9NT4S/57CSHkdiUldiu9k2YUkJ/iXNcwY=";
+    hash = "sha256-qN1Z1N4oynBHGjTLp5vtX37y4Danazqwg1R0JG60H40=";
   };
 
   build-system = [ flit-core ];
