From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ada: 0.9.0 -> 0.9.2
Date: Sat, 12 Dec 2026 16:32:50 +0000
Message-ID: <601419.patch.ba3f8318728e@nixpkgs.nixlore.dev>
In-Reply-To: <601419@nixpkgs.nixlore.dev>
References: <601419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601419/commits/ba3f8318728e4e9e0ed03b0961244cdb0d5fd472
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/briot/tree-sitter-ada/compare/0a4c27dc1308a9d2742de22e5fcfc0c137b3d3f3...b1d2035a83c43c0c66bf249ef8188ddfd12b9ca0

Assisted-by: OpenCode (Qwen4-35B-A3B)
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dacdb965af74..50fbb3a345af 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -8,9 +8,9 @@
 {
 
   ada = {
-    version = "0.9.0";
-    url = "github:briot/tree-sitter-ada/0a4c27dc1308a9d2742de22e5fcfc0c137b3d3f3";
-    hash = "sha256-K5JJjDQwHuHZ6oQaLwJHYJxmFpR+4ENEeiZO2Q0gsk4=";
+    version = "0.9.2";
+    url = "github:briot/tree-sitter-ada/b1d2035a83c43c0c66bf249ef8188ddfd12b9ca0";
+    hash = "sha256-/LApgZi83buTd5mHiSv1nejk9yVA2dNtT5DB21g1LtQ=";
     meta = {
       license = lib.licenses.mit;
     };
