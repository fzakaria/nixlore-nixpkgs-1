From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-idna: 17.0.0 -> 18.0.0
Date: Sat, 12 Dec 2026 12:45:29 +0000
Message-ID: <601323.patch.cf5bb0259480@nixpkgs.nixlore.dev>
In-Reply-To: <601323@nixpkgs.nixlore.dev>
References: <601323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601323/commits/cf5bb02594804aa68b2ce0cbaa0ca264868bf839
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-idna/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unicode-idna/package.nix b/pkgs/by-name/un/unicode-idna/package.nix
index de49cfd9219d..74474d4d91fe 100644
--- a/pkgs/by-name/un/unicode-idna/package.nix
+++ b/pkgs/by-name/un/unicode-idna/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unicode-idna";
-  version = "17.0.0";
+  version = "18.0.0";
 
   src = fetchurl {
     url = "https://www.unicode.org/Public/${finalAttrs.version}/idna/IdnaMappingTable.txt";
-    hash = "sha256-h/BVBdwCb9sr/xYTK9xoqAFGdYNogqmisYRFQK0744I=";
+    hash = "sha256-oDses4AyJoxpZAaoPwly1qgVrNLI1BUdQuwP2nD/ztE=";
   };
 
   dontUnpack = true;
