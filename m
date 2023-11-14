From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] improve documentation of new options
Date: Tue, 14 Nov 2023 13:01:06 +0000
Message-ID: <267445.patch.decdfde0114b@nixpkgs.nixlore.dev>
In-Reply-To: <267445@nixpkgs.nixlore.dev>
References: <267445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267445/commits/decdfde0114b12928cf1791836524cff49a60780
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index c72282d78c81..e6c4522d5d1d 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -124,6 +124,13 @@ in
           startup.
 
           This option should be used for credentials.
+
+          For example a settings file could contain:
+          ```json
+          {
+            "game-password": "hunter1"
+          }
+          ```
         '';
       };
       stateDirName = mkOption {
@@ -198,7 +205,7 @@ in
         description = lib.mdDoc ''
           Your factorio.com login credentials. Required for games with visibility public.
 
-          This option is unsecure. Use extraSettingsFile instead.
+          This option is insecure. Use extraSettingsFile instead.
         '';
       };
       package = mkOption {
@@ -216,7 +223,7 @@ in
         description = lib.mdDoc ''
           Your factorio.com login credentials. Required for games with visibility public.
 
-          This option is unsecure. Use extraSettingsFile instead.
+          This option is insecure. Use extraSettingsFile instead.
         '';
       };
       token = mkOption {
@@ -232,7 +239,7 @@ in
         description = lib.mdDoc ''
           Game password.
 
-          This option is unsecure. Use extraSettingsFile instead.
+          This option is insecure. Use extraSettingsFile instead.
         '';
       };
       requireUserVerification = mkOption {
