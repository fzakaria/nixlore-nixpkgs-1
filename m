From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-browser: 1.67.0-55463 -> 1.69.0-55816
Date: Fri, 15 Nov 2024 13:26:07 +0000
Message-ID: <356176.patch.8a78e76a435f@nixpkgs.nixlore.dev>
In-Reply-To: <356176@nixpkgs.nixlore.dev>
References: <356176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356176/commits/8a78e76a435f5c05bfe92a6c4024831dea872ec7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://arc.net/e/F4A65D2F-9963-4D57-9361-BEC148679669
(cherry picked from commit 5a826b77eb1c352a1eeeb305b26dd4395e82b990)
---
 pkgs/by-name/ar/arc-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 126880fae046..9fd1bf8a475a 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arc-browser";
-  version = "1.67.0-55463";
+  version = "1.69.0-55816";
 
   src = fetchurl {
     url = "https://releases.arc.net/release/Arc-${finalAttrs.version}.dmg";
-    hash = "sha256-up3H6Ke3tlL0/WbOv4qgbLxBaG8o5dibAPxtEnSad6g=";
+    hash = "sha256-v9tZE0/Kv90yR1vrflPAZH6n25bdI5AHskUSHz91USU=";
   };
 
   nativeBuildInputs = [ undmg ];
