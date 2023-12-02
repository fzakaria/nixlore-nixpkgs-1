From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] kamailio: make "modules" customiziable by overrideAttrs
Date: Sat, 02 Dec 2023 10:25:59 +0000
Message-ID: <271624.patch.9d1ddd9068a4@nixpkgs.nixlore.dev>
In-Reply-To: <271624@nixpkgs.nixlore.dev>
References: <271624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271624/commits/9d1ddd9068a44a30e8021f27d7877ccfc9915e64
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 231b889d799e2350a52edef0ef23a10e1fc8bf16)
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
