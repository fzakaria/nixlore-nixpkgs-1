From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.66.0 -> 1.67.0
Date: Fri, 03 Jan 2025 05:46:20 +0000
Message-ID: <370504.patch.59bb5daf312b@nixpkgs.nixlore.dev>
In-Reply-To: <370504@nixpkgs.nixlore.dev>
References: <370504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370504/commits/59bb5daf312bbb48a3432d6866b7f0b7cbec0966
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/valos/Komikku/compare/v1.66.0...v1.67.0
Changelog: https://codeberg.org/valos/Komikku/releases/tag/v1.67.0
---
 pkgs/by-name/ko/komikku/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 70f1f85009aa..cf61592b4f7b 100644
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
