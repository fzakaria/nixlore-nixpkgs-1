From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imap-tools: 1.16.0 -> 1.17.2
Date: Sat, 12 Dec 2026 03:34:31 +0000
Message-ID: <601153.patch.ac5f1235f5e7@nixpkgs.nixlore.dev>
In-Reply-To: <601153@nixpkgs.nixlore.dev>
References: <601153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601153/commits/ac5f1235f5e78136c9537b6df31f6fa7aa7067f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ikvk/imap_tools/compare/v1.16.0...v1.17.2

Changelog: https://github.com/ikvk/imap_tools/blob/v1.17.2/docs/release_notes.rst
---
 pkgs/development/python-modules/imap-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index 358d9df7d3a1..673d909368a6 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imap-tools";
-  version = "1.16.0";
+  version = "1.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ikvk";
     repo = "imap_tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YYGL39bPYFST7NRtYml9Ui5Mym4rK/v1WRrHeNzf4Jc=";
+    hash = "sha256-7BN1t+7bEmSvEOic/aKQGmoXAnJ1f7R5sOrgw8rI2Sk=";
   };
 
   build-system = [ setuptools ];
