From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: 5.71 -> 5.72
Date: Sun, 21 Jan 2024 13:50:27 +0000
Message-ID: <282589.patch.2581639038d9@nixpkgs.nixlore.dev>
In-Reply-To: <282589@nixpkgs.nixlore.dev>
References: <282589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282589/commits/2581639038d91fdb5ea949a4c66f359abf33a516
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index e8b649db3939..48e6c32f0478 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -1,10 +1,8 @@
 { lib
-, stdenv
 , alsa-lib
 , dbus
 , docutils
 , ell
-, enableExperimental ? false
 , fetchpatch
 , fetchurl
 , glib
@@ -13,17 +11,19 @@
 , pkg-config
 , python3
 , readline
+, stdenv
 , systemdMinimal
 , udev
+, enableExperimental ? false
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez";
-  version = "5.71";
+  version = "5.72";
 
   src = fetchurl {
     url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
-    hash = "sha256-uCjUGMk87R9Vthb7VILPAVN0QL+zT72hpWTz7OlHNdg=";
+    hash = "sha256-SZ1/o0WplsG7ZQ9cZ0nh2SkRH6bs4L4OmGh/7mEkU24=";
   };
 
   buildInputs = [
