From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nginx_module_subs=5Ffilter:_b8a71eacc7f986ba091282a?= =?utf-8?q?b8b1bbbc6ae1807e0_=E2=86=92_e12e965ac1837ca709709f9a26f572a54d8?= =?utf-8?q?3430e?=
Date: Thu, 28 Nov 2024 17:50:01 +0000
Message-ID: <359905.patch.051750b19c49@nixpkgs.nixlore.dev>
In-Reply-To: <359905@nixpkgs.nixlore.dev>
References: <359905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359905/commits/051750b19c49078c8813f135813751f710e0ca20
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issues with newer PCRE
---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 3a29bd72b44e..449e1cc660e4 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -853,8 +853,8 @@ let self = {
       name = "subsFilter";
       owner = "yaoweibin";
       repo = "ngx_http_substitutions_filter_module";
-      rev = "b8a71eacc7f986ba091282ab8b1bbbc6ae1807e0";
-      sha256 = "027jxzx66q9a6ycn47imjh40xmnqr0z423lz0ds3w4rf1c2x130f";
+      rev = "e12e965ac1837ca709709f9a26f572a54d83430e";
+      sha256 = "sha256-3sWgue6QZYwK69XSi9q8r3WYGVyMCIgfqqLvPBHqJKU=";
     };
 
     meta = with lib; {
