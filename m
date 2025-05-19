From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.rtl8821au: fix meta.homepage
Date: Mon, 19 May 2025 07:27:11 +0000
Message-ID: <408630.patch.78703380397b@nixpkgs.nixlore.dev>
In-Reply-To: <408630@nixpkgs.nixlore.dev>
References: <408630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408630/commits/78703380397ba4fa8f1328ce2c3c793d34fa5023
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22966fa889182eae71feb5dbbaafcc1ae8d8b080)
---
 pkgs/os-specific/linux/rtl8821au/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8821au/default.nix b/pkgs/os-specific/linux/rtl8821au/default.nix
index 092663d7a5a1..99864ce11fc0 100644
--- a/pkgs/os-specific/linux/rtl8821au/default.nix
+++ b/pkgs/os-specific/linux/rtl8821au/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "rtl8821AU and rtl8812AU chipset driver with firmware";
-    homepage = "https://github.com/morrownr/8821au";
+    homepage = "https://github.com/morrownr/8821au-20210708";
     license = licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = with maintainers; [ plchldr ];
