From: "jacekpoz" <jacekpoz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imv: add meta.mainProgram
Date: Sat, 31 Aug 2024 09:36:39 +0000
Message-ID: <338585.patch.95679606a963@nixpkgs.nixlore.dev>
In-Reply-To: <338585@nixpkgs.nixlore.dev>
References: <338585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338585/commits/95679606a96372366e1ace59379966a6cc8cdcdd
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
index 077979096cd7..9c60f309e12a 100644
--- a/pkgs/applications/graphics/imv/default.nix
+++ b/pkgs/applications/graphics/imv/default.nix
@@ -124,5 +124,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ rnhmjoj markus1189 ];
     platforms = platforms.all;
     badPlatforms = platforms.darwin;
+    mainProgram = "imv";
   };
 }
