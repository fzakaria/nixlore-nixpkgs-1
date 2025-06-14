From: "deng232" <78670850+deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] Update nixos/modules/services/networking/proxy-ns.nix
Date: Sat, 14 Jun 2025 02:01:15 +0000
Message-ID: <416571.patch.6bb14e4ef051@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/6bb14e4ef0514187ffdff806e75fda312b2d8b5c
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 nixos/modules/services/networking/proxy-ns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index abf17aa4c8f2..c2d41011f71a 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -15,7 +15,7 @@ in
 {
   options.services.proxy-ns = {
     enable = lib.mkEnableOption "proxy-ns";
-    config = lib.mkOption {
+    settings = lib.mkOption {
       type = (with lib.types; nullOr (attrsOf unspecified));
       description = "";
       example = {
