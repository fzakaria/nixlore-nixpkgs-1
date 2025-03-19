From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] budgie-gsettings-overrides: Remove duplicated edge-tiling override
Date: Wed, 19 Mar 2025 18:13:18 +0000
Message-ID: <391343.patch.fb0fe514bf77@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/fb0fe514bf774f953a12ba4902ab1bd7c752b64b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already overridden in 20_solus-project.budgie.wm.gschema.override,
which will be copied here.
---
 pkgs/by-name/bu/budgie-gsettings-overrides/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
index 02bd605ee3cf..ca3def9789ff 100644
--- a/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
+++ b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
@@ -35,9 +35,6 @@ let
     [org.gnome.desktop.wm.preferences:Budgie]
     titlebar-font="Noto Sans Bold 10"
 
-    [org.gnome.mutter:Budgie]
-    edge-tiling=true
-
     [com.solus-project.budgie-menu:Budgie]
     use-default-menu-icon=true
 
