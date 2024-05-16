From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] csfml: mark platform to unix instead of linux
Date: Thu, 16 May 2024 09:03:03 +0000
Message-ID: <312161.patch.0de0712dfe9b@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/0de0712dfe9b07b5e038e09842d500d948438755
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csfml/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
index d67954bd3f57..b47f3e00af58 100644
--- a/pkgs/by-name/cs/csfml/package.nix
+++ b/pkgs/by-name/cs/csfml/package.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.zlib;
     maintainers = with lib.maintainers; [ jpdoyle ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
