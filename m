From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamtinkerlaunch: add missing lsusb
Date: Thu, 27 Feb 2025 20:31:28 +0000
Message-ID: <385634.patch.99ead951906a@nixpkgs.nixlore.dev>
In-Reply-To: <385634@nixpkgs.nixlore.dev>
References: <385634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385634/commits/99ead951906a83b5623f6fed87414b41c33fd259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamtinkerlaunch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index 039641dfa92a..fd8a6c8561f2 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -8,6 +8,7 @@
   stdenvNoCC,
   unixtools,
   unzip,
+  usbutils,
   wget,
   xdotool,
   xorg,
@@ -59,6 +60,7 @@ stdenvNoCC.mkDerivation {
           procps
           unixtools.xxd
           unzip
+          usbutils
           wget
           xdotool
           xorg.xprop
