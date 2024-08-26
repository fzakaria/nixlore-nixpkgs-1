From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nginxModules.develkit: 0.3.1 -> 0.3.3
Date: Mon, 26 Aug 2024 04:08:33 +0000
Message-ID: <337388.patch.bbd0a867c2d8@nixpkgs.nixlore.dev>
In-Reply-To: <337388@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388/commits/bbd0a867c2d81946910776054841bf11d0dd6210
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vision5/ngx_devel_kit/releases/tag/v0.3.2
https://github.com/vision5/ngx_devel_kit/releases/tag/v0.3.3
---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 2be9b5f707b0..f68d6b880db3 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -218,8 +218,8 @@ let self = {
       name = "develkit";
       owner = "vision5";
       repo = "ngx_devel_kit";
-      rev = "v0.3.1";
-      sha256 = "1c5zfpvm0hrd9lp8rasmw79dnr2aabh0i6y11wzb783bp8m3p2sq";
+      rev = "v0.3.3";
+      hash= "sha256-/RQUVHwIdNqm3UemQ/oNs2ksg8beziA4Pxejd5Yg0Pg=";
     };
 
     meta = with lib; {
