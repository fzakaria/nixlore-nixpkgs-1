From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxn: 1.0-unstable-2025-06-16 -> 1.0-unstable-2025-07-03
Date: Fri, 04 Jul 2025 16:24:18 +0000
Message-ID: <422457.patch.76d77e868543@nixpkgs.nixlore.dev>
In-Reply-To: <422457@nixpkgs.nixlore.dev>
References: <422457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422457/commits/76d77e868543acc560b958eecc57ae0af84988b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ux/uxn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
index c30a958f905f..512a9716eee4 100644
--- a/pkgs/by-name/ux/uxn/package.nix
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uxn";
-  version = "1.0-unstable-2025-06-16";
+  version = "1.0-unstable-2025-07-03";
 
   src = fetchFromSourcehut {
     owner = "~rabbits";
     repo = "uxn";
-    rev = "97bcf2108b1d87ad80f4344bfc1aca447abe8108";
-    hash = "sha256-G+0oeqrCMHtG0V5DZafZVx1rKIncH6rDgBealGInMho=";
+    rev = "c0d36c3c4c2c81848fa95d56f78ef588a86f10eb";
+    hash = "sha256-PHox4cEftvSukHtqpOqYKRbgpx4P9GqZbr2VKs8f3Oc=";
   };
 
   outputs = [
