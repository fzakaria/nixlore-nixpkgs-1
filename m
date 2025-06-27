From: "fedor" <60283525+norude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] atlauncher: 3.4.40.1 -> 3.4.40.2
Date: Fri, 27 Jun 2025 17:25:23 +0000
Message-ID: <420584.patch.fbfc5c811587@nixpkgs.nixlore.dev>
In-Reply-To: <420584@nixpkgs.nixlore.dev>
References: <420584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420584/commits/fbfc5c8115870535e7868166a98a368a88f3fc80
X-GitHub-Login: norude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index b8976d23f1c4..eae4da6752b8 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -22,11 +22,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "atlauncher";
-  version = "3.4.40.1";
+  version = "3.4.40.2";
 
   src = fetchurl {
     url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
-    hash = "sha256-AvToGfn0u8yJ4/rxRPGmowH7WZtufscQD1shqPOylSo=";
+    hash = "sha256-tE/4w9o1/wNrIWPwEhiO5byvWXY1TY0Zt2Gfk0jZiuA=";
   };
 
   env.ICON = fetchurl {
