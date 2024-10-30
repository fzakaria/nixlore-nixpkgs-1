From: "Robin Krahl" <robin.krahl@ireas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/hardware.nitrokey: update documentation
Date: Wed, 30 Oct 2024 22:50:26 +0000
Message-ID: <352481.patch.bed43b44613d@nixpkgs.nixlore.dev>
In-Reply-To: <352481@nixpkgs.nixlore.dev>
References: <352481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352481/commits/bed43b44613d2c4b130c1a66ee9a5e0c6ac6f60a
X-GitHub-Login: robinkrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nitrokey group has been removed in #108319.
---
 nixos/modules/hardware/nitrokey.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/nitrokey.nix b/nixos/modules/hardware/nitrokey.nix
index 517be7c897bc..6a11ba0891d7 100644
--- a/nixos/modules/hardware/nitrokey.nix
+++ b/nixos/modules/hardware/nitrokey.nix
@@ -11,9 +11,7 @@ in
       type = lib.types.bool;
       default = false;
       description = ''
-        Enables udev rules for Nitrokey devices. By default grants access
-        to users in the "nitrokey" group. You may want to install the
-        nitrokey-app package, depending on your device and needs.
+        Enables udev rules for Nitrokey devices.
       '';
     };
   };
