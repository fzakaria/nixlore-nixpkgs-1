From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofimoji: remove rofi
Date: Fri, 14 Mar 2025 14:29:12 +0000
Message-ID: <389842.patch.54b856fdcd65@nixpkgs.nixlore.dev>
In-Reply-To: <389842@nixpkgs.nixlore.dev>
References: <389842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389842/commits/54b856fdcd658a87a7bed6f4ce67fc2f8e0a1e2e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofimoji/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ro/rofimoji/package.nix b/pkgs/by-name/ro/rofimoji/package.nix
index 6ca2d660a04f..ad104c00aebc 100644
--- a/pkgs/by-name/ro/rofimoji/package.nix
+++ b/pkgs/by-name/ro/rofimoji/package.nix
@@ -7,7 +7,6 @@
   waylandSupport ? true,
   x11Support ? true,
 
-  rofi,
   wl-clipboard,
   wtype,
   xdotool,
@@ -36,7 +35,6 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs =
     [
       python3Packages.configargparse
-      rofi
     ]
     ++ lib.optionals waylandSupport [
       wl-clipboard
