From: =?utf-8?q?Sebasti=C3=A1n_Zaffarano?= <sebas@zaffarano.com.ar>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_bluez:_5.75_=E2=86=92_5.76?=
Date: Mon, 24 Jun 2024 08:09:01 +0000
Message-ID: <322127.patch.2d53d43c1cf3@nixpkgs.nixlore.dev>
In-Reply-To: <322127@nixpkgs.nixlore.dev>
References: <322127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322127/commits/2d53d43c1cf3da318c15caa14290f6cb04352063
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 454d677d907f..09e36c8dd027 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez";
-  version = "5.75";
+  version = "5.76";
 
   src = fetchurl {
     url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
-    hash = "sha256-mIyzxFUfbjpmdwilePXKn5P8iWUI+Y8IcJvk+KsDPC8=";
+    hash = "sha256-VeLGRZCa2C2DPELOhewgQ04O8AcJQbHqtz+s3SQLvWM=";
   };
 
   patches =
