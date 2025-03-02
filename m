From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] raspberrypiWirelessFirmware: unstable-2024-02-26 -> unstable-2024-12-23
Date: Sun, 02 Mar 2025 19:29:09 +0000
Message-ID: <386454.patch.4b634a960ef2@nixpkgs.nixlore.dev>
In-Reply-To: <386454@nixpkgs.nixlore.dev>
References: <386454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386454/commits/4b634a960ef2d4abe73a1d86e815334892098858
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- RPi-Distro/firmware-nonfree is upgraded to a6ed59a078 from 23 Dec 2024
---
 pkgs/by-name/ra/raspberrypiWirelessFirmware/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raspberrypiWirelessFirmware/package.nix b/pkgs/by-name/ra/raspberrypiWirelessFirmware/package.nix
index a8d4dc74c601..d85f71ab776f 100644
--- a/pkgs/by-name/ra/raspberrypiWirelessFirmware/package.nix
+++ b/pkgs/by-name/ra/raspberrypiWirelessFirmware/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "raspberrypi-wireless-firmware";
-  version = "unstable-2024-02-26";
+  version = "unstable-2024-12-23";
 
   srcs = [
     (fetchFromGitHub {
@@ -20,8 +20,8 @@ stdenvNoCC.mkDerivation {
       name = "firmware-nonfree";
       owner = "RPi-Distro";
       repo = "firmware-nonfree";
-      rev = "223ccf3a3ddb11b3ea829749fbbba4d65b380897";
-      hash = "sha256-BGq0+cr+xBRwQM/LqiQuRWuZpQsKM5jfcrNCqWMuVzM=";
+      rev = "a6ed59a078d52ad72f0f2b99e68f324e7411afa1";
+      hash = "sha256-Yu9hoy4lWQlkjq9LTTmXaLpUKzaEkJaMz9oYmOfbDos=";
     })
   ];
 
