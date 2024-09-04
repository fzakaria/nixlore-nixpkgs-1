From: =?utf-8?q?Petter_Hoem_Sletsj=C3=B8e?= <petter.hoem.sletsjoe@semcon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gossip: add missing wayland-scanner dependency
Date: Wed, 04 Sep 2024 14:22:38 +0000
Message-ID: <339552.patch.7ea5443a0f84@nixpkgs.nixlore.dev>
In-Reply-To: <339552@nixpkgs.nixlore.dev>
References: <339552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339552/commits/7ea5443a0f84be15e8d636dbe8f3b0f9f4be58e6
X-GitHub-Login: petterhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gossip/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index e5588618369e..38faf7707e68 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -13,6 +13,7 @@
 , rustPlatform
 , stdenv
 , wayland
+, wayland-scanner
 , xorg
 }:
 
@@ -54,6 +55,7 @@ rustPlatform.buildRustPackage rec {
     git
     pkg-config
     rustPlatform.bindgenHook
+    wayland-scanner
   ];
 
   buildInputs = [
