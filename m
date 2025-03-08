From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] interactive-html-bom: fix kicad dependency
Date: Sat, 08 Mar 2025 23:39:20 +0000
Message-ID: <388321.patch.94dca88027ad@nixpkgs.nixlore.dev>
In-Reply-To: <388321@nixpkgs.nixlore.dev>
References: <388321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388321/commits/94dca88027ad28a47c816e3166ddfd3fd57fd420
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index 233888ec0883..002eca8316b1 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  kicad-small,
   lib,
   python3Packages,
 }:
@@ -22,7 +21,7 @@ python3Packages.buildPythonApplication rec {
   dependencies = [
     python3Packages.jsonschema
     python3Packages.wxpython
-    kicad-small
+    python3Packages.kicad
   ];
 
   # has no tests
