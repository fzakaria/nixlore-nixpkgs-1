From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Update pkgs/by-name/yu/yuki-iptv/package.nix
Date: Sun, 27 Oct 2024 15:56:57 +0000
Message-ID: <351691.patch.3a3371baeb6c@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/3a3371baeb6c80d0620cb35a9dd1676b9a5c900e
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
index 3746aa7ee7c0..09426b7e215e 100644
--- a/pkgs/by-name/yu/yuki-iptv/package.nix
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -61,10 +61,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "IPTV player with EPG support";
-    license = licenses.cc-by-40;
-    platforms = platforms.linux;
+    license = lib.licenses.cc-by-40;
+    platforms = lib.platforms.linux;
     homepage = "https://codeberg.org/liya/yuki-iptv";
   };
 }
