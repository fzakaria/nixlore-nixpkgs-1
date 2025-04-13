From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] steamtinkerlaunch: add util-linux
Date: Sun, 13 Apr 2025 00:33:29 +0000
Message-ID: <398244.patch.e1d10754e98c@nixpkgs.nixlore.dev>
In-Reply-To: <398244@nixpkgs.nixlore.dev>
References: <398244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398244/commits/e1d10754e98cf969482a3ac70f485ff4c58c84cf
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

contains rev which is used in the script
---
 pkgs/by-name/st/steamtinkerlaunch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index d9708a40ee62..15df2b9c7bea 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -13,6 +13,7 @@
   xdotool,
   xorg,
   yad,
+  util-linux,
   writeShellApplication,
 }:
 
@@ -61,6 +62,7 @@ stdenvNoCC.mkDerivation {
           unixtools.xxd
           unzip
           usbutils
+          util-linux
           wget
           xdotool
           xorg.xprop
