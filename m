From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 0.0.18 -> 0.9.1
Date: Wed, 12 Feb 2025 08:16:17 +0000
Message-ID: <381391.patch.61fc98c16bf9@nixpkgs.nixlore.dev>
In-Reply-To: <381391@nixpkgs.nixlore.dev>
References: <381391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381391/commits/61fc98c16bf991afcb96fb17b6d50db0993c0123
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/carthage-software/mago/compare/refs/tags/0.0.18...0.9.1

Changelog: https://github.com/carthage-software/mago/releases/tag/0.9.1
---
 pkgs/by-name/ma/mago/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 51350e112414..3c852702082a 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mago";
-  version = "0.0.18";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = version;
-    hash = "sha256-QSb+5wlv8uFT2wTeJyfsz+vE4Kegqgi7Dqyl1KZU//U=";
+    hash = "sha256-pxGk/JWc2PlFnJ0IwhcJkiim3OnnxCLhoLAcC4SU06Q=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-XpLVe7ln3ZYs8HGE/52xI7op9ZGa4S5u419gE3nVgz0=";
+  cargoHash = "sha256-Vy0ATBc7sRdLPyHi42SwA6iBibDWC/UNRdn/F8pauR4=";
 
   env = {
     # Get openssl-sys to use pkg-config
