From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-cli: 0.2.2 -> 0.2.3
Date: Wed, 19 Feb 2025 09:37:33 +0000
Message-ID: <383291.patch.5d9a457aa437@nixpkgs.nixlore.dev>
In-Reply-To: <383291@nixpkgs.nixlore.dev>
References: <383291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383291/commits/5d9a457aa4377a9dba45b70409a73d6a0861d36b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
index 42fde2888a6d..0f89c077239b 100644
--- a/pkgs/by-name/en/ente-cli/package.nix
+++ b/pkgs/by-name/en/ente-cli/package.nix
@@ -9,7 +9,7 @@
   testers,
 }:
 let
-  version = "0.2.2";
+  version = "0.2.3";
 
   canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 in
@@ -21,7 +21,7 @@ buildGoModule {
     owner = "ente-io";
     repo = "ente";
     tag = "cli-v${version}";
-    hash = "sha256-ynbljYl73XwCnt3RUNmOYdrN8FX3sJ+3qDhWa8m2YJs=";
+    hash = "sha256-qKMFoNtD5gH0Y+asD0LR5d3mxGpr2qVWXIUzJTSezeI=";
     sparseCheckout = [ "cli" ];
   };
 
