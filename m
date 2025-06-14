From: "deng232" <78670850+deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] Update nixos/modules/services/networking/proxy-ns.nix
Date: Sat, 14 Jun 2025 02:01:17 +0000
Message-ID: <416571.patch.cb9a1c479f3e@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/cb9a1c479f3e05bda7f2d24ecfb4bedff616a1fd
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 nixos/modules/services/networking/proxy-ns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index c2d41011f71a..e4d19a59846a 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -16,7 +16,7 @@ in
   options.services.proxy-ns = {
     enable = lib.mkEnableOption "proxy-ns";
     settings = lib.mkOption {
-      type = (with lib.types; nullOr (attrsOf unspecified));
+      type = configFormat.type;
       description = "";
       example = {
         tun_name = "default";
