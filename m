From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] postfixadmin: update homepage url
Date: Fri, 06 Dec 2024 17:45:46 +0000
Message-ID: <362517.patch.622033733c68@nixpkgs.nixlore.dev>
In-Reply-To: <362517@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517/commits/622033733c6873be86b8c9553bceb4d4ba1aae93
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfixadmin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index 7b839fb3b6e4..c95335ba6741 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Web based virtual user administration interface for Postfix mail servers";
-    homepage = "https://postfixadmin.sourceforge.io/";
+    homepage = "https://postfixadmin.github.io/postfixadmin/";
     maintainers = with maintainers; [ globin ];
     license = licenses.gpl2Plus;
     platforms = lib.subtractLists platforms.darwin platforms.unix; # There is no /var/cache/ on MacOS
