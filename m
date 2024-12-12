From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sickgear: 3.32.11 -> 3.32.13
Date: Thu, 12 Dec 2024 09:05:26 +0000
Message-ID: <364520.patch.e0ca61e21420@nixpkgs.nixlore.dev>
In-Reply-To: <364520@nixpkgs.nixlore.dev>
References: <364520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364520/commits/e0ca61e21420265ac5e21a0f77f553ba49a14fcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sickbeard/sickgear.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sickbeard/sickgear.nix b/pkgs/servers/sickbeard/sickgear.nix
index 1bbf138e6786..da7a7a19bec3 100644
--- a/pkgs/servers/sickbeard/sickgear.nix
+++ b/pkgs/servers/sickbeard/sickgear.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "sickgear";
-  version = "3.32.11";
+  version = "3.32.13";
 
   src = fetchFromGitHub {
     owner = "SickGear";
     repo = "SickGear";
     rev = "release_${version}";
-    hash = "sha256-hsjJhzQY9lhvreE547zgRTRBKdNOmvJWPsOLw02U7WY=";
+    hash = "sha256-eEkO1LjKeCzyMQL5lhH3GkQ+dutAjYlYE3dPADoXZEM=";
   };
 
   patches = [
