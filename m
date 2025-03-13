From: "Carman Fu" <futarimiti@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.treewalker-nvim: init at 2025-03-08
Date: Thu, 13 Mar 2025 17:02:38 +0000
Message-ID: <389559.patch.36f4e18dd259@nixpkgs.nixlore.dev>
In-Reply-To: <389559@nixpkgs.nixlore.dev>
References: <389559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389559/commits/36f4e18dd259b65faae53ed198143ba0fda9e6d1
X-GitHub-Login: Futarimiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 60ef35b40c8b..f3eced45a3cd 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14217,6 +14217,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  treewalker-nvim = buildVimPlugin {
+    pname = "treewalker.nvim";
+    version = "2025-03-08";
+    src = fetchFromGitHub {
+      owner = "aaronik";
+      repo = "treewalker.nvim";
+      rev = "0bad88a449642fca1080930260482628b692841a";
+      sha256 = "088ksm6rvj4vabrisbpg2xngc11bbqihms57rz0dw22mbr7chy6q";
+    };
+    meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   tremor-vim = buildVimPlugin {
     pname = "tremor-vim";
     version = "2021-09-07";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 6f979360ea2a..63ff4dadbd77 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1090,6 +1090,7 @@ https://github.com/markonm/traces.vim/,,
 https://github.com/tjdevries/train.nvim/,,
 https://github.com/xiyaowong/transparent.nvim/,HEAD,
 https://github.com/Wansmer/treesj/,main,
+https://github.com/aaronik/treewalker.nvim/,HEAD,
 https://github.com/tremor-rs/tremor-vim/,,
 https://github.com/cappyzawa/trim.nvim/,,
 https://github.com/simonmclean/triptych.nvim/,HEAD,
