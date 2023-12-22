From: =?utf-8?q?Hendrik_S=C3=B6bbing?= <hendrik@soebbing.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.intl: icu64 -> icu73
Date: Fri, 22 Dec 2023 13:31:06 +0000
Message-ID: <276054.patch.33a1b6e587ff@nixpkgs.nixlore.dev>
In-Reply-To: <276054@nixpkgs.nixlore.dev>
References: <276054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276054/commits/33a1b6e587ff1f9eadcbd2d5739cc7f986c836c1
X-GitHub-Login: soebbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 238fcd0dd8d7..7377f60da7d3 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -16,7 +16,7 @@
 , gettext
 , gmp
 , html-tidy
-, icu64
+, icu73
 , libffi
 , libiconv
 , libkrb5
@@ -443,7 +443,7 @@ in {
         }
         {
           name = "intl";
-          buildInputs = [ icu64 ];
+          buildInputs = [ icu73 ];
         }
         {
           name = "ldap";
