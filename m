From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.yazi-nvim: 2024-06-01 -> 2024-06-29
Date: Sat, 29 Jun 2024 17:55:38 +0000
Message-ID: <323432.patch.380d428a155f@nixpkgs.nixlore.dev>
In-Reply-To: <323432@nixpkgs.nixlore.dev>
References: <323432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323432/commits/380d428a155f47376eeaf76afff98f5612dc2a10
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed which owner to grab yazi.nvim from. Looks to be more active and
used version of plugin.
---
 pkgs/applications/editors/vim/plugins/generated.nix    | 8 ++++----
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index fb7e17618af8..ac6ddb59c15f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -17145,12 +17145,12 @@ final: prev:
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "2024-06-01";
+    version = "2024-06-29";
     src = fetchFromGitHub {
-      owner = "DreamMaoMao";
+      owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "0e7dce1a936b92099180ff80cbf35eb7e8a5f660";
-      sha256 = "xKwQXwvqGBNveu94i6NW4I7L/mAnbqLmYS3Uc/6qTyw=";
+      rev = "05849f390175f2ba8fd277b224d4fd9e35455895";
+      sha256 = "zj+lmxsOEW+YaCk5hb7u454gACUmqYPA/IeW6av4D7k=";
     };
     meta.homepage = "https://github.com/DreamMaoMao/yazi.nvim";
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1d87efff0bfd..ac552095a9fb 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1444,7 +1444,7 @@ https://github.com/drmingdrmer/xptemplate/,,
 https://github.com/guns/xterm-color-table.vim/,,
 https://github.com/gbprod/yanky.nvim/,HEAD,
 https://github.com/HerringtonDarkholme/yats.vim/,,
-https://github.com/DreamMaoMao/yazi.nvim/,HEAD,
+https://github.com/mikavilpas/yazi.nvim/,HEAD,
 https://github.com/lucasew/yescapsquit.vim/,HEAD,
 https://github.com/elkowar/yuck.vim/,HEAD,
 https://github.com/KabbAmine/zeavim.vim/,,
