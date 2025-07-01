From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] breitbandmessung: update electron to electron_36
Date: Tue, 01 Jul 2025 11:12:50 +0000
Message-ID: <421469.patch.ed4f2e54c84e@nixpkgs.nixlore.dev>
In-Reply-To: <421469@nixpkgs.nixlore.dev>
References: <421469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421469/commits/ed4f2e54c84e9a34d2dd901118f7c86438747cf5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35c7cfd372e6cc4d0eede8785f6b712e834cc756)
---
 pkgs/by-name/br/breitbandmessung/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/breitbandmessung/package.nix b/pkgs/by-name/br/breitbandmessung/package.nix
index 56d020e0d00a..938e069e5f61 100644
--- a/pkgs/by-name/br/breitbandmessung/package.nix
+++ b/pkgs/by-name/br/breitbandmessung/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   asar,
   dpkg,
-  electron_34,
+  electron_36,
   makeWrapper,
   nixosTests,
   undmg,
@@ -13,7 +13,7 @@
 let
   inherit (stdenv.hostPlatform) system;
 
-  electron = electron_34;
+  electron = electron_36;
 
   sources = import ./sources.nix;
 
