From: "Dan Nixon" <dan@dan-nixon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-habamax: init at 2024-01-22
Date: Fri, 15 Mar 2024 15:04:19 +0000
Message-ID: <296171.patch.589ea9114aac@nixpkgs.nixlore.dev>
In-Reply-To: <296171@nixpkgs.nixlore.dev>
References: <296171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296171/commits/589ea9114aac366fbea7d5fed4b967ac44c18ca3
X-GitHub-Login: DanNixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 109bf9fe1589..616169d85be0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13067,6 +13067,18 @@ final: prev:
     meta.homepage = "https://github.com/ludovicchabant/vim-gutentags/";
   };
 
+  vim-habamax = buildVimPlugin {
+    pname = "vim-habamax";
+    version = "2024-01-22";
+    src = fetchFromGitHub {
+      owner = "habamax";
+      repo = "vim-habamax";
+      rev = "8b4e045b711c7e90235a601ba2a923cdfacb2f46";
+      sha256 = "02973qssq450d4411zjscsjvwz4fc2lpqvimah06k87skp8inp47";
+    };
+    meta.homepage = "https://github.com/habamax/vim-habamax/";
+  };
+
   vim-hardtime = buildVimPlugin {
     pname = "vim-hardtime";
     version = "2022-05-06";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index abef949aead0..2161dbefa8e3 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1105,6 +1105,7 @@ https://github.com/mhinz/vim-grepper/,,
 https://github.com/lifepillar/vim-gruvbox8/,,
 https://github.com/brennanfee/vim-gui-position/,,
 https://github.com/ludovicchabant/vim-gutentags/,,
+https://github.com/habamax/vim-habamax/,HEAD,
 https://github.com/takac/vim-hardtime/,,
 https://github.com/chkno/vim-haskell-module-name/,,
 https://github.com/enomsg/vim-haskellConcealPlus/,,
