From: "Ryan Lynch" <rynplynch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nvim-orgmode has forked milisims old repo, to be used going forward
Date: Thu, 01 May 2025 21:22:20 +0000
Message-ID: <403455.patch.282a8789cada@nixpkgs.nixlore.dev>
In-Reply-To: <403455@nixpkgs.nixlore.dev>
References: <403455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403455/commits/282a8789cadae18c380af4112a5a321c0e53b5fa
X-GitHub-Login: rynplynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index e1b56866ba44..ce7dfeff4faf 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -393,7 +393,7 @@ let
       repo = "tree-sitter-prisma";
     };
     "tree-sitter-org-nvim" = {
-      orga = "milisims";
+      orga = "nvim-orgmode";
       repo = "tree-sitter-org";
     };
     "tree-sitter-hcl" = {
