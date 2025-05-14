From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-snoo: 0.6.5 -> 0.6.6
Date: Wed, 14 May 2025 20:22:47 +0000
Message-ID: <407153.patch.8eb3442aa1f5@nixpkgs.nixlore.dev>
In-Reply-To: <407153@nixpkgs.nixlore.dev>
References: <407153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407153/commits/8eb3442aa1f5084dca6e6877093cfac9b24d2a70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lash-L/python-snoo/compare/refs/tags/v0.6.5...refs/tags/v0.6.6

Changelog: https://github.com/Lash-L/python-snoo/blob/v0.6.6/CHANGELOG.md
---
 pkgs/development/python-modules/python-snoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-snoo/default.nix b/pkgs/development/python-modules/python-snoo/default.nix
index 4b97206e03b1..6eca6c123bd4 100644
--- a/pkgs/development/python-modules/python-snoo/default.nix
+++ b/pkgs/development/python-modules/python-snoo/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-snoo";
-  version = "0.6.5";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lash-L";
     repo = "python-snoo";
     tag = "v${version}";
-    hash = "sha256-vge7tCtKigBIOyInJVVztLdbr1trXTRu3Xbcst2VZN0=";
+    hash = "sha256-Aj9d45EKjv4xAs/Y9/8ew+aDe/GFGSxQeSG1SAObqE0=";
   };
 
   postPatch = ''
