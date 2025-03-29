From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-purescript: init
Date: Sat, 29 Mar 2025 17:18:43 +0000
Message-ID: <394377.patch.ed26f35f7789@nixpkgs.nixlore.dev>
In-Reply-To: <394377@nixpkgs.nixlore.dev>
References: <394377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394377/commits/ed26f35f778942f9941e500796fc4c1bf4105ff7
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix   |  1 +
 .../tree-sitter/grammars/tree-sitter-purescript.json | 12 ++++++++++++
 .../development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-purescript.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 070dc6279edb..879f118f2cd7 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -77,6 +77,7 @@
   tree-sitter-prisma = lib.importJSON ./tree-sitter-prisma.json;
   tree-sitter-proto = lib.importJSON ./tree-sitter-proto.json;
   tree-sitter-pug = lib.importJSON ./tree-sitter-pug.json;
+  tree-sitter-purescript = lib.importJSON ./tree-sitter-purescript.json;
   tree-sitter-python = lib.importJSON ./tree-sitter-python.json;
   tree-sitter-ql = lib.importJSON ./tree-sitter-ql.json;
   tree-sitter-ql-dbscheme = lib.importJSON ./tree-sitter-ql-dbscheme.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-purescript.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-purescript.json
new file mode 100644
index 000000000000..86aee36065e9
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-purescript.json
@@ -0,0 +1,12 @@
+{
+  "url": "https://github.com/postsolar/tree-sitter-purescript",
+  "rev": "daf9b3e2be18b0b2996a1281f7783e0d041d8b80",
+  "date": "2024-02-26T10:32:18+02:00",
+  "path": "/nix/store/2vxvsy2jik7kxnjrqz44c93bsfmch313-tree-sitter-purescript",
+  "sha256": "0vpfz8kpb3i7g413j0hsbka1n7v1amr68n9wswjrazgld4brd3br",
+  "hash": "sha256-eY2WF2n0fZUl1zxZZHJVYR8b1FwaAjkCeSeOdSf67m4=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 1ebdd083b0b5..e741315eb551 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -388,6 +388,10 @@ let
       orga = "victorhqc";
       repo = "tree-sitter-prisma";
     };
+    "tree-sitter-purescript" = {
+      orga = "postsolar";
+      repo = "tree-sitter-purescript";
+    };
     "tree-sitter-org-nvim" = {
       orga = "milisims";
       repo = "tree-sitter-org";
