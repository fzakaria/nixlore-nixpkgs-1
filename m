From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwjs: 0.90.0 -> 0.100.0
Date: Tue, 03 Dec 2024 07:29:24 +0000
Message-ID: <361356.patch.90d13aaf4d58@nixpkgs.nixlore.dev>
In-Reply-To: <361356@nixpkgs.nixlore.dev>
References: <361356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361356/commits/90d13aaf4d5887aa0bc4a2d03e0a339e277615b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nwjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 6dc8515d52ed..ab28c89a5ea1 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -91,7 +91,7 @@ let
     ];
   };
 
-  version = "0.90.0";
+  version = "0.100.0";
 in
 stdenv.mkDerivation {
   pname = "nwjs";
@@ -108,7 +108,7 @@ stdenv.mkDerivation {
           "sdk-ia32" = "sha256-dETXtOdJ9/1wZ47l/j/K5moN4m+KNc7vu7wVGql8NXQ=";
           "sdk-x64" = "sha256-mRIKIrFIdXQ+tLled3ygJvMCBDKP08bl3IlqTbQmYq0=";
           "ia32" = "sha256-+nGIQuWdPfctPNzDu7mkEUOmLx1cwcJoVCAk6ImNBxQ=";
-          "x64" = "sha256-uEb0GTONaR58nhjGAan1HCOqQKtQ2JDrTaSL+SfRY6E=";
+          "x64" = "sha256-+PD4585TyRxq0o2tEHq6HJxwEIs2wFjvkEL05rlMegs=";
         }
         ."${flavor + bits}";
     };
