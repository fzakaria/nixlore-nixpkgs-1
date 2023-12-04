From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: use a versioned url for install-pear-nozlib.phar
Date: Mon, 04 Dec 2023 07:56:30 +0000
Message-ID: <271985.patch.3fbcef5560e8@nixpkgs.nixlore.dev>
In-Reply-To: <271985@nixpkgs.nixlore.dev>
References: <271985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271985/commits/3fbcef5560e8df876ed1227d2bf3407e86086212
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e270b7beff7c137a8aa0d34867e960febd2a346c)
---
 pkgs/development/interpreters/php/install-pear-nozlib-phar.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/install-pear-nozlib-phar.nix b/pkgs/development/interpreters/php/install-pear-nozlib-phar.nix
index d359a7ed82ae..9de0ec441862 100644
--- a/pkgs/development/interpreters/php/install-pear-nozlib-phar.nix
+++ b/pkgs/development/interpreters/php/install-pear-nozlib-phar.nix
@@ -3,6 +3,6 @@
 }:
 
 fetchurl {
-  url = "https://pear.php.net/install-pear-nozlib.phar";
+  url = "https://github.com/pear/pearweb_phars/raw/v1.10.21/install-pear-nozlib.phar";
   hash = "sha256-UblKVcsm030tNSA6mdeab+h7ZhANNz7MkFf4Z1iigjs=";
 }
