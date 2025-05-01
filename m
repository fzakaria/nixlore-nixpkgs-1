From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/unl0kr: fix touchpads
Date: Thu, 01 May 2025 00:17:04 +0000
Message-ID: <403179.patch.90ff6dc49eda@nixpkgs.nixlore.dev>
In-Reply-To: <403179@nixpkgs.nixlore.dev>
References: <403179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403179/commits/90ff6dc49edaeeb3817dba7ca9c87f841a076c6e
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/unl0kr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
index 318090047b3a..7b7197cb0c10 100644
--- a/nixos/modules/system/boot/unl0kr.nix
+++ b/nixos/modules/system/boot/unl0kr.nix
@@ -75,6 +75,7 @@ in
 
         "usbtouchscreen"
         "evdev"
+        "psmouse"
       ]
       ++ lib.optionals cfg.allowVendorDrivers [
         "intel_lpss_pci"
