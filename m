From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_net: 1.2.8-unstable-2024-04-23 -> 1.2.8-unstable-2025-04-21
Date: Mon, 28 Apr 2025 11:07:03 +0000
Message-ID: <402504.patch.1955443bdafb@nixpkgs.nixlore.dev>
In-Reply-To: <402504@nixpkgs.nixlore.dev>
References: <402504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402504/commits/1955443bdafb3018d981969ecfcb5a7e748adce1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
