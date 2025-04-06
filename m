From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] jaz2: add missing libGL
Date: Sun, 06 Apr 2025 18:02:54 +0000
Message-ID: <396612.patch.725580ed9be3@nixpkgs.nixlore.dev>
In-Reply-To: <396612@nixpkgs.nixlore.dev>
References: <396612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396612/commits/725580ed9be37fdacf408ee34aa9390a49479fb5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jazz2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
index 20cd5b2a058d..a5e97f26f2d5 100644
--- a/pkgs/by-name/ja/jazz2/package.nix
+++ b/pkgs/by-name/ja/jazz2/package.nix
@@ -8,6 +8,7 @@
   libvorbis,
   openal,
   SDL2,
+  libGL,
   zlib,
   versionCheckHook,
   gitUpdater,
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
+    libGL
     libopenmpt
     libvorbis
     openal
