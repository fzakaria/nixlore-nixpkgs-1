From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jdb-vim: init at 2022-03-05
Date: Wed, 22 May 2024 17:52:25 +0000
Message-ID: <313743.patch.0fc383633043@nixpkgs.nixlore.dev>
In-Reply-To: <313743@nixpkgs.nixlore.dev>
References: <313743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313743/commits/0fc38363304303601e3a3542bcfd804d1246cbe6
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d6089e70b84d..68c6e91ca040 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5049,6 +5049,18 @@ final: prev:
     meta.homepage = "https://github.com/vim-scripts/jdaddy.vim/";
   };
 
+  jdb-vim = buildVimPlugin {
+    pname = "jdb.vim";
+    version = "2022-03-05";
+    src = fetchFromGitHub {
+      owner = "brookhong";
+      repo = "jdb.vim";
+      rev = "d3993dae5bbc4fd4ecb4ce5e0c0af57be7edbdf1";
+      sha256 = "035n2qqmbk37c0xinwl8f80d2aqgyly0yxhggyr0f02sr61f8x7q";
+    };
+    meta.homepage = "https://github.com/brookhong/jdb.vim/";
+  };
+
   jedi-vim = buildVimPlugin {
     pname = "jedi-vim";
     version = "2023-12-30";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 7637b8d34ef2..11d361dafceb 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -424,6 +424,7 @@ https://github.com/twerth/ir_black/,,
 https://github.com/Vigemus/iron.nvim/,HEAD,
 https://github.com/haya14busa/is.vim/,,
 https://github.com/vim-scripts/jdaddy.vim/,,
+https://github.com/brookhong/jdb.vim/,HEAD,
 https://github.com/davidhalter/jedi-vim/,,
 https://github.com/metalelf0/jellybeans-nvim/,,
 https://github.com/nanotech/jellybeans.vim/,,
