From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Remove example
Date: Sun, 13 Oct 2024 16:17:00 +0000
Message-ID: <348301.patch.10da7ab7919e@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/10da7ab7919e8951dddfc66d354c672db1c410ca
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index c0a7c4c4fa90..8d5fbeb4e31f 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -25,7 +25,6 @@ in
       type = types.package;
       default = pkgs.linuxPackages_latest.usbip;
       description = "The kernel module package to install.";
-      example = config.boot.kernelPackages.usbip;
     };
     devices = mkOption {
       type = types.listOf device;
