From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2o: mruby on by default
Date: Wed, 19 Feb 2025 08:19:17 +0000
Message-ID: <383273.patch.04be434adbe4@nixpkgs.nixlore.dev>
In-Reply-To: <383273@nixpkgs.nixlore.dev>
References: <383273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383273/commits/04be434adbe49a46c20a825ae6ca0b94676a5668
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After playing around with configs & examples, too many things are under
the expectation that Mruby is on by default. It seems this would be a
better default for Nix users.
---
 pkgs/by-name/h2/h2o/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index d908919589d4..66f1e5712bef 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -13,7 +13,7 @@
   libuv,
   wslay,
   zlib,
-  withMruby ? false,
+  withMruby ? true,
   bison,
   ruby,
 }:
