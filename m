From: "rkochar" <rkochar9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.vim-foldsearch: init at 2024-05-15
Date: Tue, 01 Apr 2025 19:42:39 +0000
Message-ID: <395263.patch.5ff5fbd0e8c2@nixpkgs.nixlore.dev>
In-Reply-To: <395263@nixpkgs.nixlore.dev>
References: <395263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395263/commits/5ff5fbd0e8c2428b63d4230453cc723dacdd6c66
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5f4eedc0decc..7fb7e26ee825 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16822,6 +16822,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-foldsearch = buildVimPlugin {
+    pname = "vim-foldsearch";
+    version = "2024-05-15";
+    src = fetchFromGitHub {
+      owner = "embear";
+      repo = "vim-foldsearch";
+      rev = "c67bc8b40f8d38bf5eb6e51cc631be6b682ac1b6";
+      sha256 = "1cc2d4wpw16a9fcdaqjhxlz4v5qyh7945f596yxl6g81y031zmal";
+    };
+    meta.homepage = "https://github.com/embear/vim-foldsearch/";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-ft-diff_fold = buildVimPlugin {
     pname = "vim-ft-diff_fold";
     version = "2013-02-10";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 5d635f645a8a..0188a38a8c6c 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1290,6 +1290,7 @@ https://github.com/dcharbon/vim-flatbuffers/,,
 https://github.com/voldikss/vim-floaterm/,,
 https://github.com/rbong/vim-flog/,,
 https://github.com/thosakwe/vim-flutter/,,
+https://github.com/embear/vim-foldsearch/,HEAD,
 https://github.com/thinca/vim-ft-diff_fold/,,
 https://github.com/tommcdo/vim-fubitive/,,
 https://github.com/tpope/vim-fugitive/,,
