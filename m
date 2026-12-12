From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niquests: 3.21.3 -> 3.21.5
Date: Sat, 12 Dec 2026 03:22:22 +0000
Message-ID: <601149.patch.72dba5db83d2@nixpkgs.nixlore.dev>
In-Reply-To: <601149@nixpkgs.nixlore.dev>
References: <601149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601149/commits/72dba5db83d2e9553d9200d43365d4298a2216fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/niquests/compare/v3.21.3...v3.21.5

Changelog: https://github.com/jawah/niquests/blob/v3.21.5/HISTORY.md
---
 pkgs/development/python-modules/niquests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index f00ba20aeb59..1956bd6713d3 100644
--- a/pkgs/development/python-modules/niquests/default.nix
+++ b/pkgs/development/python-modules/niquests/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "niquests";
-  version = "3.21.3";
+  version = "3.21.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "niquests";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UzT2fUuhFxjGHsNFH3v8DZisrByHpgqGp7M6BjG3nVY=";
+    hash = "sha256-lOEuQpMJSzgKt8jw4swgxpmYoZAMROdF964/4nyxr6U=";
   };
 
   build-system = [ hatchling ];
