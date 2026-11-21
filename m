From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty-themes: 0-unstable-2026-11-05 -> 0-unstable-2026-12-11
Date: Sat, 21 Nov 2026 02:10:57 +0000
Message-ID: <591126.patch.cc4e2f192bcb@nixpkgs.nixlore.dev>
In-Reply-To: <591126@nixpkgs.nixlore.dev>
References: <591126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591126/commits/cc4e2f192bcb2c2cb883f4bc8f48ff40fcdd59c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty-themes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitty-themes/package.nix b/pkgs/by-name/ki/kitty-themes/package.nix
index 04d4df548eb1..1185a9da5d65 100644
--- a/pkgs/by-name/ki/kitty-themes/package.nix
+++ b/pkgs/by-name/ki/kitty-themes/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "kitty-themes";
-  version = "0-unstable-2026-11-05";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "kitty-themes";
-    rev = "2c03004345b5ef42d5b78fb6273c8622223922e4";
-    hash = "sha256-qcisEN6OI68s0s36Xh716r+GjTViIF1Ih3RpyEa3vvo=";
+    rev = "c1402608683cb10ae914ed8b8b54176637ebc8ea";
+    hash = "sha256-wMaykwdI1Gh3U9fPZJxEowweCbXitf2B0dYmp8mZAEE=";
   };
 
   dontConfigure = true;
