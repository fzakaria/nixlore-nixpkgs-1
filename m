From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nzportable: remove unused plugins
Date: Tue, 19 Nov 2024 08:50:04 +0000
Message-ID: <357199.patch.2a0495b8209f@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/2a0495b8209f193b92de5c222f8fc105136da5db
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing plugins not only reduces dependencies but also silences some errors from
FTEQW on first launch.
---
 pkgs/by-name/nz/nzportable/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/nz/nzportable/package.nix b/pkgs/by-name/nz/nzportable/package.nix
index cd705820c8ba..d34988694dd2 100644
--- a/pkgs/by-name/nz/nzportable/package.nix
+++ b/pkgs/by-name/nz/nzportable/package.nix
@@ -131,6 +131,18 @@ stdenv.mkDerivation (finalAttrs: {
       "FTE_TOOL_IMAGE"
       "FTE_TOOL_QTV"
       "FTE_TOOL_MASTER"
+      "FTE_TOOL_QCC"
+      "FTE_TOOL_HTTPSV"
+      "FTE_MENU_SYS"
+      "FTE_CSADDON"
+      "FTE_PLUG_QUAKE3"
+      "FTE_PLUG_COD"
+      "FTE_PLUG_QI"
+      "FTE_PLUG_EZHUD"
+      "FTE_PLUG_IRC"
+      "FTE_PLUG_HL2"
+      "FTE_PLUG_MODELS"
+      "FTE_PLUG_XMPP"
     ];
 
   desktopItems = [
