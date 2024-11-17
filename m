From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabby: 0.19.0 -> 0.20.0
Date: Sun, 17 Nov 2024 14:40:28 +0000
Message-ID: <356719.patch.2926cde0ff73@nixpkgs.nixlore.dev>
In-Reply-To: <356719@nixpkgs.nixlore.dev>
References: <356719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356719/commits/2926cde0ff737cf01acfede15b7198e4bc62bf00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby/Cargo.lock  | 38 +++++++++++++++++--------------
 pkgs/by-name/ta/tabby/package.nix |  4 ++--
 2 files changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ta/tabby/Cargo.lock b/pkgs/by-name/ta/tabby/Cargo.lock
index 3bc79f2f32b2..0866c3a0bd3e 100644
--- a/pkgs/by-name/ta/tabby/Cargo.lock
+++ b/pkgs/by-name/ta/tabby/Cargo.lock
@@ -41,7 +41,7 @@ dependencies = [
 
 [[package]]
 name = "aim-downloader"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "async-stream",
  "clap",
@@ -1691,7 +1691,7 @@ dependencies = [
 
 [[package]]
 name = "hash-ids"
-version = "0.19.0"
+version = "0.20.0"
 
 [[package]]
 name = "hashbrown"
@@ -1875,7 +1875,7 @@ dependencies = [
 
 [[package]]
 name = "http-api-bindings"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "async-openai",
@@ -2538,7 +2538,7 @@ checksum = "78b3ae25bc7c8c38cec158d1f2757ee79e9b3740fbc7ccf0e59e4b08d793fa89"
 
 [[package]]
 name = "llama-cpp-server"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "async-openai",
@@ -3066,7 +3066,7 @@ dependencies = [
 
 [[package]]
 name = "ollama-api-bindings"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "async-stream",
@@ -4980,7 +4980,7 @@ dependencies = [
 
 [[package]]
 name = "tabby"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "assert-json-diff",
@@ -5001,6 +5001,7 @@ dependencies = [
  "llama-cpp-server",
  "nvml-wrapper",
  "openssl",
+ "regex",
  "reqwest",
  "reqwest-eventsource",
  "serde",
@@ -5030,7 +5031,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-common"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "async-trait",
@@ -5058,7 +5059,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-crawler"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "async-stream",
@@ -5077,7 +5078,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-db"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "assert_matches",
@@ -5095,7 +5096,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-db-macros"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "quote",
  "syn 2.0.66",
@@ -5103,7 +5104,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-download"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "aim-downloader",
  "anyhow",
@@ -5115,7 +5116,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-git"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "assert_matches",
@@ -5136,7 +5137,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-index"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "async-stream",
@@ -5178,7 +5179,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-index-cli"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "clap",
@@ -5190,7 +5191,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-inference"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "async-openai",
@@ -5202,14 +5203,16 @@ dependencies = [
  "reqwest",
  "secrecy",
  "tabby-common",
+ "tracing",
  "trie-rs",
 ]
 
 [[package]]
 name = "tabby-schema"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
+ "async-openai",
  "async-trait",
  "axum",
  "base64 0.22.1",
@@ -5223,6 +5226,7 @@ dependencies = [
  "strum 0.24.1",
  "tabby-common",
  "tabby-db",
+ "tabby-inference",
  "thiserror",
  "tokio",
  "tracing",
@@ -5232,7 +5236,7 @@ dependencies = [
 
 [[package]]
 name = "tabby-webserver"
-version = "0.19.0"
+version = "0.20.0"
 dependencies = [
  "anyhow",
  "argon2",
diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 725cbb669f66..c8635f87d0b3 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -31,7 +31,7 @@ let
   # https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/ollama/default.nix
 
   pname = "tabby";
-  version = "0.19.0";
+  version = "0.20.0";
 
   availableAccelerations = flatten [
     (optional cudaSupport "cuda")
@@ -120,7 +120,7 @@ rustPlatform.buildRustPackage {
     owner = "TabbyML";
     repo = "tabby";
     rev = "refs/tags/v${version}";
-    hash = "sha256-RK81gQ5IUzZ4HXJbKBr5bqayH0Xip6ZVAgdMwqP+kx8=";
+    hash = "sha256-Vhl5oNVYY3pizoA0PuV4c9UXH3F2L+WiXQMOM0Pqxks=";
     fetchSubmodules = true;
   };
 
