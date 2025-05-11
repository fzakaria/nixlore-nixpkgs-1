From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.rtl8821au: fix meta.homepage
Date: Sun, 11 May 2025 17:02:40 +0000
Message-ID: <406222.patch.22966fa88918@nixpkgs.nixlore.dev>
In-Reply-To: <406222@nixpkgs.nixlore.dev>
References: <406222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406222/commits/22966fa889182eae71feb5dbbaafcc1ae8d8b080
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
