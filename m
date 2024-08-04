From: "bsendpacket" <162042406+bsendpacket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove commented resizing code
Date: Sun, 04 Aug 2024 14:23:35 +0000
Message-ID: <332253.patch.043107f7446e@nixpkgs.nixlore.dev>
In-Reply-To: <332253@nixpkgs.nixlore.dev>
References: <332253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332253/commits/043107f7446e1337ade837d150004ea1fb7ea673
X-GitHub-Login: bsendpacket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jadx/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/security/jadx/default.nix b/pkgs/tools/security/jadx/default.nix
index 98ef580a945b..73a708b6a0f8 100644
--- a/pkgs/tools/security/jadx/default.nix
+++ b/pkgs/tools/security/jadx/default.nix
@@ -69,11 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # for size in 64 128 256; do
-  #   mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-  #   convert -resize "$size"x"$size" jadx-gui/src/main/resources/logos/jadx-logo.png $out/share/icons/hicolor/"$size"x"$size"/apps/jadx.png
-  # done
-
   desktopItems = [
     (makeDesktopItem {
       name = "jadx";
