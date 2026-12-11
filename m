From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amethyst-mod-manager-unfree: 2.6.4 -> 2.6.5
Date: Fri, 11 Dec 2026 21:40:25 +0000
Message-ID: <601037.patch.ff9c10953630@nixpkgs.nixlore.dev>
In-Reply-To: <601037@nixpkgs.nixlore.dev>
References: <601037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601037/commits/ff9c1095363006e5f06405d76b9c2a5979930383
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index ada338f236f8..6a54fbc87ee5 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -29,13 +29,13 @@
 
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
