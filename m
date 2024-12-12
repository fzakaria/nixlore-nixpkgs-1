From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: 0.43.0 -> 0.43.1
Date: Thu, 12 Dec 2024 09:12:16 +0000
Message-ID: <364522.patch.e5d277e603b8@nixpkgs.nixlore.dev>
In-Reply-To: <364522@nixpkgs.nixlore.dev>
References: <364522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364522/commits/e5d277e603b8ac24f2d150b61ae3cbe4a7ac4a71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/Cargo.lock  | 6 +++---
 pkgs/tools/misc/vector/default.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/vector/Cargo.lock b/pkgs/tools/misc/vector/Cargo.lock
index fe4fb8d99e00..63f9d687bbb5 100644
--- a/pkgs/tools/misc/vector/Cargo.lock
+++ b/pkgs/tools/misc/vector/Cargo.lock
@@ -10748,7 +10748,7 @@ dependencies = [
 
 [[package]]
 name = "vector"
-version = "0.43.0"
+version = "0.43.1"
 dependencies = [
  "apache-avro",
  "approx",
@@ -11320,9 +11320,9 @@ checksum = "6a02e4885ed3bc0f2de90ea6dd45ebcbb66dacffe03547fadbb0eeae2770887d"
 
 [[package]]
 name = "vrl"
-version = "0.20.0"
+version = "0.20.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f6c66f9aa77c64c2f05d8786763098171f8631b736778c922ace99333b909781"
+checksum = "ea6f5f954461e21cacc090537e49f1023c34b6d10e12030b40ca1821a43aca68"
 dependencies = [
  "aes",
  "aes-siv",
diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 1eb09e385e6f..66b21801c94c 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -27,7 +27,7 @@
 
 let
   pname = "vector";
-  version = "0.43.0";
+  version = "0.43.1";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage {
     owner = "vectordotdev";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-PyQ7UDgQ1UWAfOHt9bne9X6+sSx5EFruqzVJThYXoZY=";
+    hash = "sha256-BFVRaHNd9LMJQnkHHfNtvGKkv8q7GjnT+FzNwSc8GZw=";
   };
 
   cargoLock = {
