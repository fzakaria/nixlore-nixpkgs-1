From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins: resolve github repository redirects
Date: Wed, 09 Apr 2025 20:21:48 +0000
Message-ID: <397470.patch.97dc40af9da7@nixpkgs.nixlore.dev>
In-Reply-To: <397470@nixpkgs.nixlore.dev>
References: <397470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397470/commits/97dc40af9da79a17b2e2236aa392ad243d387339
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json  | 8 ++++++++
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 4 ++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 5a8942deaac6..e67d760c3efe 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -3,6 +3,14 @@
         "date": "2022-07-27",
         "new": "true-zen-nvim"
     },
+    "codeium-nvim": {
+        "date": "2025-04-09",
+        "new": "windsurf-nvim"
+    },
+    "codeium-vim": {
+        "date": "2025-04-09",
+        "new": "windsurf-vim"
+    },
     "compe-conjure": {
         "date": "2024-11-19",
         "new": "cmp-conjure"
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 7d71e8b6e8b9..ebbbdaac6323 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -220,8 +220,6 @@ https://github.com/iamcco/coc-tailwindcss/,,
 https://github.com/neoclide/coc.nvim/,release,
 https://github.com/manicmaniac/coconut.vim/,HEAD,
 https://github.com/olimorris/codecompanion.nvim/,HEAD,
-https://github.com/Exafunction/codeium.nvim/,HEAD,
-https://github.com/Exafunction/codeium.vim/,HEAD,
 https://github.com/gorbit99/codewindow.nvim/,HEAD,
 https://github.com/metakirby5/codi.vim/,,
 https://github.com/tjdevries/colorbuddy.nvim/,,
@@ -1622,6 +1620,8 @@ https://github.com/gelguy/wilder.nvim/,,
 https://github.com/gcmt/wildfire.vim/,,
 https://github.com/fgheng/winbar.nvim/,main,
 https://github.com/anuvyklack/windows.nvim/,,
+https://github.com/Exafunction/windsurf.nvim/,HEAD,
+https://github.com/Exafunction/windsurf.vim/,HEAD,
 https://github.com/sindrets/winshift.nvim/,,
 https://github.com/wannesm/wmgraphviz.vim/,,
 https://github.com/vim-scripts/wombat256.vim/,,
