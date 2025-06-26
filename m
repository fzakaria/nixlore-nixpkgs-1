From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] arc-browser: 1.83.0-59042 -> 1.87.1-60573
Date: Thu, 26 Jun 2025 17:26:05 +0000
Message-ID: <420286.patch.c594cc51f4f7@nixpkgs.nixlore.dev>
In-Reply-To: <420286@nixpkgs.nixlore.dev>
References: <420286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420286/commits/c594cc51f4f772dc2c420827b550fac2b8b46742
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chnagelog: https://arc.net/e/B4EC4E0D-07F2-4B9F-BA8A-1CA32EFEF2E4
(cherry picked from commit 6411c4e50f36b39f9c696490f9bf4b10c0652e37)
---
 pkgs/by-name/ar/arc-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 5e0e99379f5c..af4c56d640ae 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arc-browser";
-  version = "1.83.0-59042";
+  version = "1.87.1-60573";
 
   src = fetchurl {
     url = "https://releases.arc.net/release/Arc-${finalAttrs.version}.dmg";
-    hash = "sha256-GJuWBbzp9XuzxCu/dr/28mkrAclwTAAHB9n87Daw0HE=";
+    hash = "sha256-UiB5MQl7hRl6nPu4xiwOdhC40bHYIcpPNtWg98HqCJc=";
   };
 
   nativeBuildInputs = [ undmg ];
