From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] raspberrypi-eeprom: add Luflosi as maintainer
Date: Thu, 19 Oct 2023 15:57:54 +0000
Message-ID: <262105.patch.c2e07e73e300@nixpkgs.nixlore.dev>
In-Reply-To: <262105@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105/commits/c2e07e73e30014551aa20748e67b6916eb6648d0
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/raspberrypi-eeprom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
index 6a429a77c57b..497f2b6225ed 100644
--- a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
+++ b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
@@ -54,6 +54,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Installation scripts and binaries for the closed sourced Raspberry Pi 4 EEPROMs";
     homepage = "https://www.raspberrypi.org/documentation/hardware/raspberrypi/booteeprom.md";
     license = with licenses; [ bsd3 unfreeRedistributableFirmware ];
-    maintainers = with maintainers; [ das_j ];
+    maintainers = with maintainers; [ das_j Luflosi ];
   };
 }
