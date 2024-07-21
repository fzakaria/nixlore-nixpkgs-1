From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] less: remove dtzWill as maintainer
Date: Sun, 21 Jul 2024 20:43:09 +0000
Message-ID: <328985.patch.99a2487045d1@nixpkgs.nixlore.dev>
In-Reply-To: <328985@nixpkgs.nixlore.dev>
References: <328985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328985/commits/99a2487045d129fd4e3795d1775c9d8b949ce786
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive over a long time. #290642

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/le/less/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 06c26f6eb7a2..c9671d221d51 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "less";
     maintainers = with lib.maintainers; [
       eelco
-      dtzWill
     ];
     platforms = lib.platforms.unix;
   };
