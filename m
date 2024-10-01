From: "Will Owens" <ghthor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tabby: 0.14.0 -> 0.17.0
Date: Tue, 01 Oct 2024 16:24:12 +0000
Message-ID: <345724.patch.744d68077d5a@nixpkgs.nixlore.dev>
In-Reply-To: <345724@nixpkgs.nixlore.dev>
References: <345724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345724/commits/744d68077d5ad092611bfcac9ab9910fbd5866bb
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Casey Link <unnamedrambler@gmail.com>
---
 pkgs/by-name/ta/tabby/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 4bf01be933e1..1da352398367 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -36,7 +36,7 @@ let
   # https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/ollama/default.nix
 
   pname = "tabby";
-  version = "0.14.0";
+  version = "0.17.0";
 
   availableAccelerations = flatten [
     (optional cudaSupport "cuda")
@@ -109,19 +109,20 @@ rustPlatform.buildRustPackage {
     owner = "TabbyML";
     repo = "tabby";
     rev = "v${version}";
-    hash = "sha256-NA+Shkn+m5yZh9kOkvt+280JvFykReMrz7R0OP5x3AA=";
+    hash = "sha256-2xzVKemJQUQCwidKnzj3O+lOueiZoACVuYBi1KuVB/8=";
     fetchSubmodules = false;
   };
 
   cargoLock = {
     lockFile = fetchurl {
       url = "https://raw.githubusercontent.com/TabbyML/tabby/v${version}/Cargo.lock";
-      hash = "sha256-BWGaapDmCmzlK1XsXJ8ZE6X1FC4NqRJSWVk4EC5LWtc=";
+      hash = "sha256-MOIjL2kbQd2jbOG0pLNjtPTg0S29viiGHAxNnhd1kZM=";
     };
     outputHashes = {
       "ollama-rs-0.1.9" = "sha256-d6sKUxc8VQbRkVqMOeNFqDdKesq5k32AQShK67y2ssg=";
       "oneshot-0.1.6" = "sha256-PmYuHuNTqToMyMHPRFDUaHUvFkVftx9ZCOBwXj+4Hc4=";
       "ownedbytes-0.7.0" = "sha256-p0+ohtW0VLmfDTZw/LfwX2gYfuYuoOBcE+JsguK7Wn8=";
+      "sqlx-0.7.4" = "sha256-tcISzoSfOZ0jjNgGpuPPxjMxmBUPw/5FVDoALZEAHKY=";
       "tantivy-0.23.0" = "sha256-p0+ohtW0VLmfDTZw/LfwX2gYfuYuoOBcE+JsguK7Wn8=";
       "tree-sitter-c-0.21.3" = "sha256-ucbHLS2xyGo1uyKZv/K1HNXuMo4GpTY327cgdVS9F3c=";
       "tree-sitter-cpp-0.22.1" = "sha256-3akSuQltFMF6I32HwRU08+Hcl9ojxPGk2ZuOX3gAObw=";
