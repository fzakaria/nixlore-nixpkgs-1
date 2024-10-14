From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nemu: fix build
Date: Mon, 14 Oct 2024 06:34:40 +0000
Message-ID: <348460.patch.52549e634938@nixpkgs.nixlore.dev>
In-Reply-To: <348460@nixpkgs.nixlore.dev>
References: <348460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348460/commits/52549e634938aa7df9b2e2c13754b5a392884a44
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nemu/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ne/nemu/package.nix b/pkgs/by-name/ne/nemu/package.nix
index c57b4dca6ec4..5f543e13cffb 100644
--- a/pkgs/by-name/ne/nemu/package.nix
+++ b/pkgs/by-name/ne/nemu/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    busybox # for start-stop-daemon
     coreutils
     dbus
     gettext
