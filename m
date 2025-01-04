From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.66.0 -> 1.67.0
Date: Sat, 04 Jan 2025 01:19:11 +0000
Message-ID: <370770.patch.32764e9d2a17@nixpkgs.nixlore.dev>
In-Reply-To: <370770@nixpkgs.nixlore.dev>
References: <370770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370770/commits/32764e9d2a1783e0d73b125cd2da38e31627b045
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/valos/Komikku/compare/v1.66.0...v1.67.0
Changelog: https://codeberg.org/valos/Komikku/releases/tag/v1.67.0
(cherry picked from commit 59bb5daf312bbb48a3432d6866b7f0b7cbec0966)
---
 pkgs/by-name/ko/komikku/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 8f2c64a03ccc..9196907387ea 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -23,16 +23,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.66.0";
-
-  format = "other";
+  version = "1.67.0";
+  pyproject = false;
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "valos";
     repo = "Komikku";
     rev = "v${version}";
-    hash = "sha256-hrQZZ0pZhn+Ph7it6LPFtRMN9mvgFkG//zEi+pVb8n4=";
+    hash = "sha256-vWAYsImJseEQvgq7vreqS76M963zfuL56R87P3od9m4=";
   };
 
   nativeBuildInputs = [
