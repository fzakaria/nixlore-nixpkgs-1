From: "Glib Shpychka" <23005347+gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove range validation for numerical options
Date: Sat, 22 Feb 2025 19:19:55 +0000
Message-ID: <384315.patch.005a822cc75e@nixpkgs.nixlore.dev>
In-Reply-To: <384315@nixpkgs.nixlore.dev>
References: <384315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384315/commits/005a822cc75e6038b0f2c370035e18e39de1635a
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/wyoming/piper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index 2ef64c878239..b4029eb631f2 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -70,7 +70,7 @@ in
               };
 
               noiseScale = mkOption {
-                type = numbers.between 0.0 1.0;
+                type = float;
                 default = 0.667;
                 description = ''
                   Generator noise value.
@@ -79,7 +79,7 @@ in
               };
 
               noiseWidth = mkOption {
-                type = numbers.between 0.0 1.0;
+                type = float;
                 default = 0.333;
                 description = ''
                   Phoneme width noise value.
@@ -88,7 +88,7 @@ in
               };
 
               lengthScale = mkOption {
-                type = numbers.between 0.0 1.0;
+                type = float;
                 default = 1.0;
                 description = ''
                   Phoneme length value.
