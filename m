From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bx-py-utils: 93 -> 94
Date: Wed, 07 Aug 2024 22:12:15 +0000
Message-ID: <333101.patch.b7c13f0006f6@nixpkgs.nixlore.dev>
In-Reply-To: <333101@nixpkgs.nixlore.dev>
References: <333101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333101/commits/b7c13f0006f68f41830c4b7733972eb915df73bf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boxine/bx_py_utils/compare/refs/tags/v93...v94

Changelog: https://github.com/boxine/bx_py_utils/releases/tag/refs/tags/v94
---
 pkgs/development/python-modules/bx-py-utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bx-py-utils/default.nix b/pkgs/development/python-modules/bx-py-utils/default.nix
index f1825c5ae789..72872780f8d0 100644
--- a/pkgs/development/python-modules/bx-py-utils/default.nix
+++ b/pkgs/development/python-modules/bx-py-utils/default.nix
@@ -16,9 +16,9 @@
 
 buildPythonPackage rec {
   pname = "bx-py-utils";
-  version = "93";
+  version = "94";
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   pyproject = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "boxine";
     repo = "bx_py_utils";
     rev = "refs/tags/v${version}";
-    hash = "sha256-4xZOj6A2RKz7zOhFkLcSM7D870PfOljI8jn2+gKeYk4=";
+    hash = "sha256-IvmH0D3544zBukDQN6mea/nI1G4qZL+8KbIcF1Pehc8=";
   };
 
   postPatch = ''
