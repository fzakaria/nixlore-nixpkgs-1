From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Run nixfmt
Date: Sun, 13 Oct 2024 16:17:04 +0000
Message-ID: <348301.patch.49c24e71ee6f@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/49c24e71ee6fb71ad8d974d6682e49beaf0e8fc4
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 75a61803f5a5..843d8c3c4aac 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -22,7 +22,7 @@ in
 {
   options.services.usbipd = {
     enable = lib.mkEnableOption "usbip server";
-    kernelPackage = lib.mkPackageOption pkgs.linuxPackages_latest "usbip" {};
+    kernelPackage = lib.mkPackageOption pkgs.linuxPackages_latest "usbip" { };
     devices = lib.mkOption {
       type = lib.types.listOf device;
       default = [ ];
