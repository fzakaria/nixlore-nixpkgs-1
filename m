From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.visual-whitespace-nvim: init at 2025-03-31
Date: Wed, 02 Apr 2025 00:36:35 +0000
Message-ID: <395337.patch.0c505839a052@nixpkgs.nixlore.dev>
In-Reply-To: <395337@nixpkgs.nixlore.dev>
References: <395337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395337/commits/0c505839a052ca3e122e9b0c7378c083168da948
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 22a0d230ef9d..3bf595b2e8d5 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -20882,6 +20882,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  visual-whitespace-nvim = buildVimPlugin {
+    pname = "visual-whitespace.nvim";
+    version = "2025-03-31";
+    src = fetchFromGitHub {
+      owner = "mcauley-penney";
+      repo = "visual-whitespace.nvim";
+      rev = "2bdf159a49a8ed4e715b81d6e0f975dcc1751c53";
+      sha256 = "1s5iifvwznpf1dflp6y604khrmpkwx49nnv7xmm2c1jbwn0l5nyl";
+    };
+    meta.homepage = "https://github.com/mcauley-penney/visual-whitespace.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   vs-tasks-nvim = buildVimPlugin {
     pname = "vs-tasks.nvim";
     version = "2025-03-17";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0b111594a9ae..12d51e1e71e5 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1602,6 +1602,7 @@ https://github.com/jubnzv/virtual-types.nvim/,HEAD,
 https://github.com/vim-scripts/vis/,,
 https://github.com/navicore/vissort.vim/,,
 https://github.com/liuchengxu/vista.vim/,,
+https://github.com/mcauley-penney/visual-whitespace.nvim/,HEAD,
 https://github.com/EthanJWright/vs-tasks.nvim/,HEAD,
 https://github.com/Mofiqul/vscode.nvim/,,
 https://github.com/dylanaraps/wal.vim/,,
