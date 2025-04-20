From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/telepathy: drop removed logger package
Date: Sun, 20 Apr 2025 12:54:07 +0000
Message-ID: <400329.patch.372786f83206@nixpkgs.nixlore.dev>
In-Reply-To: <400329@nixpkgs.nixlore.dev>
References: <400329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400329/commits/372786f83206ab06dde305e832e708f56c58cea4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/telepathy.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/desktops/telepathy.nix b/nixos/modules/services/desktops/telepathy.nix
index d4aac1aa0c26..cfab2c3a413f 100644
--- a/nixos/modules/services/desktops/telepathy.nix
+++ b/nixos/modules/services/desktops/telepathy.nix
@@ -41,7 +41,6 @@
     # Enable runtime optional telepathy in gnome-shell
     services.xserver.desktopManager.gnome.sessionPath = with pkgs; [
       telepathy-glib
-      telepathy-logger
     ];
   };
 
