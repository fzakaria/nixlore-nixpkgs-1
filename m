From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustus: 0.7.6-unstable-2024-05-10 -> 1.0.0
Date: Mon, 09 Dec 2024 15:59:20 +0000
Message-ID: <363619.patch.abdd8a2842a4@nixpkgs.nixlore.dev>
In-Reply-To: <363619@nixpkgs.nixlore.dev>
References: <363619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363619/commits/abdd8a2842a4bfb9d621d593115032227b64cbb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustus/package.nix b/pkgs/by-name/ru/rustus/package.nix
index b1588cde67a7..7ecbdb9f8e07 100644
--- a/pkgs/by-name/ru/rustus/package.nix
+++ b/pkgs/by-name/ru/rustus/package.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "rustus";
-  version = "0.7.6-unstable-2024-05-10";
+  version = "1.0.0";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage {
     hash = "sha256-S3hq6G78HRQVLJuuwfC6U7NQXMSdllrC/ZolVPZRTsA=";
   };
 
-  cargoHash = "sha256-uN0nXI15LxtSQpUCOJ8QIdgw2OyQO3i5alTik/fI8GI=";
+  cargoHash = "sha256-yFYDSgfNbm4a9oMG/ZeENhYTfpMxKH7TmPImFlBWwJ8=";
 
   env.OPENSSL_NO_VENDOR = 1;
 
