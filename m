From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/openrazer: remove extra new lines from defaultText
Date: Sat, 29 Mar 2025 12:06:51 +0000
Message-ID: <394300.patch.31ee0ef9843e@nixpkgs.nixlore.dev>
In-Reply-To: <394300@nixpkgs.nixlore.dev>
References: <394300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394300/commits/31ee0ef9843e636f27abfc2560c8b6f97f99860d
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/openrazer.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
index 6eb174db93f3..88c23a527e0e 100644
--- a/nixos/modules/hardware/openrazer.nix
+++ b/nixos/modules/hardware/openrazer.nix
@@ -137,9 +137,7 @@ in
       packages = {
         kernel = lib.mkPackageOption pkgs "openrazer kernel" { } // {
           default = config.boot.kernelPackages.openrazer;
-          defaultText = lib.literalExpression ''
-            config.boot.kernelPackages.openrazer
-          '';
+          defaultText = lib.literalExpression "config.boot.kernelPackages.openrazer";
         };
         daemon = lib.mkPackageOption pkgs [ "python3Packages" "openrazer-daemon" ] { };
       };
