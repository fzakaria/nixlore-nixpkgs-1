From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabby: 0.23.0 -> 0.23.1
Date: Mon, 03 Feb 2025 08:21:33 +0000
Message-ID: <379052.patch.acad86c0c9ee@nixpkgs.nixlore.dev>
In-Reply-To: <379052@nixpkgs.nixlore.dev>
References: <379052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379052/commits/acad86c0c9ee3e8ef6fa3efb0361757f7af481df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby/Cargo.lock  | 36 +++++++++++++++----------------
 pkgs/by-name/ta/tabby/package.nix |  4 ++--
 2 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ta/tabby/Cargo.lock b/pkgs/by-name/ta/tabby/Cargo.lock
index a51cef4f078c..450526e04694 100644
--- a/pkgs/by-name/ta/tabby/Cargo.lock
+++ b/pkgs/by-name/ta/tabby/Cargo.lock
@@ -41,7 +41,7 @@ dependencies = [
 
 [[package]]
 name = "aim-downloader"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "async-stream",
  "clap",
@@ -1728,7 +1728,7 @@ dependencies = [
 
 [[package]]
 name = "hash-ids"
-version = "0.23.0"
+version = "0.23.1"
 
 [[package]]
 name = "hashbrown"
@@ -1912,7 +1912,7 @@ dependencies = [
 
 [[package]]
 name = "http-api-bindings"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-openai",
@@ -2605,7 +2605,7 @@ checksum = "78b3ae25bc7c8c38cec158d1f2757ee79e9b3740fbc7ccf0e59e4b08d793fa89"
 
 [[package]]
 name = "llama-cpp-server"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-openai",
@@ -3134,7 +3134,7 @@ dependencies = [
 
 [[package]]
 name = "ollama-api-bindings"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-stream",
@@ -4937,7 +4937,7 @@ dependencies = [
 
 [[package]]
 name = "sqlx-migrate-validate"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-trait",
@@ -5262,7 +5262,7 @@ dependencies = [
 
 [[package]]
 name = "tabby"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "assert-json-diff",
@@ -5318,7 +5318,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-common"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-trait",
@@ -5346,7 +5346,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-crawler"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-stream",
@@ -5365,7 +5365,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-db"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "assert_matches",
@@ -5384,7 +5384,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-db-macros"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "quote",
  "syn 2.0.66",
@@ -5392,7 +5392,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-download"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "aim-downloader",
  "anyhow",
@@ -5404,7 +5404,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-git"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "assert_matches",
@@ -5425,7 +5425,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-index"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-stream",
@@ -5467,7 +5467,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-index-cli"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "clap",
@@ -5479,7 +5479,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-inference"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-openai",
@@ -5497,7 +5497,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-schema"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "async-openai",
@@ -5524,7 +5524,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-webserver"
-version = "0.23.0"
+version = "0.23.1"
 dependencies = [
  "anyhow",
  "argon2",
diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index dbb0434acc3c..85893b378fe7 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -31,7 +31,7 @@ let
   # https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/ollama/default.nix
 
   pname = "tabby";
-  version = "0.23.0";
+  version = "0.23.1";
 
   availableAccelerations = flatten [
     (optional cudaSupport "cuda")
@@ -120,7 +120,7 @@ rustPlatform.buildRustPackage {
     owner = "TabbyML";
     repo = "tabby";
     tag = "v${version}";
-    hash = "sha256-wIrYQqnt6Uuoxqs7QpCU+WQufk5dQuwKR3+fjF+97nM=";
+    hash = "sha256-8eQFsLiAHF/9gD1SdtsbDwHm0WjQ3Db6QIyxMF2dIM0=";
     fetchSubmodules = true;
   };
 
