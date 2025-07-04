From: "fossdd" <fossdd@pwned.life>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pmbootstrap: 3.4.0 -> 3.4.2
Date: Fri, 04 Jul 2025 12:36:13 +0000
Message-ID: <422404.patch.13e739864a6a@nixpkgs.nixlore.dev>
In-Reply-To: <422404@nixpkgs.nixlore.dev>
References: <422404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422404/commits/13e739864a6ab26b31eb201a8ff9b62b2b9c8e9b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.postmarketos.org/postmarketOS/pmbootstrap/-/tags/3.4.1

https://gitlab.postmarketos.org/postmarketOS/pmbootstrap/-/tags/3.4.2
(cherry picked from commit 74be6ce921c16b52aac0460b0735bbb9f948c4ed)
---
 pkgs/by-name/pm/pmbootstrap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 42230293293d..0b71d0e307e9 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pmbootstrap";
-  version = "3.4.0";
+  version = "3.4.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "postmarketOS";
     repo = "pmbootstrap";
     tag = version;
-    hash = "sha256-vNa0MMU5NHO8RjgfKxNjhQDKQ2Rd/ZGU0HndOD2Sypo=";
+    hash = "sha256-5N8yAd/1gSzHP2wXpqZb+LpylQ/LYspJ+YaY2YaWCSs=";
     domain = "gitlab.postmarketos.org";
   };
 
@@ -80,7 +80,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "Sophisticated chroot/build/flash tool to develop and install postmarketOS";
-    homepage = "https://gitlab.com/postmarketOS/pmbootstrap";
+    homepage = "https://gitlab.postmarketos.org/postmarketOS/pmbootstrap";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       onny
