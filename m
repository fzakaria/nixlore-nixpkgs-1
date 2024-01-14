From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] remove antu-icon-theme and kuyen-icon-theme from all-packages.nix
Date: Sun, 14 Jan 2024 06:28:28 +0000
Message-ID: <280874.patch.02f487b9f689@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/02f487b9f6894bb6d151ba693960c16f2531a62a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8141088f9fc..02730ae63352 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29028,8 +29028,6 @@ with pkgs;
 
   ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
 
-  antu-icon-theme = callPackage ../data/icons/antu-icon-theme { };
-
   arc-icon-theme = callPackage ../data/icons/arc-icon-theme { };
 
   arc-kde-theme = callPackage ../data/themes/arc-kde { };
@@ -29466,8 +29464,6 @@ with pkgs;
 
   kreative-square-fonts = callPackage ../data/fonts/kreative-square-fonts { };
 
-  kuyen-icon-theme = callPackage ../data/icons/kuyen-icon-theme { };
-
   la-capitaine-icon-theme = callPackage ../data/icons/la-capitaine-icon-theme {
     inherit (plasma5Packages) breeze-icons;
     inherit (pantheon) elementary-icon-theme;
