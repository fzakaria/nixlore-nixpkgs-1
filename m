From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.augment-vim: init at 2025-02-12
Date: Wed, 26 Feb 2025 12:56:01 +0000
Message-ID: <385249.patch.8f6a71be6bc8@nixpkgs.nixlore.dev>
In-Reply-To: <385249@nixpkgs.nixlore.dev>
References: <385249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385249/commits/8f6a71be6bc87d788582163282d6a9900387f4d4
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index a9af9aee47bc..d4c0361227fe 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1032,6 +1032,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  augment-vim = buildVimPlugin {
+    pname = "augment.vim";
+    version = "2025-02-12";
+    src = fetchFromGitHub {
+      owner = "augmentcode";
+      repo = "augment.vim";
+      rev = "a50e362f6c16a0c43da20f613e337a6dfd3fb94a";
+      sha256 = "1m1nfiij7wxw63zjh09hc14dxd45rwb6pf48ls101fh461gffdpr";
+    };
+    meta.homepage = "https://github.com/augmentcode/augment.vim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   aurora = buildVimPlugin {
     pname = "aurora";
     version = "2024-07-21";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 525422ea637a..098b8ff28550 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -78,6 +78,7 @@ https://github.com/prabirshrestha/asyncomplete.vim/,,
 https://github.com/skywind3000/asyncrun.vim/,,
 https://github.com/skywind3000/asynctasks.vim/,,
 https://github.com/vmchale/ats-vim/,,
+https://github.com/augmentcode/augment.vim/,HEAD,
 https://github.com/ray-x/aurora/,,
 https://github.com/hotwatermorning/auto-git-diff/,,
 https://github.com/asiryk/auto-hlsearch.nvim/,HEAD,
