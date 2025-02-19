From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/13]_nixos/h2o:_show_package_override_that_isn?= =?utf-8?q?=E2=80=99t_the_default?=
Date: Wed, 19 Feb 2025 09:04:39 +0000
Message-ID: <383282.patch.e7e5ea5cee68@nixpkgs.nixlore.dev>
In-Reply-To: <383282@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282/commits/e7e5ea5cee6868b16f974abdf1b7bd0d7f4059f3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default was changed earlier this week
---
 nixos/modules/services/web-servers/h2o/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index 042fbea41be9..5470748911f8 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -100,7 +100,7 @@ in
       package = lib.mkPackageOption pkgs "h2o" {
         example = ''
           pkgs.h2o.override {
-            withMruby = true;
+            withMruby = false;
           };
         '';
       };
