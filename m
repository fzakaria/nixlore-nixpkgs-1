From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: 0-unstable-2025-03-14 -> 0-unstable-2025-03-19
Date: Thu, 27 Mar 2025 03:02:02 +0000
Message-ID: <393596.patch.1f4e268206f7@nixpkgs.nixlore.dev>
In-Reply-To: <393596@nixpkgs.nixlore.dev>
References: <393596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393596/commits/1f4e268206f7eb2caaa997870829b7eec3938f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-rss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/tt-rss/package.nix b/pkgs/by-name/tt/tt-rss/package.nix
index 105812d93537..49c175446089 100644
--- a/pkgs/by-name/tt/tt-rss/package.nix
+++ b/pkgs/by-name/tt/tt-rss/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2025-03-14";
+  version = "0-unstable-2025-03-19";
 
   src = fetchgit {
     url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "28cb97ddc5834ce8cfe24602a293b90348851495";
-    hash = "sha256-l4aGTxL9d+go9R7cn14XOoOr8JTrJSScgDIIHGvaB9Q=";
+    rev = "5dcb8db933f1e49526137a55638d26f4d8d2d182";
+    hash = "sha256-8iHWrfyV2Gm4P91E/1Y8Z58Um4r5a1mwJ1Y7vNYpIM8=";
   };
 
   installPhase = ''
