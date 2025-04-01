From: "rkochar" <rkochar9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.vim-fold-cycle: init at 2020-05-11
Date: Tue, 01 Apr 2025 19:42:40 +0000
Message-ID: <395263.patch.82b16da55d72@nixpkgs.nixlore.dev>
In-Reply-To: <395263@nixpkgs.nixlore.dev>
References: <395263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395263/commits/82b16da55d72874d252ea5b831e0ddc2ad789377
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7fb7e26ee825..22a0d230ef9d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16822,6 +16822,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-fold-cycle = buildVimPlugin {
+    pname = "vim-fold-cycle";
+    version = "2020-05-11";
+    src = fetchFromGitHub {
+      owner = "arecarn";
+      repo = "vim-fold-cycle";
+      rev = "23a87f3eb12b1b9d8927207353b0f7a5454d1c0b";
+      sha256 = "11kx2grggkyfkspfhvg2wgvlzyhrirmrf1kw8r8h64sindypxfsg";
+    };
+    meta.homepage = "https://github.com/arecarn/vim-fold-cycle/";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-foldsearch = buildVimPlugin {
     pname = "vim-foldsearch";
     version = "2024-05-15";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0188a38a8c6c..0b111594a9ae 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1290,6 +1290,7 @@ https://github.com/dcharbon/vim-flatbuffers/,,
 https://github.com/voldikss/vim-floaterm/,,
 https://github.com/rbong/vim-flog/,,
 https://github.com/thosakwe/vim-flutter/,,
+https://github.com/arecarn/vim-fold-cycle/,HEAD,
 https://github.com/embear/vim-foldsearch/,HEAD,
 https://github.com/thinca/vim-ft-diff_fold/,,
 https://github.com/tommcdo/vim-fubitive/,,
