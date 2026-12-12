From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] opendht: remove explicit nettle dependency
Date: Sat, 12 Dec 2026 15:19:13 +0000
Message-ID: <601400.patch.0a2608a7514c@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/0a2608a7514cc55d5861f59f27da7ebb90beba8d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendht/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/opendht/package.nix b/pkgs/by-name/op/opendht/package.nix
index 3b7072ef5167..0c703e54fa2c 100644
--- a/pkgs/by-name/op/opendht/package.nix
+++ b/pkgs/by-name/op/opendht/package.nix
@@ -5,7 +5,6 @@
   cmake,
   pkg-config,
   asio,
-  nettle,
   gnutls,
   msgpack-cxx,
   readline,
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     asio
     fmt
-    nettle
     gnutls
     msgpack-cxx
     readline
