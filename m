From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xarcan: annotate why we use mesa
Date: Wed, 22 Jan 2025 06:41:50 +0000
Message-ID: <375759.patch.c90072890f42@nixpkgs.nixlore.dev>
In-Reply-To: <375759@nixpkgs.nixlore.dev>
References: <375759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375759/commits/c90072890f4200bbd7b792f1c140409baf788204
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xarcan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index cabe1dffadae..cbb284c8716c 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalPackages: {
     libxkbfile
     libxshmfence
     libgbm
-    mesa
+    mesa # uses dri_interface.h
     nettle
     openssl
     pixman
