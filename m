From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/boot: remove lib.mdDoc from boot.modprobeConfig.useUbuntuModuleBlacklist
Date: Wed, 21 Feb 2024 01:30:54 +0000
Message-ID: <290330.patch.548eb2776de0@nixpkgs.nixlore.dev>
In-Reply-To: <290330@nixpkgs.nixlore.dev>
References: <290330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290330/commits/548eb2776de07532d7ad3e92001be05be2f79190
X-GitHub-Login: qhua948
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/modprobe.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index 5738c39d15ff..6f3162b9c975 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -11,7 +11,7 @@ with lib;
       default = true;
     };
 
-    boot.modprobeConfig.useUbuntuModuleBlacklist = mkEnableOption (lib.mdDoc "Ubuntu distro's module blacklist") // {
+    boot.modprobeConfig.useUbuntuModuleBlacklist = mkEnableOption "Ubuntu distro's module blacklist" // {
       default = true;
     };
 
