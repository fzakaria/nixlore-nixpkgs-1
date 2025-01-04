From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebuff: update homepage
Date: Sat, 04 Jan 2025 16:46:49 +0000
Message-ID: <370897.patch.483fc9b12ba7@nixpkgs.nixlore.dev>
In-Reply-To: <370897@nixpkgs.nixlore.dev>
References: <370897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370897/commits/483fc9b12ba7633a4f1ef71bdc05bcd142695c3d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebuff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codebuff/package.nix b/pkgs/by-name/co/codebuff/package.nix
index 7d1a900111d3..8251bfce4b85 100644
--- a/pkgs/by-name/co/codebuff/package.nix
+++ b/pkgs/by-name/co/codebuff/package.nix
@@ -25,7 +25,7 @@ buildNpmPackage rec {
 
   meta = {
     description = "Use natural language to edit your codebase and run commands from your terminal faster";
-    homepage = "https://codebuff.ai";
+    homepage = "https://www.codebuff.com/";
     downloadPage = "https://www.npmjs.com/package/codebuff";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.malo ];
