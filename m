From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doomretro: 5.4 -> 5.5
Date: Wed, 07 Aug 2024 09:39:20 +0000
Message-ID: <332959.patch.bccc9edb78b2@nixpkgs.nixlore.dev>
In-Reply-To: <332959@nixpkgs.nixlore.dev>
References: <332959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332959/commits/bccc9edb78b2acc22caab71a2599669e17219d39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/doomretro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/doom-ports/doomretro/default.nix b/pkgs/games/doom-ports/doomretro/default.nix
index 794f3c7194ff..18969d0af56e 100644
--- a/pkgs/games/doom-ports/doomretro/default.nix
+++ b/pkgs/games/doom-ports/doomretro/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doomretro";
-  version = "5.4";
+  version = "5.5";
 
   src = fetchFromGitHub {
     owner = "bradharding";
     repo = "doomretro";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IOv58BmJvJtO7MMbrvf52MPYI0zjmPuRK7mcTwmBEY0=";
+    hash = "sha256-BzZlSOFkO7F6aJZxoUs1TGhXcyeImoq87nVv86fzBjE=";
   };
 
   nativeBuildInputs = [
