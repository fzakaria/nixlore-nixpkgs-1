From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drip: add awwpotato as maintainer
Date: Sat, 29 Mar 2025 21:02:00 +0000
Message-ID: <394431.patch.97607ae705d5@nixpkgs.nixlore.dev>
In-Reply-To: <394431@nixpkgs.nixlore.dev>
References: <394431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394431/commits/97607ae705d5ddadaddc2440e178f440f55b926e
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drip/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/drip/package.nix b/pkgs/by-name/dr/drip/package.nix
index 6a920447f21b..e0759d4ca862 100644
--- a/pkgs/by-name/dr/drip/package.nix
+++ b/pkgs/by-name/dr/drip/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.epl10;
     homepage = "https://github.com/ninjudd/drip";
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.rybern ];
+    maintainers = with lib.maintainers; [
+      rybern
+      awwpotato
+    ];
   };
 })
