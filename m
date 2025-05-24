From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyphen: removed unused bindings
Date: Sat, 24 May 2025 10:05:26 +0000
Message-ID: <410463.patch.7abf0e2fc276@nixpkgs.nixlore.dev>
In-Reply-To: <410463@nixpkgs.nixlore.dev>
References: <410463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410463/commits/7abf0e2fc27673ccec3e33ed5c6af2ef4ac701bc
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hyphen/dictionaries.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
index 01303652017a..863190ae9e61 100644
--- a/pkgs/development/libraries/hyphen/dictionaries.nix
+++ b/pkgs/development/libraries/hyphen/dictionaries.nix
@@ -9,10 +9,6 @@
 }:
 
 let
-  libreofficeRepository = "https://anongit.freedesktop.org/git/libreoffice/dictionaries.git";
-  libreofficeCommit = "9e27d044d98e65f89af8c86df722a77be827bdc8";
-  libreofficeSubdir = "de";
-
   mkDictFromLibreofficeGit =
     {
       subdir,
