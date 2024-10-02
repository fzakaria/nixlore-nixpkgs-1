From: "Haseeb Majid" <haseeb.majid@imaginecurve.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gx-nvim: init at 2024-09-11
Date: Wed, 02 Oct 2024 12:00:05 +0000
Message-ID: <345915.patch.653aa1d748ba@nixpkgs.nixlore.dev>
In-Reply-To: <345915@nixpkgs.nixlore.dev>
References: <345915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345915/commits/653aa1d748baf9c76e9f75b42f95b2342b06f7e0
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 91e789d3375a..f0589c01f13e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4679,6 +4679,19 @@ final: prev:
     meta.homepage = "https://github.com/sjl/gundo.vim/";
   };
 
+  gx-nvim = buildVimPlugin {
+    pname = "gx.nvim";
+    version = "2024-09-11";
+    src = fetchFromGitHub {
+      owner = "chrishrb";
+      repo = "gx.nvim";
+      rev = "cc70d112b14d18dd7b123a5d5288266a60e8189e";
+      sha256 = "0r6ga1nixwjdgqh413pa6nvvn79bq80dg8xgijyg6l6i8k6r5f8v";
+      fetchSubmodules = true;
+    };
+    meta.homepage = "https://github.com/chrishrb/gx.nvim/";
+  };
+
   gv-vim = buildVimPlugin {
     pname = "gv.vim";
     version = "2023-12-10";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ab06c3d3226b..47da3eae1144 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -391,6 +391,7 @@ https://github.com/nvimdev/guard.nvim/,HEAD,
 https://github.com/nmac427/guess-indent.nvim/,HEAD,
 https://github.com/sjl/gundo.vim/,,
 https://github.com/junegunn/gv.vim/,,
+https://github.com/chrishrb/gx.nvim/,,
 https://github.com/TheSnakeWitcher/hardhat.nvim/,HEAD,
 https://github.com/m4xshen/hardtime.nvim/,HEAD,
 https://git.sr.ht/~sircmpwn/hare.vim,HEAD,
