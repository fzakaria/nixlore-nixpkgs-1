From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mistune: 3.1.2 -> 3.1.3
Date: Wed, 16 Apr 2025 04:53:25 +0000
Message-ID: <399061.patch.a1ee87937d65@nixpkgs.nixlore.dev>
In-Reply-To: <399061@nixpkgs.nixlore.dev>
References: <399061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399061/commits/a1ee87937d6569e337433a88c5dad14fa73bcccb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lepture/mistune/compare/refs/tags/v3.1.2...v3.1.3

Changelog: https://github.com/lepture/mistune/blob/v3.1.3/docs/changes.rst
---
 pkgs/development/python-modules/mistune/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index adbe92f6f151..02a0c37d9148 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -10,16 +10,14 @@
 
 buildPythonPackage rec {
   pname = "mistune";
-  version = "3.1.2";
+  version = "3.1.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "lepture";
     repo = "mistune";
     tag = "v${version}";
-    hash = "sha256-XvDp+X/+s6TsUC889qjTGzrde6s/BYoXUw2AblaATnI=";
+    hash = "sha256-aD+c41nuSmLUoYzK8adP0eLYRU0FihHEqG4e0b0GZ9k=";
   };
 
   dependencies = lib.optionals (pythonOlder "3.11") [
