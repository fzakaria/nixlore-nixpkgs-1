From: "wrocket" <152736998+wrocketdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fix all-packages.nix
Date: Sat, 10 Aug 2024 23:10:42 +0000
Message-ID: <333794.patch.2dcf0cb718d1@nixpkgs.nixlore.dev>
In-Reply-To: <333794@nixpkgs.nixlore.dev>
References: <333794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333794/commits/2dcf0cb718d1895e8717aa15c8ec3f3c36b48c40
X-GitHub-Login: wrocketdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0192ad94b9b1..014f3e9f4610 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27554,7 +27554,7 @@ with pkgs;
 
   adi1090x-plymouth-themes = callPackage ../data/themes/adi1090x-plymouth-themes { };
 
-  pedro-raccoon-plymouth = callPackage ../data/themes/pedro-raccoon-plymouth { };
+  pedro-raccoon-plymouth = callPackage ../by-name/pe/pedro-raccoon-plymouth/package.nix { };
 
   adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
 
