From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] pixelflasher: mark pyinstaller as build dependency
Date: Tue, 20 Aug 2024 23:06:36 +0000
Message-ID: <336191.patch.0fb10b1384b2@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/0fb10b1384b2fb59c2264aa655ad7ef8d29802a6
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index a077de0d353d..3532bae73ea7 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     copyDesktopItems
+    python3.pkgs.pyinstaller
     wrapGAppsHook3
   ];
 
@@ -44,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     platformdirs
     protobuf
     psutil
-    pyinstaller
     pyperclip
     requests
     rsa
