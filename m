From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] nixos/gnome: Replace eog with loupe
Date: Tue, 21 Nov 2023 19:50:19 +0000
Message-ID: <269032.patch.511d45714287@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/511d4571428704b92c6f24ec6c1704e0aa7ee2de
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-build-meta/-/commit/ad3b4ca520114fc221bed379739a356aecd555d5

Acked-by: Jan Tojnar <jtojnar@gmail.com>
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index eeec6a50c4e0..04dcfac6a6b9 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -469,7 +469,6 @@ in
         utils.removePackagesByName
           ([
             baobab
-            eog
             epiphany
             pkgs.gnome-text-editor
             gnome-calculator
@@ -485,6 +484,7 @@ in
             pkgs.gnome-photos
             gnome-system-monitor
             gnome-weather
+            pkgs.loupe
             nautilus
             pkgs.gnome-connections
             simple-scan
