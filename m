From: "omega-800" <gshevoroshkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grumphp: fix build by changing vendorHash
Date: Sat, 23 Nov 2024 11:14:44 +0000
Message-ID: <358395.patch.0f0c673b42dc@nixpkgs.nixlore.dev>
In-Reply-To: <358395@nixpkgs.nixlore.dev>
References: <358395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358395/commits/0f0c673b42dc3f904e0bc21d5283ab454a5ae9c8
X-GitHub-Login: omega-800
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/grumphp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
index 0ae7c520a6bd..40d7a9c0dd69 100644
--- a/pkgs/development/php-packages/grumphp/default.nix
+++ b/pkgs/development/php-packages/grumphp/default.nix
@@ -15,7 +15,7 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-W4LNzdgWxXDPL46/C8SX99lpRMp/xL5q5v6vX3H80XU=";
   };
 
-  vendorHash = "sha256-hi6selMMu5UDdMHiyhlXPd/B1BdM/ht+3EAM4Oa5LNU=";
+  vendorHash = "sha256-9oInSBlN6hDe9Bj/ISP/7O9Q1xp4tXRm99XhsrJog0E=";
 
   meta = {
     changelog = "https://github.com/phpro/grumphp/releases/tag/v${finalAttrs.version}";
