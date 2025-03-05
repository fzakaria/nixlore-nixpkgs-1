From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] xavs: mark support for FreeBSD
Date: Wed, 05 Mar 2025 08:22:22 +0000
Message-ID: <387230.patch.eaaea8bdc02b@nixpkgs.nixlore.dev>
In-Reply-To: <387230@nixpkgs.nixlore.dev>
References: <387230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387230/commits/eaaea8bdc02bdb4a42897aa3ceded62ea8444d53
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xavs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xa/xavs/package.nix b/pkgs/by-name/xa/xavs/package.nix
index a4116ab1f807..e136438e09c7 100644
--- a/pkgs/by-name/xa/xavs/package.nix
+++ b/pkgs/by-name/xa/xavs/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     mainProgram = "xavs";
     homepage = "https://xavs.sourceforge.net/";
     license = licenses.lgpl2;
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ codyopel ];
   };
 }
