From: "nyadiia" <nyadiia@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] mplabx: remove unnecessary arguement in pkgs/top-level/all-packages.nix
Date: Wed, 03 Apr 2024 18:30:32 +0000
Message-ID: <301317.patch.ecc968c20ef4@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/ecc968c20ef4d6236ffb3402ce79e140f3d6720f
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa8df1e1e853..8742c8194d02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33636,13 +33636,13 @@ with pkgs;
 
   memento = libsForQt5.callPackage ../applications/video/memento { };
 
-  microchip-xc8 = callPackage ../by-name/mi/microchip-xc8/package.nix { };
+  microchip-xc8 = callPackage ../by-name/mi/microchip-xc8/package.nix;
 
-  microchip-xc16 = callPackage ../by-name/mi/microchip-xc16/package.nix { };
+  microchip-xc16 = callPackage ../by-name/mi/microchip-xc16/package.nix;
 
-  microchip-xc32 = callPackage ../by-name/mi/microchip-xc32/package.nix { };
+  microchip-xc32 = callPackage ../by-name/mi/microchip-xc32/package.nix;
 
-  microchip-xc-dsc = callPackage ../by-name/mi/microchip-xc-dsc/package.nix { };
+  microchip-xc-dsc = callPackage ../by-name/mi/microchip-xc-dsc/package.nix;
 
   mm = callPackage ../applications/networking/instant-messengers/mm { };
 
@@ -33650,9 +33650,9 @@ with pkgs;
 
   mpc-qt = qt6Packages.callPackage ../applications/video/mpc-qt { };
 
-  mplab-x = callPackage ../by-name/mp/mplabx/wrapper.nix { };
+  mplab-x = callPackage ../by-name/mp/mplabx/wrapper.nix;
 
-  mplab-x-unwrapped = callPackage ../by-name/mp/mplabx/package.nix { };
+  mplab-x-unwrapped = callPackage ../by-name/mp/mplabx/package.nix;
 
   mplayer = callPackage ../applications/video/mplayer ({
     libdvdnav = libdvdnav_4_2_1;
