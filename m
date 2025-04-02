From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] ezquake: add missing libX11
Date: Wed, 02 Apr 2025 14:20:15 +0000
Message-ID: <395499.patch.8f0de02becc6@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/8f0de02becc6e126c7b3f24a0374f0a2c67a5049
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/ezquake/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ez/ezquake/package.nix b/pkgs/by-name/ez/ezquake/package.nix
index 8e09f58bf632..e45036f33570 100644
--- a/pkgs/by-name/ez/ezquake/package.nix
+++ b/pkgs/by-name/ez/ezquake/package.nix
@@ -9,6 +9,7 @@
   libjpeg,
   libGLU,
   libGL,
+  libX11,
   libsndfile,
   libXxf86vm,
   pcre,
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
     libGLU
     libGL
     libsndfile
+    libX11
     libXxf86vm
     pcre
     SDL2
