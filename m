From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] SDL2: 2.30.8 -> 2.30.9
Date: Fri, 06 Sep 2024 12:40:18 +0000
Message-ID: <340077.patch.a783e6addd80@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/a783e6addd80781eec3920e38a22a63e1a8ea1b7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index fd754dcc9728..e0f7ca16ce74 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -99,13 +99,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2";
-  version = "2.30.8";
+  version = "2.30.9";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-pPBzf/TDunnfh1SEWre98OZiDY2fjE/Qj+AEbnxZKPM=";
+    hash = "sha256-6KfvZjs4UkaakEng3KAKly2gCqrOhS7skxJQjKAM6HQ=";
   };
 
   outputs = [
