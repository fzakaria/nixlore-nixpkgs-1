From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/proxmox-lxc: lib.mdDoc is deprecated
Date: Mon, 12 Aug 2024 15:08:12 +0000
Message-ID: <334161.patch.c44e170e3fb2@nixpkgs.nixlore.dev>
In-Reply-To: <334161@nixpkgs.nixlore.dev>
References: <334161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334161/commits/c44e170e3fb2d41fc1f0516b156f948ff487594d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-lxc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index 9a8325f92636..b2f9d0635fd1 100644
--- a/nixos/modules/virtualisation/proxmox-lxc.nix
+++ b/nixos/modules/virtualisation/proxmox-lxc.nix
@@ -12,7 +12,7 @@ with lib;
     enable = mkOption {
       default = true;
       type = types.bool;
-      description = lib.mdDoc "Whether to enable the Proxmox VE LXC module.";
+      description = "Whether to enable the Proxmox VE LXC module.";
     };
     privileged = mkOption {
       type = types.bool;
