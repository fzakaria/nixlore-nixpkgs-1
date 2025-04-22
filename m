From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] goocanvas3: add pandapip1 to maintainers
Date: Tue, 22 Apr 2025 07:28:33 +0000
Message-ID: <400758.patch.c2bf4000f2b8@nixpkgs.nixlore.dev>
In-Reply-To: <400758@nixpkgs.nixlore.dev>
References: <400758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400758/commits/c2bf4000f2b8b84612dbe04e6e290f8eddfa4555
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97edf1bc73c41ee6840d88b5a2ac285c63294956)
---
 pkgs/development/libraries/goocanvas/3.x.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/goocanvas/3.x.nix b/pkgs/development/libraries/goocanvas/3.x.nix
index 0e316b874cb8..9414d48662dc 100644
--- a/pkgs/development/libraries/goocanvas/3.x.nix
+++ b/pkgs/development/libraries/goocanvas/3.x.nix
@@ -69,7 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Canvas widget for GTK based on the the Cairo 2D library";
     homepage = "https://gitlab.gnome.org/Archive/goocanvas";
     license = lib.licenses.lgpl2; # https://gitlab.gnome.org/GNOME/goocanvas/-/issues/12
-    maintainers = with lib.maintainers; [ bobby285271 ];
+    maintainers = with lib.maintainers; [
+      bobby285271
+      pandapip1
+    ];
     platforms = lib.platforms.unix;
   };
 })
