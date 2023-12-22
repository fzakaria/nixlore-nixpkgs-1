From: =?utf-8?q?Hendrik_S=C3=B6bbing?= <hendrik@soebbing.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to icu73
Date: Fri, 22 Dec 2023 13:16:14 +0000
Message-ID: <276048.patch.577ab3ba3745@nixpkgs.nixlore.dev>
In-Reply-To: <276048@nixpkgs.nixlore.dev>
References: <276048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276048/commits/577ab3ba37450e8029b14aff4b469d15ab680d27
X-GitHub-Login: soebbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index c424226f76b9..53444d86a33d 100644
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
@@ -420,7 +420,7 @@ lib.makeScope pkgs.newScope (self: with self; {
         }
         {
           name = "intl";
-          buildInputs = [ icu64 ];
+          buildInputs = [ icu73 ];
         }
         {
           name = "ldap";
