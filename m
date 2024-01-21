From: "hmelder" <service@hugomelder.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fix formatting
Date: Sun, 21 Jan 2024 19:39:04 +0000
Message-ID: <282675.patch.dbe437098e16@nixpkgs.nixlore.dev>
In-Reply-To: <282675@nixpkgs.nixlore.dev>
References: <282675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282675/commits/dbe437098e16cc6be542f90ebec396aabeebf950
X-GitHub-Login: hmelder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/capture/mwecocapture.nix | 8 ++++----
 pkgs/top-level/linux-kernels.nix                      | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/video/capture/mwecocapture.nix b/nixos/modules/hardware/video/capture/mwecocapture.nix
index 123d96f4aea3..876fd10fea35 100644
--- a/nixos/modules/hardware/video/capture/mwecocapture.nix
+++ b/nixos/modules/hardware/video/capture/mwecocapture.nix
@@ -31,10 +31,10 @@ in
 
       # Set the png picture to be displayed when an loking input signal is detected.
       options MWEcoCapture locking_file=${kernelPackages.mwecocapture}/res/Locking.png
-	  
-	  # Set the png picture to be displayed when the bandwidth is limited.
-	  options MWEcoCapture limited_bandwidth_file=${kernelPackages.mwecocapture}/res/LimitedBandwidth.png
- 
+
+      # Set the png picture to be displayed when the bandwidth is limited.
+      options MWEcoCapture limited_bandwidth_file=${kernelPackages.mwecocapture}/res/LimitedBandwidth.png
+
       # Message signaled interrupts switch
       #options MWEcoCapture disable_msi=0
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 6cf56d9fb9cc..622bcf85a0e1 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -467,7 +467,7 @@ in {
     mba6x_bl = callPackage ../os-specific/linux/mba6x_bl { };
 
     mwprocapture = callPackage ../os-specific/linux/mwprocapture { };
-    
+
     mwecocapture = callPackage ../os-specific/linux/mwecocapture { };
 
     mxu11x0 = callPackage ../os-specific/linux/mxu11x0 { };
