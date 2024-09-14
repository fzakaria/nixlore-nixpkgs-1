From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/noXlibs: set meta.maintainers
Date: Sat, 14 Sep 2024 20:05:16 +0000
Message-ID: <341909.patch.edfc00ae07d8@nixpkgs.nixlore.dev>
In-Reply-To: <341909@nixpkgs.nixlore.dev>
References: <341909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341909/commits/edfc00ae07d82dcd8c10bf76ee2b8c3fbfd9f60b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/none-graphic-overlay.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/none-graphic-overlay.nix b/nixos/modules/config/none-graphic-overlay.nix
index 8e729da5e7d8..d1dd5f181242 100644
--- a/nixos/modules/config/none-graphic-overlay.nix
+++ b/nixos/modules/config/none-graphic-overlay.nix
@@ -1,6 +1,8 @@
 { config, lib, ... }:
 
 {
+  meta.maintainers = [ lib.maintainers.SuperSandro2000 ];
+
   options = {
     environment.disableGraphicsPackages = lib.mkOption {
       type = lib.types.bool;
