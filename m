From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.aw-watcher-nvim: init at 2025-03-06
Date: Sun, 16 Mar 2025 23:00:17 +0000
Message-ID: <390520.patch.656d55747907@nixpkgs.nixlore.dev>
In-Reply-To: <390520@nixpkgs.nixlore.dev>
References: <390520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390520/commits/656d55747907d555897a0308f259ae8e6f2f4054
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 1a9970e79c48..e567266349b1 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1188,6 +1188,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  aw-watcher-nvim = buildVimPlugin {
+    pname = "aw-watcher.nvim";
+    version = "2025-03-06";
+    src = fetchFromGitHub {
+      owner = "lowitea";
+      repo = "aw-watcher.nvim";
+      rev = "9030f9b851578fce7cec5fa3d7b54556eb7e270f";
+      sha256 = "0nsmfb508x03n0hvlnhcjzgqwwg8rp8wa2a5r7wz4z1hrs03hscx";
+    };
+    meta.homepage = "https://github.com/lowitea/aw-watcher.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   aw-watcher-vim = buildVimPlugin {
     pname = "aw-watcher-vim";
     version = "2023-10-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index d3b32a942f4a..b5ac5a364d9e 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -91,6 +91,7 @@ https://github.com/gaoDean/autolist.nvim/,,
 https://github.com/vim-scripts/autoload_cscope.vim/,,
 https://github.com/nullishamy/autosave.nvim/,HEAD,
 https://github.com/ActivityWatch/aw-watcher-vim/,HEAD,
+https://github.com/lowitea/aw-watcher.nvim/,HEAD,
 https://github.com/rafi/awesome-vim-colorschemes/,,
 https://github.com/AhmedAbdulrahman/aylin.vim/,,
 https://github.com/ayu-theme/ayu-vim/,,
