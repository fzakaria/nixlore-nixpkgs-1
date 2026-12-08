From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] numworks-udev-rules: unstable-2020-08-31 -> 0-unstable-2026-12-06
Date: Tue, 08 Dec 2026 17:41:17 +0000
Message-ID: <599502.patch.9190b3ce6519@nixpkgs.nixlore.dev>
In-Reply-To: <599502@nixpkgs.nixlore.dev>
References: <599502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599502/commits/9190b3ce651946cfb21f09b3b204f567f722813f
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds udev rule for the NumWorks scientific calculator (N0200)
---
 .../by-name/nu/numworks-udev-rules/50-numworks-calculator.rules | 1 +
 pkgs/by-name/nu/numworks-udev-rules/package.nix                 | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numworks-udev-rules/50-numworks-calculator.rules b/pkgs/by-name/nu/numworks-udev-rules/50-numworks-calculator.rules
index ab07de99718b..4261345ac06c 100644
--- a/pkgs/by-name/nu/numworks-udev-rules/50-numworks-calculator.rules
+++ b/pkgs/by-name/nu/numworks-udev-rules/50-numworks-calculator.rules
@@ -1,2 +1,3 @@
 SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="a291", TAG+="uaccess"
 SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="df11", TAG+="uaccess"
+SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="a51a", TAG+="uaccess"
diff --git a/pkgs/by-name/nu/numworks-udev-rules/package.nix b/pkgs/by-name/nu/numworks-udev-rules/package.nix
index 572f535000bf..1deee13b0f04 100644
--- a/pkgs/by-name/nu/numworks-udev-rules/package.nix
+++ b/pkgs/by-name/nu/numworks-udev-rules/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "numworks-udev-rules";
-  version = "unstable-2020-08-31";
+  version = "0-unstable-2026-12-06";
 
   # Updated rules can be found here (requires logging in):
   # https://my.numworks.com/devices/upgrade
