From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-browser: 1.79.1-58230 -> 1.81.0-58533
Date: Sun, 16 Feb 2025 14:15:15 +0000
Message-ID: <382575.patch.61959bcf80fa@nixpkgs.nixlore.dev>
In-Reply-To: <382575@nixpkgs.nixlore.dev>
References: <382575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382575/commits/61959bcf80fa2ffc4ace3686f5e5eb3027827a44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://arc.net/e/DC6EB581-A8A6-4E17-80E8-010EF9CEB696
(cherry picked from commit 3d0db58f9436a9f6a7cb63e8df778718a060aea8)
---
 pkgs/by-name/ar/arc-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 35ddef88b01f..7549aa197695 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arc-browser";
-  version = "1.79.1-58230";
+  version = "1.81.0-58533";
 
   src = fetchurl {
     url = "https://releases.arc.net/release/Arc-${finalAttrs.version}.dmg";
-    hash = "sha256-BYlKiDcgVviKeKI++qjTALRblI+kFNq7gm5EFmaa3sM=";
+    hash = "sha256-FrgarnGFxaB+R9BGRTAIVr8W8GmNHZeVyBxs2mHpU2I=";
   };
 
   nativeBuildInputs = [ undmg ];
