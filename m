From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] nixos/gnome: Replace cheese with snapshot
Date: Tue, 21 Nov 2023 19:50:07 +0000
Message-ID: <269032.patch.14fb201c7ca9@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/14fb201c7ca9866ea9fd5bf953cb077191ce48ce
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-build-meta/-/commit/f2b0abe3880187a93cce60025be4089f43c84c68

Acked-by: Jan Tojnar <jtojnar@gmail.com>
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 12bdd9333377..eeec6a50c4e0 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -469,7 +469,6 @@ in
         utils.removePackagesByName
           ([
             baobab
-            cheese
             eog
             epiphany
             pkgs.gnome-text-editor
@@ -489,6 +488,7 @@ in
             nautilus
             pkgs.gnome-connections
             simple-scan
+            pkgs.snapshot
             totem
             yelp
           ] ++ lib.optionals config.services.flatpak.enable [
