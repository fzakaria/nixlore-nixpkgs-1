From: "Tom" <51050533+Xiloe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] arc-browser: 1.87.1-60573 -> 1.90.1-61364
Date: Thu, 26 Jun 2025 17:26:06 +0000
Message-ID: <420286.patch.8bea32cc5f00@nixpkgs.nixlore.dev>
In-Reply-To: <420286@nixpkgs.nixlore.dev>
References: <420286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420286/commits/8bea32cc5f0034ca51972c7ee526020a4f9f2aa0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce9ec7ae776c3c3ab9b587de0a17256d7f4b92e3)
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
