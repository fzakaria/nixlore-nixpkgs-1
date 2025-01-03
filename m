From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-tweaks-gtk: 0-unstable-2024-11-25 -> 0-unstable-2025-01-03
Date: Fri, 03 Jan 2025 11:27:55 +0000
Message-ID: <370564.patch.6eb221a1024d@nixpkgs.nixlore.dev>
In-Reply-To: <370564@nixpkgs.nixlore.dev>
References: <370564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370564/commits/6eb221a1024d1e0fff6bf7c9034d808c59900623
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-tweaks-gtk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-tweaks-gtk/package.nix b/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
index 4e2a12249449..39b9e2b8a95d 100644
--- a/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-tweaks-gtk";
-  version = "0-unstable-2024-11-25";
+  version = "0-unstable-2025-01-03";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-tweaks-gtk";
-    rev = "2613cd87e148b74d57dcda590b6de534fd86f4ac";
-    hash = "sha256-IBHQ47gCkX2pRfq39PmAas+JThdjU/WDqY3G69o7Tc4=";
+    rev = "ac8623a24d7490bbdbe7850adc8d242c1aca92fe";
+    hash = "sha256-yAH+iq/YtUOnrS0ydxz0gQuGXue6zQWfpx3FIAUYEDA=";
   };
 
   nativeBuildInputs = [
