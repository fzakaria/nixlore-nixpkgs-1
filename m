From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freshrss: remove unimplemented 'none' webserver option
Date: Sat, 01 Feb 2025 23:34:51 +0000
Message-ID: <378689.patch.bab9e7743c7f@nixpkgs.nixlore.dev>
In-Reply-To: <378689@nixpkgs.nixlore.dev>
References: <378689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378689/commits/bab9e7743c7fde5c13aab9af0d6c0418af665373
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/freshrss.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index a1aae7e31844..e9b0d00bf64f 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -131,7 +131,7 @@ in
     };
 
     webserver = mkOption {
-      type = types.enum [ "nginx" "caddy" "none"];
+      type = types.enum [ "nginx" "caddy" ];
       default = "nginx";
       description = ''
         Whether to use nginx or caddy for virtual host management.
