From: "tleydxdy" <shironeko.github@tesaguri.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootRock64: ship SPI binary
Date: Sun, 29 Dec 2024 21:59:48 +0000
Message-ID: <369243.patch.051c83b7b783@nixpkgs.nixlore.dev>
In-Reply-To: <369243@nixpkgs.nixlore.dev>
References: <369243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369243/commits/051c83b7b783abfba3738fb7b4dd2f20a2e47939
X-GitHub-Login: tleydxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rock64 comes with on-board SPI flash that can be used to set up EFI
boot. Upstream u-boot support this config, just need to ship the spi
binary.
---
 pkgs/misc/uboot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 65ba960a2089..afdc662ad05e 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -735,6 +735,7 @@ in
       "u-boot.itb"
       "idbloader.img"
       "u-boot-rockchip.bin"
+      "u-boot-rockchip-spi.bin"
     ];
   };
 
@@ -756,6 +757,7 @@ in
       "u-boot.itb"
       "idbloader.img"
       "u-boot-rockchip.bin"
+      "u-boot-rockchip-spi.bin"
     ];
   };
 
