From: "Payas Relekar" <payas@relekar.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epkgs.tree-sitter-langs: add more grammars
Date: Fri, 15 Mar 2024 15:31:02 +0000
Message-ID: <296175.patch.ee8f8282b9c3@nixpkgs.nixlore.dev>
In-Reply-To: <296175@nixpkgs.nixlore.dev>
References: <296175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296175/commits/ee8f8282b9c3316458337ff449e3204f7f380227
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-langs/default-grammars.json   | 32 +++++++++++++++++++
 .../tree-sitter-langs/update-defaults.py      |  2 +-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json
index 1cfa52fed5b5..430be7694344 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json
@@ -1,21 +1,44 @@
 [
   "tree-sitter-bash",
+  "tree-sitter-beancount",
+  "tree-sitter-bibtex",
   "tree-sitter-c",
   "tree-sitter-c-sharp",
+  "tree-sitter-clojure",
+  "tree-sitter-cmake",
+  "tree-sitter-commonlisp",
   "tree-sitter-cpp",
   "tree-sitter-css",
+  "tree-sitter-dart",
+  "tree-sitter-dockerfile",
+  "tree-sitter-elisp",
   "tree-sitter-elixir",
   "tree-sitter-elm",
+  "tree-sitter-erlang",
+  "tree-sitter-fennel",
+  "tree-sitter-fish",
+  "tree-sitter-fortran",
+  "tree-sitter-gdscript",
+  "tree-sitter-gleam",
+  "tree-sitter-glsl",
   "tree-sitter-go",
   "tree-sitter-haskell",
   "tree-sitter-hcl",
+  "tree-sitter-heex",
   "tree-sitter-html",
   "tree-sitter-janet-simple",
   "tree-sitter-java",
   "tree-sitter-javascript",
   "tree-sitter-jsdoc",
   "tree-sitter-json",
+  "tree-sitter-jsonnet",
   "tree-sitter-julia",
+  "tree-sitter-kotlin",
+  "tree-sitter-latex",
+  "tree-sitter-llvm",
+  "tree-sitter-lua",
+  "tree-sitter-make",
+  "tree-sitter-markdown",
   "tree-sitter-nix",
   "tree-sitter-ocaml",
   "tree-sitter-perl",
@@ -23,10 +46,19 @@
   "tree-sitter-php",
   "tree-sitter-prisma",
   "tree-sitter-python",
+  "tree-sitter-r",
+  "tree-sitter-rst",
   "tree-sitter-ruby",
   "tree-sitter-rust",
   "tree-sitter-scala",
+  "tree-sitter-scheme",
+  "tree-sitter-smithy",
+  "tree-sitter-solidity",
+  "tree-sitter-sql",
+  "tree-sitter-svelte",
+  "tree-sitter-toml",
   "tree-sitter-typescript",
+  "tree-sitter-typst",
   "tree-sitter-verilog",
   "tree-sitter-yaml",
   "tree-sitter-zig"
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
index 128ce66dda8b..56a5b49e6a07 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
@@ -55,7 +55,7 @@ def build_attr(nixpkgs, attr: str) -> str:
 
 if __name__ == "__main__":
     cwd = dirname(abspath(__file__))
-    nixpkgs = abspath(join(cwd, "../../../../../.."))
+    nixpkgs = abspath(join(cwd, "../../../../../../.."))
 
     src_dir = build_attr(nixpkgs, "emacs.pkgs.tree-sitter-langs.src")
 
