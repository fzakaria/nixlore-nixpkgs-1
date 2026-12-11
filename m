From: "schnow265" <schnow265@schnow265.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.namu-nvim: init at 0.8.0
Date: Fri, 11 Dec 2026 18:32:48 +0000
Message-ID: <600951.patch.c2aca230c7ae@nixpkgs.nixlore.dev>
In-Reply-To: <600951@nixpkgs.nixlore.dev>
References: <600951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600951/commits/c2aca230c7ae596ad5e48f86ecc7f04a6a55050b
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bassamsdata/namu.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index facffcb18316..85d951ef3277 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10994,6 +10994,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  namu-nvim = buildVimPlugin {
+    pname = "namu.nvim";
+    version = "0.8.0";
+    src = fetchFromGitHub {
+      owner = "bassamsdata";
+      repo = "namu.nvim";
+      tag = "v0.8.0";
+      hash = "sha256-EnFB35HF/rG1i3faAJmTXxsuORWDQYFJlOXBxUgoznc=";
+    };
+    meta.homepage = "https://github.com/bassamsdata/namu.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   ncm2 = buildVimPlugin {
     pname = "ncm2";
     version = "0-unstable-2025-06-07";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index c7b3271fe9c6..69a93569c6fb 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -783,6 +783,7 @@ https://github.com/smoka7/multicursors.nvim/,,
 https://github.com/brenton-leighton/multiple-cursors.nvim/,main,
 https://github.com/AckslD/muren.nvim/,,
 https://github.com/jbyuki/nabla.nvim/,,
+https://github.com/bassamsdata/namu.nvim/,,
 https://github.com/ncm2/ncm2/,,
 https://github.com/ncm2/ncm2-bufword/,,
 https://github.com/ncm2/ncm2-cssomni/,,
