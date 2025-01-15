From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lsp: 1.19.0 -> 1.21.0
Date: Wed, 15 Jan 2025 04:11:58 +0000
Message-ID: <373932.patch.12ccfd955c62@nixpkgs.nixlore.dev>
In-Reply-To: <373932@nixpkgs.nixlore.dev>
References: <373932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373932/commits/12ccfd955c62610c645cf830b4cce0d3dbce13d3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix | 10 +++++-----
 pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix     |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
index 8b473e650e1f..aa90b9ac91f3 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
@@ -9,8 +9,8 @@
   lib,
   ocaml,
   version ?
-    if lib.versionAtLeast ocaml.version "5.02" then
-      "1.19.0"
+    if lib.versionAtLeast ocaml.version "5.2" then
+      "1.21.0"
     else if lib.versionAtLeast ocaml.version "4.14" then
       "1.18.0"
     else if lib.versionAtLeast ocaml.version "4.13" then
@@ -24,10 +24,10 @@
 let
   params =
     {
-      "1.19.0" = {
+      "1.21.0" = {
         name = "lsp";
-        minimalOCamlVersion = "5.02";
-        sha256 = "sha256-54PZ8af4nOG/TJFIqjSiKDaL0Um7zKQ96AtFkiHe5ew=";
+        minimalOCamlVersion = "5.2";
+        sha256 = "sha256-Z4cDN/8j0NK6Q3dL+1io/eBJd+o32k0txQDtC1fO9xc=";
       };
       "1.18.0" = {
         name = "lsp";
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
index 4c3aaa15c29a..e05c0494515f 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
@@ -23,8 +23,8 @@
   ocamlformat-rpc-lib,
   ocaml,
   version ?
-    if lib.versionAtLeast ocaml.version "5.02" then
-      "1.19.0"
+    if lib.versionAtLeast ocaml.version "5.2" then
+      "1.21.0"
     else if lib.versionAtLeast ocaml.version "4.14" then
       "1.18.0"
     else if lib.versionAtLeast ocaml.version "4.13" then
