From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustus: 0.7.6-unstable-2024-05-10 -> 0.7.6
Date: Mon, 18 Nov 2024 07:36:31 +0000
Message-ID: <356891.patch.1aab95079afd@nixpkgs.nixlore.dev>
In-Reply-To: <356891@nixpkgs.nixlore.dev>
References: <356891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356891/commits/1aab95079afd6fe2ad5a7947fdfcb5bdaf73d9cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustus/package.nix b/pkgs/by-name/ru/rustus/package.nix
index b1588cde67a7..a2a45a837976 100644
--- a/pkgs/by-name/ru/rustus/package.nix
+++ b/pkgs/by-name/ru/rustus/package.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "rustus";
-  version = "0.7.6-unstable-2024-05-10";
+  version = "0.7.6";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage {
     hash = "sha256-S3hq6G78HRQVLJuuwfC6U7NQXMSdllrC/ZolVPZRTsA=";
   };
 
-  cargoHash = "sha256-uN0nXI15LxtSQpUCOJ8QIdgw2OyQO3i5alTik/fI8GI=";
+  cargoHash = "sha256-zuzL4rd1qm29ffNNAFfi/SkY6bDQr0Zw/auzuDrWb0M=";
 
   env.OPENSSL_NO_VENDOR = 1;
 
