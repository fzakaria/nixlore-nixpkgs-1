From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] detekt: 1.23.7 -> 1.23.8
Date: Sat, 22 Feb 2025 00:54:32 +0000
Message-ID: <384092.patch.a13fa8632d88@nixpkgs.nixlore.dev>
In-Reply-To: <384092@nixpkgs.nixlore.dev>
References: <384092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384092/commits/a13fa8632d88202da5e33348d50a4af2d0885469
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/detekt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/detekt/package.nix b/pkgs/by-name/de/detekt/package.nix
index 1e7d18c15d17..3bf6d741fd0d 100644
--- a/pkgs/by-name/de/detekt/package.nix
+++ b/pkgs/by-name/de/detekt/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "detekt";
-  version = "1.23.7";
+  version = "1.23.8";
 
   jarfilename = "detekt-${finalAttrs.version}-executable.jar";
 
   src = fetchurl {
     url = "https://github.com/detekt/detekt/releases/download/v${finalAttrs.version}/detekt-cli-${finalAttrs.version}-all.jar";
-    sha256 = "sha256-hL7e0oMBLLKzi8rvSZZFL81gadLpynS1Dqp54K0hiX4=";
+    sha256 = "sha256-LOL/lS4VC68oopzacKNjsDQLPoGlX0PlHsXt/8PQZsE=";
   };
 
   dontUnpack = true;
