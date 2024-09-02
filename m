From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2: 2.30.6 -> 2.30.8
Date: Mon, 02 Sep 2024 20:36:01 +0000
Message-ID: <339103.patch.9f7b78b94767@nixpkgs.nixlore.dev>
In-Reply-To: <339103@nixpkgs.nixlore.dev>
References: <339103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339103/commits/9f7b78b94767d86be0107915aa633298ebe16cfb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/libsdl-org/SDL/releases/tag/release-2.30.7
- https://github.com/libsdl-org/SDL/releases/tag/release-2.30.8
---
 pkgs/development/libraries/SDL2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 9e319154717b..9462c618280e 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -69,13 +69,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2";
-  version = "2.30.6";
+  version = "2.30.8";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-ij9/VhSacUaPbMGX1hx2nz0n8b1tDb1PnC7IO9TlNhE=";
+    hash = "sha256-pPBzf/TDunnfh1SEWre98OZiDY2fjE/Qj+AEbnxZKPM=";
   };
   dontDisableStatic = if withStatic then 1 else 0;
   outputs = [
