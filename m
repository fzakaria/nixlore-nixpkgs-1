From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flashprog: Change license from GPL2+ to GPL2
Date: Mon, 17 Feb 2025 22:47:11 +0000
Message-ID: <382965.patch.59da6816ffa0@nixpkgs.nixlore.dev>
In-Reply-To: <382965@nixpkgs.nixlore.dev>
References: <382965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382965/commits/59da6816ffa0070329ad08afba66151b197756c4
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flashprog is licensed under GPLv2. So change it accordingly.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fl/flashprog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index c0eae095ee8f..d3063aa97ff0 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     homepage = "https://flashprog.org";
     description = "Utility for reading, writing, erasing and verifying flash ROM chips";
-    license = with licenses; [ gpl2Plus ];
+    license = with licenses; [ gpl2 ];
     maintainers = with maintainers; [
       felixsinger
       funkeleinhorn
