From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statping-ng: 0.92.0 -> 0.93.0
Date: Thu, 05 Jun 2025 05:16:03 +0000
Message-ID: <414145.patch.3f3458d117b3@nixpkgs.nixlore.dev>
In-Reply-To: <414145@nixpkgs.nixlore.dev>
References: <414145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414145/commits/3f3458d117b3ffc74e0cf58726b7e1059141b5f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statping-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
index 149de8993d13..589ed1c9f6d1 100644
--- a/pkgs/by-name/st/statping-ng/package.nix
+++ b/pkgs/by-name/st/statping-ng/package.nix
@@ -10,13 +10,13 @@
   yarnConfigHook,
 }:
 let
-  version = "0.92.0";
+  version = "0.93.0";
 
   src = fetchFromGitHub {
     owner = "statping-ng";
     repo = "statping-ng";
     tag = "v${version}";
-    hash = "sha256-E4sVIa8sKmjRcduATTHLklkr+LKX6KucDw42uVFhK4g=";
+    hash = "sha256-VVM3Jyahs0OQuHiF/r+U9vq9TBOFOtuTzBurAhR1Dhc=";
   };
 
   frontend = stdenv.mkDerivation {
