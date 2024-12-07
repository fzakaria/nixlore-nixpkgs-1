From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: 12.1.0-unstable-2024-09-01 -> 12.1.0-unstable-2024-12-03
Date: Sat, 07 Dec 2024 14:25:15 +0000
Message-ID: <362828.patch.84a5d186bd62@nixpkgs.nixlore.dev>
In-Reply-To: <362828@nixpkgs.nixlore.dev>
References: <362828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362828/commits/84a5d186bd6243360f31d3915cb1c4fd68618449
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 87cef9286687..981fa8783408 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -25,13 +25,13 @@ in
 stdenv'.mkDerivation {
   pname = "flameshot";
   # wlr screenshotting is currently only available on unstable version (>12.1.0)
-  version = "12.1.0-unstable-2024-09-01";
+  version = "12.1.0-unstable-2024-12-03";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
-    rev = "14a136777cd82ab70f42c13b4bc9418c756d91d2";
-    hash = "sha256-xM99adstwfOOaeecKyWQU3yY0p65pQyFgoz7WJNra98=";
+    rev = "3fafcf4aa9ae3d620ff691cba3a1a2195d592914";
+    hash = "sha256-lt7RIe1KFOPnBpVZf7oZMOQOyOAf65ByxaHCNDqbTpk=";
   };
 
   patches = [
