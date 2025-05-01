From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lincity_ng: add missing deps
Date: Thu, 01 May 2025 20:20:40 +0000
Message-ID: <403427.patch.a7d693713421@nixpkgs.nixlore.dev>
In-Reply-To: <403427@nixpkgs.nixlore.dev>
References: <403427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403427/commits/a7d6937134210168dffe098982bcef27e7d75c5c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lincity/ng.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/lincity/ng.nix b/pkgs/games/lincity/ng.nix
index 55534357be86..851df1936a27 100644
--- a/pkgs/games/lincity/ng.nix
+++ b/pkgs/games/lincity/ng.nix
@@ -10,6 +10,8 @@
   lib,
   libGL,
   libGLU,
+  libwebp,
+  libtiff,
   libX11,
   libxml2,
   libxmlxx5,
@@ -52,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libX11
+    libwebp
+    libtiff
     libxmlxx5
     libxml2
     libxslt
