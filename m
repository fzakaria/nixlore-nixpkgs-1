From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libtoxcore: restore meta.platforms
Date: Thu, 28 Mar 2024 02:30:59 +0000
Message-ID: <299633.patch.c806d520c3e5@nixpkgs.nixlore.dev>
In-Reply-To: <299633@nixpkgs.nixlore.dev>
References: <299633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299633/commits/c806d520c3e599ebfd8a3d82db8f2ef44f3435b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtoxcore/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libtoxcore/package.nix b/pkgs/by-name/li/libtoxcore/package.nix
index 2c56dec2aea8..00f145d17292 100644
--- a/pkgs/by-name/li/libtoxcore/package.nix
+++ b/pkgs/by-name/li/libtoxcore/package.nix
@@ -56,5 +56,6 @@ in stdenv.mkDerivation rec {
     homepage = "https://tox.chat";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ peterhoeg ehmry ];
+    platforms = lib.platforms.all;
   };
 }
