From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] tree-sitter-langs: update grammars
Date: Thu, 20 Mar 2025 09:09:22 +0000
Message-ID: <391520.patch.b5fe6bf69d99@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520/commits/b5fe6bf69d993540e1c1a7ec471fae010d647cbe
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-langs/default-grammars.json   | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json
index 1cfa52fed5b5..ef486bd5ea6f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json
@@ -1,33 +1,54 @@
 [
   "tree-sitter-bash",
+  "tree-sitter-beancount",
+  "tree-sitter-bibtex",
   "tree-sitter-c",
   "tree-sitter-c-sharp",
-  "tree-sitter-cpp",
+  "tree-sitter-clojure",
+  "tree-sitter-cmake",
+  "tree-sitter-comment",
   "tree-sitter-css",
+  "tree-sitter-dart",
+  "tree-sitter-dockerfile",
   "tree-sitter-elixir",
-  "tree-sitter-elm",
+  "tree-sitter-erlang",
+  "tree-sitter-fennel",
+  "tree-sitter-fortran",
+  "tree-sitter-gdscript",
+  "tree-sitter-glsl",
   "tree-sitter-go",
   "tree-sitter-haskell",
-  "tree-sitter-hcl",
+  "tree-sitter-heex",
   "tree-sitter-html",
   "tree-sitter-janet-simple",
   "tree-sitter-java",
   "tree-sitter-javascript",
   "tree-sitter-jsdoc",
   "tree-sitter-json",
+  "tree-sitter-jsonnet",
   "tree-sitter-julia",
-  "tree-sitter-nix",
+  "tree-sitter-kotlin",
+  "tree-sitter-llvm",
+  "tree-sitter-lua",
+  "tree-sitter-markdown",
   "tree-sitter-ocaml",
-  "tree-sitter-perl",
+  "tree-sitter-ocaml-interface",
   "tree-sitter-pgn",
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
+  "tree-sitter-svelte",
+  "tree-sitter-toml",
+  "tree-sitter-twig",
   "tree-sitter-typescript",
   "tree-sitter-verilog",
-  "tree-sitter-yaml",
   "tree-sitter-zig"
 ]
