From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 14 Apr 2025 17:34:11 +0000
Message-ID: <398626.patch.f1375c1c02af@nixpkgs.nixlore.dev>
In-Reply-To: <398626@nixpkgs.nixlore.dev>
References: <398626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398626/commits/f1375c1c02af068b788034eabc3e333f11d21d41
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/generated.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 78027c77ea40..6113eb499a68 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -217,6 +217,17 @@
     };
     meta.homepage = "https://github.com/ambroisie/tree-sitter-bp";
   };
+  brightscript = buildGrammar {
+    language = "brightscript";
+    version = "0.0.0+rev=48ce168";
+    src = fetchFromGitHub {
+      owner = "ajdelcimmuto";
+      repo = "tree-sitter-brightscript";
+      rev = "48ce1687125c6dfefcc7a1bef19fa0f0f00426cc";
+      hash = "sha256-eVHAl8qykIS90SpWHvpT6VEqjKuXCX8zIYlRGlhUm7w=";
+    };
+    meta.homepage = "https://github.com/ajdelcimmuto/tree-sitter-brightscript";
+  };
   c = buildGrammar {
     language = "c";
     version = "0.0.0+rev=2a265d6";
