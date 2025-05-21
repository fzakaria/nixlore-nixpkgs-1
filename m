From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] SDL_net: 1.2.8-unstable-2024-04-23 -> 1.2.8-unstable-2025-04-21
Date: Wed, 21 May 2025 16:48:06 +0000
Message-ID: <409481.patch.06f07f8f7752@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/06f07f8f7752025599e8d71f524a931ba218c614
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1955443bdafb3018d981969ecfcb5a7e748adce1)
---
 pkgs/by-name/sd/SDL_net/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_net/package.nix b/pkgs/by-name/sd/SDL_net/package.nix
index 46057b4b58fe..01be8499391f 100644
--- a/pkgs/by-name/sd/SDL_net/package.nix
+++ b/pkgs/by-name/sd/SDL_net/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_net";
-  version = "1.2.8-unstable-2024-04-23";
+  version = "1.2.8-unstable-2025-04-21";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_net";
-    rev = "0043be2e559f8d562d04bf62d6e3f4162ed8edad";
-    hash = "sha256-/W1Mq6hzJNNwpcx+VUT4DRGP3bE06GGMbYDGHBc4XlQ=";
+    rev = "e2e041b81747bc01b2c5fb3757a082e525e5d25b";
+    hash = "sha256-Nk1OoCIrHMABHuPrJHMlLyyR73px/Xikgz40RpDfonw=";
   };
 
   nativeBuildInputs = [
