From: "AnnaGraphic" <p4nd4@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bluetooth: reference bluez doc in descriptions
Date: Fri, 01 Nov 2024 19:56:41 +0000
Message-ID: <352965.patch.0d0690dc79bd@nixpkgs.nixlore.dev>
In-Reply-To: <352965@nixpkgs.nixlore.dev>
References: <352965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352965/commits/0d0690dc79bd71174cd834a09643624ff3578321
X-GitHub-Login: AnnaGraphic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/bluetooth.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index a73cc970576a..741abfba30b6 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -62,7 +62,10 @@ in
             ControllerMode = "bredr";
           };
         };
-        description = "Set configuration for system-wide bluetooth (/etc/bluetooth/main.conf).";
+        description = ''
+          Set configuration for system-wide bluetooth (/etc/bluetooth/main.conf).
+          See <https://github.com/bluez/bluez/blob/master/src/main.conf> for full list of options.
+        '';
       };
 
       input = mkOption {
@@ -74,7 +77,10 @@ in
             ClassicBondedOnly = true;
           };
         };
-        description = "Set configuration for the input service (/etc/bluetooth/input.conf).";
+        description = ''
+          Set configuration for the input service (/etc/bluetooth/input.conf).
+          See <https://github.com/bluez/bluez/blob/master/profiles/input/input.conf> for full list of options.
+        '';
       };
 
       network = mkOption {
@@ -85,7 +91,10 @@ in
             DisableSecurity = true;
           };
         };
-        description = "Set configuration for the network service (/etc/bluetooth/network.conf).";
+        description = ''
+          Set configuration for the network service (/etc/bluetooth/network.conf).
+          See <https://github.com/bluez/bluez/blob/master/profiles/network/network.conf> for full list of options.
+        '';
       };
     };
   };
