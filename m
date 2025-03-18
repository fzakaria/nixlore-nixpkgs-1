From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fire: 1.0.1-unstable-2024-10-22 -> 1.0.1-unstable-2025-03-12
Date: Tue, 18 Mar 2025 00:03:33 +0000
Message-ID: <390810.patch.87d42cfb168b@nixpkgs.nixlore.dev>
In-Reply-To: <390810@nixpkgs.nixlore.dev>
References: <390810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390810/commits/87d42cfb168b9e5744b8c009ca538a3fcd30d836
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index a5c3c0be3681..f45d67eac22d 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fire";
-  version = "1.0.1-unstable-2024-10-22";
+  version = "1.0.1-unstable-2025-03-12";
 
   src = fetchFromGitHub {
     owner = "jerryuhoo";
     repo = "Fire";
-    rev = "4c3275caa0dbd9e65c6c3d574cc5ac1c828e529a";
+    rev = "b7ded116ce7ab78a57bb9b6b61796cb2cf3a6e8b";
     fetchSubmodules = true;
-    hash = "sha256-DyYP/uDawa+m2FtNvEvu36iRl6zfMyGNMMad5f/rX4k=";
+    hash = "sha256-d8w+b4OpU2/kQdcAimR4ihDEgVTM1V7J0hj7saDrQpY=";
   };
 
   postPatch =
