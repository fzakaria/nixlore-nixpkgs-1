From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-emacs-bindings: init at 2016-10-07
Date: Tue, 14 Nov 2023 10:09:30 +0000
Message-ID: <267414.patch.f39ae5680852@nixpkgs.nixlore.dev>
In-Reply-To: <267414@nixpkgs.nixlore.dev>
References: <267414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267414/commits/f39ae56808527e651e1df4f0c8f25ef8fec3897a
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 089aefcea4e8..02896139a7a9 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -17696,6 +17696,18 @@ final: prev:
     meta.homepage = "https://github.com/inkarkat/vim-AdvancedSorters/";
   };
 
+  vim-emacs-bindings = buildVimPlugin {
+    pname = "vim-emacs-bindings";
+    version = "2016-10-07";
+    src = fetchFromGitHub {
+      owner = "kentarosasaki";
+      repo = "vim-emacs-bindings";
+      rev = "a8037ef1b0cc0eca9aca15d4e2cab6d462aa57ee";
+      sha256 = "18bhcvs5vnrr394waz9mg2fdnrycsc2ng589s2jw892pap9zxq36";
+    };
+    meta.homepage = "https://github.com/kentarosasaki/vim-emacs-bindings/";
+  };
+
   vim-docbk-snippets = buildVimPlugin {
     pname = "vim-docbk-snippets";
     version = "2023-09-29";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 6862fb28c563..3bb0d26e7766 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1105,6 +1105,7 @@ https://github.com/xolox/vim-easytags/,,
 https://github.com/justincampbell/vim-eighties/,,
 https://github.com/elixir-editors/vim-elixir/,,
 https://github.com/andys8/vim-elm-syntax/,,
+https://github.com/kentarosasaki/vim-emacs-bindings/,HEAD,
 https://github.com/junegunn/vim-emoji/,,
 https://github.com/tpope/vim-endwise/,,
 https://github.com/Olical/vim-enmasse/,HEAD,
