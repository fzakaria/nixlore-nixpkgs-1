From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/openrazer: remove leftover `lib.mdDoc`
Date: Tue, 12 Dec 2023 13:45:25 +0000
Message-ID: <273761.patch.e4af581d2f09@nixpkgs.nixlore.dev>
In-Reply-To: <273761@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761/commits/e4af581d2f0939d24f0079e598d93d282010ac40
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/openrazer.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
index c2198b2e666e..5ba6abfdb3d7 100644
--- a/nixos/modules/hardware/openrazer.nix
+++ b/nixos/modules/hardware/openrazer.nix
@@ -89,7 +89,7 @@ in
       };
 
       batteryNotifier = mkOption {
-        description = lib.mdDoc ''
+        description = ''
           Settings for device battery notifications.
         '';
         default = {};
@@ -98,14 +98,14 @@ in
             enable = mkOption {
               type = types.bool;
               default = true;
-              description = lib.mdDoc ''
+              description = ''
                 Mouse battery notifier.
               '';
             };
             frequency = mkOption {
               type = types.int;
               default = 600;
-              description = lib.mdDoc ''
+              description = ''
                 How often battery notifications should be shown (in seconds).
                 A value of 0 disables notifications.
               '';
@@ -114,7 +114,7 @@ in
             percentage = mkOption {
               type = types.int;
               default = 33;
-              description = lib.mdDoc ''
+              description = ''
                 At what battery percentage the device should reach before
                 sending notifications.
               '';
