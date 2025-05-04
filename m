From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lk-jwt-service: Fix docs issues
Date: Sun, 04 May 2025 01:55:31 +0000
Message-ID: <404032.patch.7b26bcd2d93a@nixpkgs.nixlore.dev>
In-Reply-To: <404032@nixpkgs.nixlore.dev>
References: <404032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404032/commits/7b26bcd2d93a29a322372321f62694b64f60ddb9
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/lk-jwt-service.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
index 9092b68a58bf..2be1fe806d5c 100644
--- a/nixos/modules/services/matrix/lk-jwt-service.nix
+++ b/nixos/modules/services/matrix/lk-jwt-service.nix
@@ -10,7 +10,7 @@ in
 {
   meta.maintainers = [ lib.maintainers.quadradical ];
   options.services.lk-jwt-service = {
-    enable = lib.mkEnableOption "Enable lk-jwt-service";
+    enable = lib.mkEnableOption "lk-jwt-service";
     package = lib.mkPackageOption pkgs "lk-jwt-service" { };
 
     livekitUrl = lib.mkOption {
@@ -28,9 +28,7 @@ in
         Path to a file containing the credential mapping (`<keyname>: <secret>`) to access LiveKit.
 
         Example:
-        ```
-          lk-jwt-service: f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE
-        ```
+        `lk-jwt-service: f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE`
 
         For more information, see <https://github.com/element-hq/lk-jwt-service#configuration>.
       '';
