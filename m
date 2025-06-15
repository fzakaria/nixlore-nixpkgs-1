From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] barebox: 2020.12.0 -> 2026.06.1
Date: Sun, 15 Jun 2025 15:20:36 +0000
Message-ID: <416994.patch.9a1884d63280@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994/commits/9a1884d63280dbe1a0b281c74b341a49e1c14ad3
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add the rk-usb-loader tool to the files that are installed.

Signed-off-by: Rouven Czerwinski <rouven@czerwinskis.de>
---
 pkgs/misc/barebox/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
index f6bb7caa15f1..652d2f67a738 100644
--- a/pkgs/misc/barebox/default.nix
+++ b/pkgs/misc/barebox/default.nix
@@ -24,11 +24,11 @@ let
     stdenv.mkDerivation rec {
       pname = "barebox-${defconfig}";
 
-      version = "2020.12.0";
+      version = "2026.06.1";
 
       src = fetchurl {
         url = "https://www.barebox.org/download/barebox-${version}.tar.bz2";
-        sha256 = "06vsd95ihaa2nywpqy6k0c7xwk2pzws4yvbp328yd2pfiigachrv";
+        sha256 = "sha256-h1KzdSgZ7EqvhIodBt8FJCpklUUl+xW2zwezw91+vX8=";
       };
 
       postPatch = ''
@@ -100,6 +100,7 @@ in
       "scripts/omap4_usbboot"
       "scripts/omap3-usb-loader"
       "scripts/kwboot"
+      "scripts/rk-usb-loader"
     ];
   };
 }
