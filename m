From: "Tom" <51050533+Xiloe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-browser: 1.87.1-60573 -> 1.90.1-61364
Date: Thu, 17 Apr 2025 15:15:24 +0000
Message-ID: <399495.patch.ce9ec7ae776c@nixpkgs.nixlore.dev>
In-Reply-To: <399495@nixpkgs.nixlore.dev>
References: <399495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399495/commits/ce9ec7ae776c3c3ab9b587de0a17256d7f4b92e3
X-GitHub-Login: Xiloe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index af4c56d640ae..8cbecd2b1b5f 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arc-browser";
-  version = "1.87.1-60573";
+  version = "1.90.1-61364";
 
   src = fetchurl {
     url = "https://releases.arc.net/release/Arc-${finalAttrs.version}.dmg";
-    hash = "sha256-UiB5MQl7hRl6nPu4xiwOdhC40bHYIcpPNtWg98HqCJc=";
+    hash = "sha256-lQelLROhnefvcUholJlABaIgmWebFYGu5rmbnAtHs1c=";
   };
 
   nativeBuildInputs = [ undmg ];
