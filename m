From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra-html5: 17 -> 17.1
Date: Wed, 26 Mar 2025 18:47:40 +0000
Message-ID: <393459.patch.a9ba0c43383d@nixpkgs.nixlore.dev>
In-Reply-To: <393459@nixpkgs.nixlore.dev>
References: <393459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393459/commits/a9ba0c43383dce72fdff31132ff53b3ccfbc5753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra-html5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
index 3150f3479982..be6336084ec8 100644
--- a/pkgs/by-name/xp/xpra-html5/package.nix
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   name = "xpra-html5";
-  version = "17";
+  version = "17.1";
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra-html5";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SwP7NazsiUyDD4LUziCwN0X9GTQVq0lYM2jXqNaXLEA=";
+    hash = "sha256-vmv3L5Fcq1GF/txqHV6pCT530SFKm0RpfGmI4BLGGp0=";
   };
 
   buildInputs = [
