From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nvidia-optimus.nix
Date: Fri, 04 Apr 2025 17:02:07 +0000
Message-ID: <396074.patch.3e30d625e651@nixpkgs.nixlore.dev>
In-Reply-To: <396074@nixpkgs.nixlore.dev>
References: <396074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396074/commits/3e30d625e651fb9ca849b2acd7cf33d47576a5df
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_ to -
---
 nixos/modules/services/hardware/nvidia-optimus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/nvidia-optimus.nix b/nixos/modules/services/hardware/nvidia-optimus.nix
index 93c9d27668ea..fff8d2a0ddce 100644
--- a/nixos/modules/services/hardware/nvidia-optimus.nix
+++ b/nixos/modules/services/hardware/nvidia-optimus.nix
@@ -29,7 +29,7 @@ in
       "nvidia"
       "nvidiafb"
       "nvidia-drm"
-      "nvidia_uvm"
+      "nvidia-uvm"
       "nvidia-modeset"
     ];
     boot.kernelModules = [ "bbswitch" ];
