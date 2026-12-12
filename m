From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ada: 0.9.0 -> 0.9.1
Date: Sat, 12 Dec 2026 16:32:50 +0000
Message-ID: <601419.patch.77aff947b251@nixpkgs.nixlore.dev>
In-Reply-To: <601419@nixpkgs.nixlore.dev>
References: <601419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601419/commits/77aff947b2512d70c1c0cd4bbfffa7bc8f2d9cb5
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/briot/tree-sitter-ada/compare/0a4c27dc1308a9d2742de22e5fcfc0c137b3d3f3...477421622b2d693c285c4a4b766de1922b4c4645
Assisted-by: OpenCode (Qwen4-35B-A3B)
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dacdb965af74..3c28fca18d4b 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -8,9 +8,9 @@
 {
 
   ada = {
-    version = "0.9.0";
-    url = "github:briot/tree-sitter-ada/0a4c27dc1308a9d2742de22e5fcfc0c137b3d3f3";
-    hash = "sha256-K5JJjDQwHuHZ6oQaLwJHYJxmFpR+4ENEeiZO2Q0gsk4=";
+    version = "0.9.1";
+    url = "github:briot/tree-sitter-ada/477421622b2d693c285c4a4b766de1922b4c4645";
+    hash = "sha256-Ysgle4NKbTqy4tP/zsHcthl5V1CVaAVCwunV6RXBb9k=";
     meta = {
       license = lib.licenses.mit;
     };
