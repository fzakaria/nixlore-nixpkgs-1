From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] build-support/php: composer, add `meta.mainProgram`
Date: Sun, 05 May 2024 17:12:10 +0000
Message-ID: <309317.patch.a4dbee59105e@nixpkgs.nixlore.dev>
In-Reply-To: <309317@nixpkgs.nixlore.dev>
References: <309317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309317/commits/a4dbee59105ec3875549d459c835b0ec0bf85a51
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8f509a4706287a973cd37398ea683076b241650)
---
 pkgs/build-support/php/pkgs/composer-phar.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/php/pkgs/composer-phar.nix b/pkgs/build-support/php/pkgs/composer-phar.nix
index d802c350737f..4fe0a7cefa4d 100644
--- a/pkgs/build-support/php/pkgs/composer-phar.nix
+++ b/pkgs/build-support/php/pkgs/composer-phar.nix
@@ -44,6 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Dependency Manager for PHP, shipped from the PHAR file";
     homepage = "https://getcomposer.org/";
     license = lib.licenses.mit;
+    mainProgram = "composer";
     maintainers = with lib.maintainers; [ drupol ];
     platforms = lib.platforms.all;
   };
