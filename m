From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/hardware/video/nvidia.nix
Date: Sat, 31 May 2025 11:45:09 +0000
Message-ID: <412648.patch.dad944248a7e@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648/commits/dad944248a7ee9f3be43e7d9ac6a919d277efcbd
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Shawn8901 <shawn8901@googlemail.com>
---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 0e6d29816a5e..648244b98fee 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -472,7 +472,7 @@ in
           #   "nvidia" driver.
           # - Add the AllowEmptyInitialConfiguration option to the Screen section for the
           #   "nvidia" driver, in order to allow the X server to start without any outputs.
-          # - Ad the `BusID`s to the configuration of the iGPU `Device` sections.
+          # - Add the `BusID`s to the configuration of the iGPU `Device` sections.
           #   Note that here we do not _add_ these `Device` sections, but make that
           #   _if_ such a `Device` section is generated on the system
           #   (based on what's in `services.xserver.videoDrivers`), then it will
