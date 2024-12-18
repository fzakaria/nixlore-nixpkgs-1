From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nelua: 0-unstable-2024-12-05 -> 0-unstable-2024-12-14
Date: Wed, 18 Dec 2024 08:54:16 +0000
Message-ID: <366101.patch.677c7ee3c6b3@nixpkgs.nixlore.dev>
In-Reply-To: <366101@nixpkgs.nixlore.dev>
References: <366101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366101/commits/677c7ee3c6b3d44beabf4ae8f7eb4c0d860fe362
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nelua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nelua/package.nix b/pkgs/by-name/ne/nelua/package.nix
index d0102c38e3e5..0f8a63ea787b 100644
--- a/pkgs/by-name/ne/nelua/package.nix
+++ b/pkgs/by-name/ne/nelua/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "nelua";
-  version = "0-unstable-2024-12-05";
+  version = "0-unstable-2024-12-14";
 
   src = fetchFromGitHub {
     owner = "edubart";
     repo = "nelua-lang";
-    rev = "841e6e9cf2cd64cabff87f1387d681df1818e4a6";
-    hash = "sha256-kXP/yV1gJByKp2C6lEHzXYzngkFghPGYTVJd54YuaGU=";
+    rev = "a69a12d1e1e5ee0bfab299350e5d707ff7b2e744";
+    hash = "sha256-Du6fRfAdHvdNWWkpd8dR4ZwkCETN9FWsEgq5JkwW0DY=";
   };
 
   postPatch = ''
