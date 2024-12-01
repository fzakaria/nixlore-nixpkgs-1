From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-tweaks-gtk: 0-unstable-2024-10-20 -> 0-unstable-2024-11-25
Date: Sun, 01 Dec 2024 15:42:43 +0000
Message-ID: <360794.patch.a33d5124aab9@nixpkgs.nixlore.dev>
In-Reply-To: <360794@nixpkgs.nixlore.dev>
References: <360794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360794/commits/a33d5124aab9be27833d73401d28738865c42cd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-tweaks-gtk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-tweaks-gtk/package.nix b/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
index f62013c98a58..efa4fc56fe66 100644
--- a/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-tweaks-gtk";
-  version = "0-unstable-2024-10-20";
+  version = "0-unstable-2024-11-25";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-tweaks-gtk";
-    rev = "c3f83aabb6dca20fd3c2304db15da2e68d027d3e";
-    hash = "sha256-1gzo9KMDHg5ZFMo5CpP36A5tomr2DFoU8UEwx7ik5F8=";
+    rev = "2613cd87e148b74d57dcda590b6de534fd86f4ac";
+    hash = "sha256-IBHQ47gCkX2pRfq39PmAas+JThdjU/WDqY3G69o7Tc4=";
   };
 
   nativeBuildInputs = [
