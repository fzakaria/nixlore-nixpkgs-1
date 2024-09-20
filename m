From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] monado: Add DRIVER_DEPTHAI support
Date: Fri, 20 Sep 2024 14:49:58 +0000
Message-ID: <343281.patch.7b956170fd95@nixpkgs.nixlore.dev>
In-Reply-To: <343281@nixpkgs.nixlore.dev>
References: <343281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343281/commits/7b956170fd9525477d567637881f938d86576d03
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monado/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 6f420f497e33..039ab8ca5493 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -6,6 +6,7 @@
 , cjson
 , cmake
 , dbus
+, depthai-core
 , doxygen
 , eigen
 , elfutils
@@ -90,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     bluez
     cjson
     dbus
+    depthai-core
     eigen
     elfutils
     gst-plugins-base
@@ -132,7 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # known disabled drivers/features:
-  #  - DRIVER_DEPTHAI - Needs depthai-core https://github.com/luxonis/depthai-core (See https://github.com/NixOS/nixpkgs/issues/292618)
   #  - DRIVER_ILLIXR - needs ILLIXR headers https://github.com/ILLIXR/ILLIXR (See https://github.com/NixOS/nixpkgs/issues/292661)
   #  - DRIVER_ULV2 - Needs proprietary Leapmotion SDK https://api.leapmotion.com/documentation/v2/unity/devguide/Leap_SDK_Overview.html (See https://github.com/NixOS/nixpkgs/issues/292624)
   #  - DRIVER_ULV5 - Needs proprietary Leapmotion SDK https://api.leapmotion.com/documentation/v2/unity/devguide/Leap_SDK_Overview.html (See https://github.com/NixOS/nixpkgs/issues/292624)
