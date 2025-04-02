From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] gource: add missing libX11
Date: Wed, 02 Apr 2025 14:20:19 +0000
Message-ID: <395499.patch.e2970e590cb1@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/e2970e590cb18db44822261a1f48c752e6d20329
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gource/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gource/package.nix b/pkgs/by-name/go/gource/package.nix
index 41ee7d59812f..3d14cafc0414 100644
--- a/pkgs/by-name/go/gource/package.nix
+++ b/pkgs/by-name/go/gource/package.nix
@@ -13,6 +13,7 @@
   glew,
   libGLU,
   libGL,
+  libX11,
   boost,
   glm,
   tinyxml,
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
     SDL2_image
     libGLU
     libGL
+    libX11
     boost
     glm
     freetype
