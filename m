From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amethyst-mod-manager: 2.6.4 -> 2.6.5
Date: Sat, 12 Dec 2026 06:30:17 +0000
Message-ID: <601179.patch.00e76f82c687@nixpkgs.nixlore.dev>
In-Reply-To: <601179@nixpkgs.nixlore.dev>
References: <601179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601179/commits/00e76f82c687d827cc688a7617a1500d1d681251
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 9a90ed1ae58a..0bfc861b259b 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -32,13 +32,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "amethyst-mod-manager";
-  version = "2.6.4";
+  version = "2.6.5";
 
   src = fetchFromGitHub {
     owner = "ChrisDKN";
     repo = "Amethyst-Mod-Manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F/W259hSzYoINXgmjQwihNuLT9+upSEljCwWVypzvB4=";
+    hash = "sha256-lSDqMeDeZipIyacO2iGoZQbIUF0R/1hwsZuoc5YuoKg=";
   };
 
   patches = [
@@ -118,6 +118,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       cryptography
       secretstorage
       certifi
+      sentry-sdk
       xxhash
       # base
       pyside6
