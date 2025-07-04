From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: 3.6.3 -> 3.6.4
Date: Fri, 04 Jul 2025 05:39:24 +0000
Message-ID: <422290.patch.dde790c12c7a@nixpkgs.nixlore.dev>
In-Reply-To: <422290@nixpkgs.nixlore.dev>
References: <422290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422290/commits/dde790c12c7a590c4eb11f4f2d8f6b363d133f97
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/Mbed-TLS/mbedtls/releases/tag/mbedtls-3.6.4
---
 pkgs/development/libraries/mbedtls/3.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/3.nix b/pkgs/development/libraries/mbedtls/3.nix
index e8c3908174ac..1713280f2123 100644
--- a/pkgs/development/libraries/mbedtls/3.nix
+++ b/pkgs/development/libraries/mbedtls/3.nix
@@ -1,17 +1,6 @@
 { callPackage, fetchurl }:
 
 callPackage ./generic.nix {
-  version = "3.6.3";
-  hash = "sha256-FJuezgVTxzLRz0Jzk2XnSnpO5sTc8q6QgzkCwlqQ+EU=";
-  patches = [
-    # Fixes the build with GCC 14.
-    #
-    # See:
-    # * <https://github.com/openwrt/openwrt/pull/15479>
-    # * <https://github.com/Mbed-TLS/mbedtls/issues/9003>
-    (fetchurl {
-      url = "https://raw.githubusercontent.com/openwrt/openwrt/52b6c9247997e51a97f13bb9e94749bc34e2d52e/package/libs/mbedtls/patches/100-fix-gcc14-build.patch";
-      hash = "sha256-20bxGoUHkrOEungN3SamYKNgj95pM8IjbisNRh68Wlw=";
-    })
-  ];
+  version = "3.6.4";
+  hash = "sha256-y5YqKtjW4IXyIZkoJvwCGC4scx0qdeV40rynHza4NUE=";
 }
