From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.telescope-emoji-nvim: init at 2022-12-08
Date: Wed, 22 May 2024 16:47:39 +0000
Message-ID: <313731.patch.a9ae4b4b6793@nixpkgs.nixlore.dev>
In-Reply-To: <313731@nixpkgs.nixlore.dev>
References: <313731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313731/commits/a9ae4b4b67939b0980b0a27555edbf1e41e65ca9
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d6089e70b84d..a115470f18a8 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10593,6 +10593,18 @@ final: prev:
     meta.homepage = "https://github.com/nvim-telescope/telescope-dap.nvim/";
   };
 
+  telescope-emoji-nvim = buildVimPlugin {
+    pname = "telescope-emoji.nvim";
+    version = "2022-12-08";
+    src = fetchFromGitHub {
+      owner = "xiyaowong";
+      repo = "telescope-emoji.nvim";
+      rev = "86248d97be84a1ce83f0541500ef9edc99ea2aa1";
+      sha256 = "18m46gj68xv6basaqzbschr60sc9xzi4dx21cvnx401bk97cqpgi";
+    };
+    meta.homepage = "https://github.com/xiyaowong/telescope-emoji.nvim/";
+  };
+
   telescope-file-browser-nvim = buildVimPlugin {
     pname = "telescope-file-browser.nvim";
     version = "2024-04-23";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 7637b8d34ef2..e0aafcc99f92 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -890,6 +890,7 @@ https://github.com/GustavoKatel/telescope-asynctasks.nvim/,,
 https://github.com/nvim-telescope/telescope-cheat.nvim/,,
 https://github.com/fannheyward/telescope-coc.nvim/,,
 https://github.com/nvim-telescope/telescope-dap.nvim/,,
+https://github.com/xiyaowong/telescope-emoji.nvim/,HEAD,
 https://github.com/nvim-telescope/telescope-file-browser.nvim/,,
 https://github.com/nvim-telescope/telescope-frecency.nvim/,,
 https://github.com/nvim-telescope/telescope-fzf-native.nvim/,,
