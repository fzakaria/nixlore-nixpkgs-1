From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Run nixfmt
Date: Sun, 13 Oct 2024 16:17:02 +0000
Message-ID: <348301.patch.d50daf9b33c7@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/d50daf9b33c7ea0eb1c32074e0c2aa5e9556ec70
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index fb8ba05dcb7f..9abede2c737b 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -32,10 +32,12 @@ in
       type = types.listOf device;
       default = [ ];
       description = "List of USB devices to watch and automatically export.";
-      example = [{
-        productid = "xxxx";
-        vendorid = "xxxx";
-      }];
+      example = [
+        {
+          productid = "xxxx";
+          vendorid = "xxxx";
+        }
+      ];
     };
     openFirewall = mkOption {
       type = types.bool;
