From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.terminal-nvim: init at 2024-10-14
Date: Sun, 02 Feb 2025 17:17:33 +0000
Message-ID: <378883.patch.2e7dcac1c37e@nixpkgs.nixlore.dev>
In-Reply-To: <378883@nixpkgs.nixlore.dev>
References: <378883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378883/commits/2e7dcac1c37e8ce57293efc941e272a34bb2fecd
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 164c0e8fb7bc..2f724348c701 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12876,6 +12876,18 @@ final: prev:
     meta.homepage = "https://github.com/chomosuke/term-edit.nvim/";
   };
 
+  terminal-nvim = buildVimPlugin {
+    pname = "terminal.nvim";
+    version = "2024-10-14";
+    src = fetchFromGitHub {
+      owner = "rebelot";
+      repo = "terminal.nvim";
+      rev = "95cdb0c22cd2d2f8c2b33a55ec07f0bcbd6cad9e";
+      sha256 = "0bp6m6b7bsw9d4iyn1b8bw3avnvjlk7pi8h941m68fw54n3mf06f";
+    };
+    meta.homepage = "https://github.com/rebelot/terminal.nvim/";
+  };
+
   terminus = buildVimPlugin {
     pname = "terminus";
     version = "2024-07-30";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1884a1007ff5..812b04c932fb 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1066,6 +1066,7 @@ https://github.com/joerdav/templ.vim/,HEAD,
 https://github.com/axelvc/template-string.nvim/,HEAD,
 https://github.com/jacoborus/tender.vim/,,
 https://github.com/chomosuke/term-edit.nvim/,HEAD,
+https://github.com/rebelot/terminal.nvim/,HEAD,
 https://github.com/wincent/terminus/,,
 https://github.com/oberblastmeister/termwrapper.nvim/,,
 https://github.com/ternjs/tern_for_vim/,,
