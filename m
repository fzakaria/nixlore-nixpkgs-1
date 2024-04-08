From: "Paul S" <pshirshov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fheroes2: platforms.unix instead of platforms.linux
Date: Mon, 08 Apr 2024 12:49:57 +0000
Message-ID: <302561.patch.71f3d4aa4288@nixpkgs.nixlore.dev>
In-Reply-To: <302561@nixpkgs.nixlore.dev>
References: <302561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302561/commits/71f3d4aa4288c3cb4f54796cefbb3f85c325b4b4
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #302354
---
 pkgs/games/fheroes2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/fheroes2/default.nix b/pkgs/games/fheroes2/default.nix
index d51cb21750fd..3992d67010a3 100644
--- a/pkgs/games/fheroes2/default.nix
+++ b/pkgs/games/fheroes2/default.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl2Plus;
     maintainers = [ maintainers.karolchmist ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
