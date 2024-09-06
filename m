From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] SDL2: 2.30.6 -> 2.30.7
Date: Fri, 06 Sep 2024 12:40:16 +0000
Message-ID: <340077.patch.81032210ce5a@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/81032210ce5ae210031472ab87d349d32a355385
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index 0133f7badada..a0d4f4cc81a0 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -99,13 +99,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2";
-  version = "2.30.6";
+  version = "2.30.7";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-ij9/VhSacUaPbMGX1hx2nz0n8b1tDb1PnC7IO9TlNhE=";
+    hash = "sha256-R0liyiJMCDKzDxB7jmoQfNfaE4X7qU5OrOqR7BzEu7k=";
   };
 
   outputs = [
