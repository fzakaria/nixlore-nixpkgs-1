From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lightdm-mobile-greeter,zecwallet-lite}: remove colinsane from maintainers
Date: Sat, 08 Mar 2025 08:17:27 +0000
Message-ID: <388150.patch.95619088aea1@nixpkgs.nixlore.dev>
In-Reply-To: <388150@nixpkgs.nixlore.dev>
References: <388150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388150/commits/95619088aea151361633948ff73dafc08ad1da27
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have not used either package for over a year, and lack both the time
and infrastructure to maintain them.
---
 pkgs/by-name/li/lightdm-mobile-greeter/package.nix | 2 +-
 pkgs/by-name/ze/zecwallet-lite/package.nix         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lightdm-mobile-greeter/package.nix b/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
index 281d85f004db..51a917c47e0b 100644
--- a/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Simple log in screen for use on touch screens";
     homepage = "https://git.raatty.club/raatty/lightdm-mobile-greeter";
-    maintainers = with maintainers; [ colinsane ];
+    maintainers = [ ];
     platforms = platforms.linux;
     license = licenses.mit;
     mainProgram = "lightdm-mobile-greeter";
diff --git a/pkgs/by-name/ze/zecwallet-lite/package.nix b/pkgs/by-name/ze/zecwallet-lite/package.nix
index 28b1b5085d2b..411e52b42c34 100644
--- a/pkgs/by-name/ze/zecwallet-lite/package.nix
+++ b/pkgs/by-name/ze/zecwallet-lite/package.nix
@@ -28,7 +28,7 @@ appimageTools.wrapType2 rec {
     description = "Fully featured shielded wallet for Zcash";
     homepage = "https://www.zecwallet.co/";
     license = licenses.mit;
-    maintainers = with maintainers; [ colinsane ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "zecwallet-lite";
   };
