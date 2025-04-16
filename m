From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiawatha: 11.6 -> 11.7
Date: Wed, 16 Apr 2025 12:42:05 +0000
Message-ID: <399191.patch.72dbca7bc141@nixpkgs.nixlore.dev>
In-Reply-To: <399191@nixpkgs.nixlore.dev>
References: <399191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399191/commits/72dbca7bc141a0aa56cfa7e16f92c3dbd12d4b3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiawatha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hiawatha/package.nix b/pkgs/by-name/hi/hiawatha/package.nix
index 9ff18400619a..727651369179 100644
--- a/pkgs/by-name/hi/hiawatha/package.nix
+++ b/pkgs/by-name/hi/hiawatha/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiawatha";
-  version = "11.6";
+  version = "11.7";
 
   src = fetchFromGitLab {
     owner = "hsleisink";
     repo = "hiawatha";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YsZdVqanVNibA4KnAknLh61hVo7x5uu67lb+RX2N7c8=";
+    hash = "sha256-Vr7rpYyUgB2NI/PJgh/nQa7gY1XJ4AfUDAHEOVblD1g=";
   };
 
   nativeBuildInputs = [
