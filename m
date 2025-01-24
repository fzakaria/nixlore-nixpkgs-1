From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.magenta.nvim: init at 2025-01-24
Date: Fri, 24 Jan 2025 23:35:44 +0000
Message-ID: <376542.patch.0170c5b4a597@nixpkgs.nixlore.dev>
In-Reply-To: <376542@nixpkgs.nixlore.dev>
References: <376542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376542/commits/0170c5b4a5972498289197186652da764835acdc
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 6cf9976d9c6f..ce5ebe1dc129 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6626,6 +6626,18 @@ final: prev:
     meta.homepage = "https://github.com/Bilal2453/luvit-meta/";
   };
 
+  magenta-nvim = buildVimPlugin {
+    pname = "magenta.nvim";
+    version = "2025-01-24";
+    src = fetchFromGitHub {
+      owner = "dlants";
+      repo = "magenta.nvim";
+      rev = "cbf61f80a9738f615f01a7b6fcb5fc8d8f88ca2b";
+      sha256 = "09ds9ihgp4jac8av4y4zsyv2sjhyz82d7cdszfzkn5am4zpkvnca";
+    };
+    meta.homepage = "https://github.com/dlants/magenta.nvim/";
+  };
+
   magma-nvim = buildVimPlugin {
     pname = "magma-nvim";
     version = "2023-07-08";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4ebe4530e035..a4ae31026b57 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -548,6 +548,7 @@ https://github.com/alvarosevilla95/luatab.nvim/,,
 https://github.com/rktjmp/lush.nvim/,,
 https://github.com/mkasa/lushtags/,,
 https://github.com/Bilal2453/luvit-meta/,HEAD,
+https://github.com/dlants/magenta.nvim/,HEAD,
 https://github.com/dccsillag/magma-nvim/,HEAD,
 https://github.com/winston0410/mark-radar.nvim/,HEAD,
 https://github.com/iamcco/markdown-preview.nvim/,,
