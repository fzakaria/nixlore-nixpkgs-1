From: "abhisheksingh0x558" <abhisheksingh0x558@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins: resolve github repository redirects
Date: Thu, 07 Nov 2024 22:39:36 +0000
Message-ID: <354343.patch.1ddbd4ebd8a8@nixpkgs.nixlore.dev>
In-Reply-To: <354343@nixpkgs.nixlore.dev>
References: <354343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354343/commits/1ddbd4ebd8a8a616eb55ebd21cbcfa9ee4692de9
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 24 +++++++++----------
 .../editors/vim/plugins/vim-plugin-names      |  2 +-
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ae92d7f69ce4..0ab5fc7b4595 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11134,18 +11134,6 @@ final: prev:
     meta.homepage = "https://github.com/ibhagwan/smartyank.nvim/";
   };
 
-  snap = buildVimPlugin {
-    pname = "snap";
-    version = "2024-06-05";
-    src = fetchFromGitHub {
-      owner = "camspiers";
-      repo = "snap";
-      rev = "486a2ab714eee79c392abfb45bdb94398409ed34";
-      sha256 = "1ghca3fjdd0v3s4jldilki7kzhz891qxkf1l0dzx4h4p420kc42d";
-    };
-    meta.homepage = "https://github.com/camspiers/snap/";
-  };
-
   snacks-nvim = buildVimPlugin {
     pname = "snacks.nvim";
     version = "2024-11-07";
@@ -11158,6 +11146,18 @@ final: prev:
     meta.homepage = "https://github.com/folke/snacks.nvim/";
   };
 
+  snap = buildVimPlugin {
+    pname = "snap";
+    version = "2024-06-05";
+    src = fetchFromGitHub {
+      owner = "camspiers";
+      repo = "snap";
+      rev = "486a2ab714eee79c392abfb45bdb94398409ed34";
+      sha256 = "1ghca3fjdd0v3s4jldilki7kzhz891qxkf1l0dzx4h4p420kc42d";
+    };
+    meta.homepage = "https://github.com/camspiers/snap/";
+  };
+
   snippets-nvim = buildVimPlugin {
     pname = "snippets.nvim";
     version = "2020-09-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 25e18fa88d7a..c356ff42c6a2 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -934,8 +934,8 @@ https://github.com/mrjones2014/smart-splits.nvim/,,
 https://github.com/m4xshen/smartcolumn.nvim/,,
 https://github.com/gorkunov/smartpairs.vim/,,
 https://github.com/ibhagwan/smartyank.nvim/,,
-https://github.com/camspiers/snap/,,
 https://github.com/folke/snacks.nvim/,HEAD,
+https://github.com/camspiers/snap/,,
 https://github.com/norcalli/snippets.nvim/,,
 https://github.com/shaunsingh/solarized.nvim/,HEAD,
 https://github.com/sainnhe/sonokai/,,
