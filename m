From: "Luis Herr" <78873853+AmphoMoronal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update arduino-ide
Date: Thu, 22 Feb 2024 16:54:51 +0000
Message-ID: <290667.patch.05fb1d0f635a@nixpkgs.nixlore.dev>
In-Reply-To: <290667@nixpkgs.nixlore.dev>
References: <290667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290667/commits/05fb1d0f635af82df50bf44068e3bd9f9a7b5257
X-GitHub-Login: herrluisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-ide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index bcc947c1530c..117c0e019f9e 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -5,7 +5,7 @@
 
 let
   pname = "arduino-ide";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/arduino/arduino-ide/releases/download/${version}/arduino-ide_${version}_Linux_64bit.AppImage";
