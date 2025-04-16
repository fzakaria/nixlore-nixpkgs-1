From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpauth: drop unused libsoup dependency
Date: Wed, 16 Apr 2025 08:56:07 +0000
Message-ID: <399139.patch.b053473932e0@nixpkgs.nixlore.dev>
In-Reply-To: <399139@nixpkgs.nixlore.dev>
References: <399139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399139/commits/b053473932e017a30b94af471599608b42a9a4c3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpauth/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 2fd26d1dd832..a504f94d7693 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -2,7 +2,6 @@
   rustPlatform,
   lib,
   fetchFromGitHub,
-  libsoup_2_4,
   openssl,
   pkg-config,
   perl,
@@ -29,7 +28,6 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
   buildInputs = [
-    libsoup_2_4
     openssl
     webkitgtk_4_1
   ];
