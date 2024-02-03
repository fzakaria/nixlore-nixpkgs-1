From: "Faye Chun" <faye@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] polar-bookshelf: remove noneucat as maintainer
Date: Sat, 03 Feb 2024 02:32:20 +0000
Message-ID: <285942.patch.0703d0cd68aa@nixpkgs.nixlore.dev>
In-Reply-To: <285942@nixpkgs.nixlore.dev>
References: <285942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285942/commits/0703d0cd68aa9fcacf5ad142ce021948a7f24318
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index 1c286d611e6b..ad731c1050c9 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -125,7 +125,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.noneucat ];
+    maintainers = [ ];
   };
 
 }
