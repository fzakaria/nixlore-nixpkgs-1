From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix changelog URL, add myself as maintainer
Date: Wed, 18 Sep 2024 18:27:36 +0000
Message-ID: <342860.patch.9967b3b35894@nixpkgs.nixlore.dev>
In-Reply-To: <342860@nixpkgs.nixlore.dev>
References: <342860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342860/commits/9967b3b358948690d33bf5b524043e8c7a2db2fc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 1390ba84397e..c78a3c31e0c2 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -27,9 +27,9 @@ rec {
       complete hardware acceleration for modern GPUs.
     '';
     homepage = "https://www.mesa3d.org/";
-    changelog = "https://www.mesa3d.org/relnotes/${version}.html";
+    changelog = "https://docs.mesa3d.org/relnotes/${version}.html";
     license = with lib.licenses; [ mit ]; # X11 variant, in most files
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ primeos vcunat ]; # Help is welcome :)
+    maintainers = with lib.maintainers; [ k900 primeos vcunat ]; # Help is welcome :)
   };
 }
