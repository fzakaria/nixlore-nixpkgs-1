From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] flex-launcher: add missing libX11
Date: Wed, 02 Apr 2025 14:20:16 +0000
Message-ID: <395499.patch.a1f3e61667d7@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/a1f3e61667d7a8a48bce8ffb4f42e1991841c6d0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flex-launcher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flex-launcher/package.nix b/pkgs/by-name/fl/flex-launcher/package.nix
index de73d4b4480e..da5906e6278a 100644
--- a/pkgs/by-name/fl/flex-launcher/package.nix
+++ b/pkgs/by-name/fl/flex-launcher/package.nix
@@ -4,6 +4,7 @@
   SDL2,
   SDL2_ttf,
   SDL2_image,
+  libX11,
   cmake,
   validatePkgConfig,
   inih,
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_ttf
     SDL2_image
+    libX11
     inih
   ];
 
