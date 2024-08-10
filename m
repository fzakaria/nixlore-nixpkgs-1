From: "wrocket" <152736998+wrocketdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Remove unnecessary line
Date: Sat, 10 Aug 2024 23:10:43 +0000
Message-ID: <333794.patch.ac6b34ee0bcf@nixpkgs.nixlore.dev>
In-Reply-To: <333794@nixpkgs.nixlore.dev>
References: <333794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333794/commits/ac6b34ee0bcf37b567ed9da85a9fe22f0464427b
X-GitHub-Login: wrocketdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 014f3e9f4610..f7ebe9d7b5c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27554,8 +27554,6 @@ with pkgs;
 
   adi1090x-plymouth-themes = callPackage ../data/themes/adi1090x-plymouth-themes { };
 
-  pedro-raccoon-plymouth = callPackage ../by-name/pe/pedro-raccoon-plymouth/package.nix { };
-
   adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
 
   adwaita-qt6 = qt6Packages.callPackage ../data/themes/adwaita-qt {
