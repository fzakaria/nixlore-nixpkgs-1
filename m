From: "vinylen" <victor@viclab.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.kanso-nvim: init at 2025-06-03
Date: Thu, 05 Jun 2025 05:29:08 +0000
Message-ID: <414146.patch.195e553ea6f7@nixpkgs.nixlore.dev>
In-Reply-To: <414146@nixpkgs.nixlore.dev>
References: <414146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414146/commits/195e553ea6f785d55d27346d25a721c015b03ca0
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e7415ee7d925..4c41f43d7063 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6652,6 +6652,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  kanso-nvim = buildVimPlugin {
+    pname = "kanso.nvim";
+    version = "2025-06-03";
+    src = fetchFromGitHub {
+      owner = "webhooked";
+      repo = "kanso.nvim";
+      rev = "d5975aa93bc157cfc60d4863d0704ab1d6e4deca";
+      sha256 = "17faa8mk90ch2s774lrvf17r4461askvv64b0ls95b9ilps9vl4j";
+    };
+    meta.homepage = "https://github.com/webhooked/kanso.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   kdl-vim = buildVimPlugin {
     pname = "kdl.vim";
     version = "2023-02-20";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 55b9fddd28d7..5f3dcded1e6f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -510,6 +510,7 @@ https://github.com/JuliaEditorSupport/julia-vim/,,
 https://github.com/GCBallesteros/jupytext.nvim/,HEAD,
 https://github.com/thesimonho/kanagawa-paper.nvim/,HEAD,
 https://github.com/rebelot/kanagawa.nvim/,,
+https://github.com/webhooked/kanso.nvim/,HEAD,
 https://github.com/imsnif/kdl.vim/,HEAD,
 https://github.com/anuvyklack/keymap-layer.nvim/,HEAD,
 https://github.com/mikesmithgh/kitty-scrollback.nvim/,HEAD,
