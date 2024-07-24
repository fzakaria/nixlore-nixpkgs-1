From: "m010-cpu" <81363508+m010-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/proxmox-image: add qemu machine type option (fix)
Date: Wed, 24 Jul 2024 17:08:37 +0000
Message-ID: <329702.patch.c709baa9bdc7@nixpkgs.nixlore.dev>
In-Reply-To: <329702@nixpkgs.nixlore.dev>
References: <329702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329702/commits/c709baa9bdc7fdf924aa195408151659868cbde8
X-GitHub-Login: m010-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 3f8205b4070c..29da50ef8fcb 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -62,7 +62,7 @@ with lib;
       };
       machine = mkOption {
         type = types.enum [ "i440fx" "q35" ];
-        default = "i440fx ";
+        default = "i440fx";
         description = ''
           Select QEMU machine type (q35 recommended for PCIe support).
         '';
