From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mangayomi: remove useless xdg-user-dirs
Date: Sun, 08 Dec 2024 11:18:46 +0000
Message-ID: <363174.patch.82108e2d6be8@nixpkgs.nixlore.dev>
In-Reply-To: <363174@nixpkgs.nixlore.dev>
References: <363174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363174/commits/82108e2d6be88465643bf3db968b0d4381aa758a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 3491375298e3..7682422e031c 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -35,7 +35,6 @@
   libvdpau,
   rustPlatform,
   stdenv,
-  xdg-user-dirs,
   zenity,
   copyDesktopItems,
   makeDesktopItem,
@@ -161,7 +160,6 @@ flutter324.buildFlutterApplication {
     --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib" \
     --prefix PATH : "${
       lib.makeBinPath [
-        xdg-user-dirs
         zenity
       ]
     }"
