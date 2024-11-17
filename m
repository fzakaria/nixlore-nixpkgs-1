From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: fix typo in doc of package option
Date: Sun, 17 Nov 2024 20:26:11 +0000
Message-ID: <356799.patch.b860afe147e1@nixpkgs.nixlore.dev>
In-Reply-To: <356799@nixpkgs.nixlore.dev>
References: <356799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356799/commits/b860afe147e13e78abe5b39d4107ce117b0a7479
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index dbc6f2875d8d..3770e7d5d4be 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -652,7 +652,7 @@ in
         description = ''
           Nginx package to use. This defaults to the stable version. Note
           that the nginx team recommends to use the mainline version which
-          available in nixpkgs as `nginxMainline`.
+          is available in nixpkgs as `nginxMainline`.
           Supported Nginx forks include `angie`, `openresty` and `tengine`.
           For HTTP/3 support use `nginxQuic` or `angieQuic`.
         '';
