From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/hardware/video/nvidia.nix
Date: Sun, 09 Jun 2024 13:23:04 +0000
Message-ID: <318521.patch.d97c2abdad05@nixpkgs.nixlore.dev>
In-Reply-To: <318521@nixpkgs.nixlore.dev>
References: <318521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318521/commits/d97c2abdad057f505c0bd6bfb39780b157d13b72
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 1cfc625ee1be..4f8cff31f11d 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -208,7 +208,7 @@ in
 
       prime.reverseSync.setupCommands.enable =
         (lib.mkEnableOption ''
-          Configure the display manager to be able to use the outputs
+          configure the display manager to be able to use the outputs
           attached to the NVIDIA GPU.
           Disable in order to configure the NVIDIA GPU outputs manually using xrandr.
           Note that this configuration will only be successful when a display manager
