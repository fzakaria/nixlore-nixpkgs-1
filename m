From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux-rpi: 6.6.51-stable_20241008 -> 6.6.74-stable_20250127
Date: Sun, 02 Mar 2025 19:29:07 +0000
Message-ID: <386454.patch.adeaab4e535a@nixpkgs.nixlore.dev>
In-Reply-To: <386454@nixpkgs.nixlore.dev>
References: <386454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386454/commits/adeaab4e535a47b5371eb23bbac54b3b14f67445
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index fb229afe8314..528212129ecd 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -12,8 +12,8 @@
 
 let
   # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
-  modDirVersion = "6.6.51";
-  tag = "stable_20241008";
+  modDirVersion = "6.6.74";
+  tag = "stable_20250127";
 in
 lib.overrideDerivation
   (buildLinux (
@@ -27,7 +27,7 @@ lib.overrideDerivation
         owner = "raspberrypi";
         repo = "linux";
         rev = tag;
-        hash = "sha256-phCxkuO+jUGZkfzSrBq6yErQeO2Td+inIGHxctXbD5U=";
+        hash = "sha256-17PrkPUGBKU+nO40OP+O9dzZeCfRPlKnnk/PJOGamU8=";
       };
 
       defconfig =
