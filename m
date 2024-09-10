From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-twisted: 1.14.2-unstable-2024-08-22 -> 1.14.3
Date: Tue, 10 Sep 2024 23:45:18 +0000
Message-ID: <341120.patch.7bbb22467ed4@nixpkgs.nixlore.dev>
In-Reply-To: <341120@nixpkgs.nixlore.dev>
References: <341120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341120/commits/7bbb22467ed4f30c59c612db3e430c1bb8708a60
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-twisted/compare/0f10b1500aa6c46a2b206abc690a4e00e3c7556b...v1.14.3

Changelog: https://github.com/pytest-dev/pytest-twisted/releases/tag/v1.14.3
---
 pkgs/development/python-modules/pytest-twisted/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-twisted/default.nix b/pkgs/development/python-modules/pytest-twisted/default.nix
index ca345bda486c..a430b889b53f 100644
--- a/pkgs/development/python-modules/pytest-twisted/default.nix
+++ b/pkgs/development/python-modules/pytest-twisted/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "pytest-twisted";
-  version = "1.14.2-unstable-2024-08-22";
+  version = "1.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-twisted";
-    rev = "0f10b1500aa6c46a2b206abc690a4e00e3c7556b";
+    rev = "refs/tags/v${version}";
     hash = "sha256-1dAfCa6hON0Vh9StI1Xw69IAwBzUkR6DdjQ0HNyoyME=";
   };
 
