From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: Pin boost version
Date: Sun, 19 Jan 2025 10:09:04 +0000
Message-ID: <374998.patch.c13460e79e45@nixpkgs.nixlore.dev>
In-Reply-To: <374998@nixpkgs.nixlore.dev>
References: <374998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374998/commits/c13460e79e45612562f48f2a81f7a8233f49fc97
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary since https://github.com/NixOS/nixpkgs/pull/369118
---
 pkgs/servers/monitoring/icinga2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index c5646a7b5b8b..9a0eabc34280 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -7,7 +7,7 @@
   flex,
   bison,
   systemd,
-  boost,
+  boost186,
   openssl,
   patchelf,
   mariadb-connector-c,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    boost
+    boost186
     openssl
     systemd
   ] ++ lib.optional withPostgresql postgresql;
