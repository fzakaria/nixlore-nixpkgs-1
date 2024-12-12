From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wishlist: 0.15.0 -> 0.15.1
Date: Thu, 12 Dec 2024 16:46:20 +0000
Message-ID: <364652.patch.3348d2cc9282@nixpkgs.nixlore.dev>
In-Reply-To: <364652@nixpkgs.nixlore.dev>
References: <364652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364652/commits/3348d2cc92825a1be51e76440baf0a117fe8316c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wishlist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wishlist/package.nix b/pkgs/by-name/wi/wishlist/package.nix
index 460e7fe227f5..cbb5a316614f 100644
--- a/pkgs/by-name/wi/wishlist/package.nix
+++ b/pkgs/by-name/wi/wishlist/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "wishlist";
-  version = "0.15.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "wishlist";
     rev = "v${version}";
-    sha256 = "sha256-LozGwgm/LGOzCa+zKC77NX40etzT4PDeuw3yh1QMmMY=";
+    sha256 = "sha256-53fojA+gdvpSVNjx6QncH16F8/x+lpY5SkNs7obW2XQ=";
   };
 
-  vendorHash = "sha256-QdMS1C8I3Ul5q6HQOw7+alinPo0yIZ4s7yIxQ/poEik=";
+  vendorHash = "sha256-VB515IK9ZJYC08EmShOPbLKU0fHZ16Dw+c5hiZ7mW8Q=";
 
   doCheck = false;
 
