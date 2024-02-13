From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rl_json: set platforms to tcl platforms
Date: Tue, 13 Feb 2024 10:54:08 +0000
Message-ID: <288505.patch.0d55d5e17969@nixpkgs.nixlore.dev>
In-Reply-To: <288505@nixpkgs.nixlore.dev>
References: <288505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288505/commits/0d55d5e1796987fce6e818e0fae325c74d56672f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rl/rl_json/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rl/rl_json/package.nix b/pkgs/by-name/rl/rl_json/package.nix
index 4feaae71c6b5..0484635d8f3a 100644
--- a/pkgs/by-name/rl/rl_json/package.nix
+++ b/pkgs/by-name/rl/rl_json/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
       values, and comparable in speed.
     '';
     maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.all;
+    platforms = tcl.meta.platforms;
     # From version 0.15.1: 'endian.h' file not found
     broken = stdenv.isDarwin;
   };
