From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] tree-sitter-grammars: update orga for cuda grammar
Date: Thu, 20 Mar 2025 09:09:18 +0000
Message-ID: <391520.patch.524d5d8df04d@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520/commits/524d5d8df04d4c0d477f0cfbad7b27a6ff485209
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index bb46893245a6..5453ab604faf 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -236,7 +236,7 @@ let
       repo = "tree-sitter-commonlisp";
     };
     "tree-sitter-cuda" = {
-      orga = "thehamsta";
+      orga = "tree-sitter-grammars";
       repo = "tree-sitter-cuda";
     };
     "tree-sitter-glsl" = {
