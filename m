From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/66] nixos/asusd: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:34 +0000
Message-ID: <381524.patch.a21def1361f8@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/a21def1361f86fc0be4444c6cccbcf625ee8010e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/asusd.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
index 07b39bce64f4..fccb0c04a5d7 100644
--- a/nixos/modules/services/hardware/asusd.nix
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -64,7 +64,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/anime.ron.
-            See https://asus-linux.org/asusctl/#anime-control.
+            See <https://asus-linux.org/asusctl/#anime-control>.
           '';
         };
 
@@ -73,7 +73,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/asusd.ron.
-            See https://asus-linux.org/asusctl/.
+            See <https://asus-linux.org/asusctl/>.
           '';
         };
 
@@ -82,7 +82,7 @@ in
           default = { };
           description = ''
             The content of /etc/asusd/aura_<name>.ron.
-            See https://asus-linux.org/asusctl/#led-keyboard-control.
+            See <https://asus-linux.org/asusctl/#led-keyboard-control>.
           '';
         };
 
@@ -91,7 +91,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/profile.ron.
-            See https://asus-linux.org/asusctl/#profiles.
+            See <https://asus-linux.org/asusctl/#profiles>.
           '';
         };
 
@@ -100,7 +100,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/fan_curves.ron.
-            See https://asus-linux.org/asusctl/#fan-curves.
+            See <https://asus-linux.org/asusctl/#fan-curves>.
           '';
         };
 
@@ -109,7 +109,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/asusd-user-ledmodes.ron.
-            See https://asus-linux.org/asusctl/#led-keyboard-control.
+            See <https://asus-linux.org/asusctl/#led-keyboard-control>.
           '';
         };
       };
