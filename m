From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2: 2.30.6 -> 2.30.10
Date: Tue, 10 Dec 2024 06:27:09 +0000
Message-ID: <363835.patch.2dab111331a7@nixpkgs.nixlore.dev>
In-Reply-To: <363835@nixpkgs.nixlore.dev>
References: <363835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363835/commits/2dab111331a71f3ba8f29e10b688009dabfc0b0a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/libsdl-org/SDL/releases/tag/release-2.30.7
- https://github.com/libsdl-org/SDL/releases/tag/release-2.30.8
- https://github.com/libsdl-org/SDL/releases/tag/release-2.30.9
- https://github.com/libsdl-org/SDL/releases/tag/release-2.30.10
---
 pkgs/development/libraries/SDL2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 9e319154717b..7967c218f60f 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -69,13 +69,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2";
-  version = "2.30.6";
+  version = "2.30.10";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-ij9/VhSacUaPbMGX1hx2nz0n8b1tDb1PnC7IO9TlNhE=";
+    hash = "sha256-ogIHGcSg9ACrH62HM+sQFeB2o9gyUq/Vq7fKIy5jNL0=";
   };
   dontDisableStatic = if withStatic then 1 else 0;
   outputs = [
