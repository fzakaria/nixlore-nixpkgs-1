From: "fmway" <fm18lv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ron: init
Date: Sat, 08 Feb 2025 01:26:18 +0000
Message-ID: <380256.patch.0e768b8841b6@nixpkgs.nixlore.dev>
In-Reply-To: <380256@nixpkgs.nixlore.dev>
References: <380256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380256/commits/0e768b8841b69a923fa168c58fa85ea9fcd9db14
X-GitHub-Login: fmway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix   |  1 +
 .../tree-sitter/grammars/tree-sitter-ron.json        | 12 ++++++++++++
 .../development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-ron.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 070dc6279edb..c183724c16da 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -85,6 +85,7 @@
   tree-sitter-regex = lib.importJSON ./tree-sitter-regex.json;
   tree-sitter-rego = lib.importJSON ./tree-sitter-rego.json;
   tree-sitter-river = lib.importJSON ./tree-sitter-river.json;
+  tree-sitter-ron = lib.importJSON ./tree-sitter-ron.json;
   tree-sitter-rst = lib.importJSON ./tree-sitter-rst.json;
   tree-sitter-ruby = lib.importJSON ./tree-sitter-ruby.json;
   tree-sitter-rust = lib.importJSON ./tree-sitter-rust.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-ron.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-ron.json
new file mode 100644
index 000000000000..563ed54b2738
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-ron.json
@@ -0,0 +1,12 @@
+{
+  "url": "https://github.com/zee-editor/tree-sitter-ron",
+  "rev": "7762d709a0f7c1f9e269d0125a2e8a7a69006146",
+  "date": "2022-05-08T21:52:45+01:00",
+  "path": "/nix/store/cnvcp3gkbcl20k9m8ph6nsryxwc6sr7i-tree-sitter-ron",
+  "sha256": "1y4hfvmiyllcdbn1n8h422fx3gdw5lwzxgfzb5rjnpwfaw9lk18f",
+  "hash": "sha256-DoVJE1eOXytzWd+9/jktvL3RnRAEIhvsaoxSH+t2kPg=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 3e78029a0074..cadb224715f1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -173,6 +173,10 @@ let
       orga = "FallenAngel97";
       repo = "tree-sitter-rego";
     };
+    "tree-sitter-ron" = {
+      orga = "zee-editor";
+      repo = "tree-sitter-ron";
+    };
     "tree-sitter-rst" = {
       orga = "stsewd";
       repo = "tree-sitter-rst";
