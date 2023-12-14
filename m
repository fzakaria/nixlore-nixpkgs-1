From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyprland-autoname-workspaces: 1.1.11 -> 1.1.12
Date: Thu, 14 Dec 2023 02:23:29 +0000
Message-ID: <274122.patch.72c9f0050251@nixpkgs.nixlore.dev>
In-Reply-To: <274122@nixpkgs.nixlore.dev>
References: <274122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274122/commits/72c9f0050251b08bba624b04feca34eb3f330482
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
index 0798aadf2f7a..6e8703c1ea5e 100644
--- a/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
+++ b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "hyprland-autoname-workspaces";
-  version = "1.1.11";
+  version = "1.1.12";
 
   src = fetchFromGitHub {
     owner = "hyprland-community";
     repo = "hyprland-autoname-workspaces";
     rev = version;
-    hash = "sha256-x9MXp2MZtrnVI3W+6xo34uUHuRnpVeXS+3vbyti1p24=";
+    hash = "sha256-xpbOgdthHThx772ay2hIH0OJaFA+8qVQW0recSuFPrU=";
   };
 
-  cargoHash = "sha256-mSUtFZvq5+rumefJ6I9C6YzRzu64oJ/bTwaa+rrFlL4=";
+  cargoHash = "sha256-ImQIewPFsKZ+9Q5KoV9DL9K1ZWRR1cd6I81Ri/fAqak=";
 
   meta = with lib; {
     description = "Automatically rename workspaces with icons of started applications";
