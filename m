From: "dettlaff" <dettlaff@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] secure-delete: add maintainer
Date: Sun, 19 Nov 2023 20:18:07 +0000
Message-ID: <268570.patch.9b703b17324b@nixpkgs.nixlore.dev>
In-Reply-To: <268570@nixpkgs.nixlore.dev>
References: <268570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268570/commits/9b703b17324b75872295f1a67725cf429b2262de
X-GitHub-Login: xdettlaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secure-delete/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secure-delete/package.nix b/pkgs/by-name/se/secure-delete/package.nix
index 2c5c9db25116..1e40401b9678 100644
--- a/pkgs/by-name/se/secure-delete/package.nix
+++ b/pkgs/by-name/se/secure-delete/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     description = "Secure file deletion utilities";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with maintainers; [ dettlaff ];
   };
 }
