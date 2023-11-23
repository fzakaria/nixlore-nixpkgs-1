From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kamailio: make "modules" customiziable by overrideAttrs
Date: Thu, 23 Nov 2023 15:54:34 +0000
Message-ID: <269455.patch.231b889d799e@nixpkgs.nixlore.dev>
In-Reply-To: <269455@nixpkgs.nixlore.dev>
References: <269455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269455/commits/231b889d799e2350a52edef0ef23a10e1fc8bf16
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/kamailio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
index 11a7a3346d6f..129bc9f9b515 100644
--- a/pkgs/servers/sip/kamailio/default.nix
+++ b/pkgs/servers/sip/kamailio/default.nix
@@ -16,7 +16,6 @@
 , coreutils
 , gdb
 , gnused
-, openssl
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     mariadb-connector-c
     pcre
-    openssl
   ];
 
   nativeBuildInputs = [
