From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebox: update URLs in documentation
Date: Fri, 06 Sep 2024 06:45:12 +0000
Message-ID: <340001.patch.7887bf19650d@nixpkgs.nixlore.dev>
In-Reply-To: <340001@nixpkgs.nixlore.dev>
References: <340001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340001/commits/7887bf19650d4607b0ea55cad6e9147266bdb40e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hay-kot/homebox was archived on 2024-06-12 and we use
the https://github.com/sysadminsmedia/homebox fork since the beginning,
in commit 4be8e799dba7abfbfa902bf90ad5dab4c9f203f5
("homebox: init at 0.13.0").

Update the documentation to be in sync with the source we build from.
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 +-
 nixos/modules/services/web-apps/homebox.nix       | 2 +-
 pkgs/by-name/ho/homebox/package.nix               | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 1720dfea3525..1d1d38542734 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -71,7 +71,7 @@
 
 - [Immersed VR](https://immersed.com/), a closed-source coworking platform. Available as [programs.immersed-vr](#opt-programs.immersed-vr.enable).
 
-- [HomeBox](https://github.com/hay-kot/homebox/): the inventory and organization system built for the Home User. Available as [services.homebox](#opt-services.homebox.enable).
+- [HomeBox](https://github.com/sysadminsmedia/homebox): the inventory and organization system built for the Home User. Available as [services.homebox](#opt-services.homebox.enable).
 
 - [Renovate](https://github.com/renovatebot/renovate), a dependency updating tool for various git forges and language ecosystems. Available as [services.renovate](#opt-services.renovate.enable).
 
diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index ab5a927f6191..9b72a45e7d34 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -28,7 +28,7 @@ in
       '';
       description = ''
         The homebox configuration as Environment variables. For definitions and available options see the upstream
-        [documentation](https://hay-kot.github.io/homebox/quick-start/#env-variables-configuration).
+        [documentation](https://homebox.software/en/quick-start.html#env-variables-configuration).
       '';
     };
   };
diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index 74a7309df9d1..2745805fbc6e 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -74,7 +74,7 @@ buildGoModule {
 
   meta = {
     mainProgram = "api";
-    homepage = "https://hay-kot.github.io/homebox/";
+    homepage = "https://homebox.software/";
     description = "Inventory and organization system built for the Home User";
     maintainers = with lib.maintainers; [ patrickdag ];
     license = lib.licenses.agpl3Only;
