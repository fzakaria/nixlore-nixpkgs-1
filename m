From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] goocanvas3: add pandapip1 to maintainers
Date: Fri, 17 Jan 2025 01:57:14 +0000
Message-ID: <374429.patch.97edf1bc73c4@nixpkgs.nixlore.dev>
In-Reply-To: <374429@nixpkgs.nixlore.dev>
References: <374429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374429/commits/97edf1bc73c41ee6840d88b5a2ac285c63294956
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
