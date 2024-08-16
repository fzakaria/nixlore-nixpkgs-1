From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craftos-pc: 2.8.2 -> 2.8.3
Date: Fri, 16 Aug 2024 21:33:59 +0000
Message-ID: <335238.patch.537824d30785@nixpkgs.nixlore.dev>
In-Reply-To: <335238@nixpkgs.nixlore.dev>
References: <335238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335238/commits/537824d30785a854e5c49308dfb0b1a626bde0f0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a security and bugfix release.

Changelog: https://github.com/MCJack123/craftos2/releases/tag/v2.8.3
Resolves: CVE-2024-39840/GHSA-vcvg-6m26-26vr and CVE-2024-43395/GHSA-hr3w-wc83-6923
(cherry picked from commit 475952a296ec6bd332d0d078fff5e8453b25067a)
---
 pkgs/applications/emulators/craftos-pc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
index 0d077d7669f2..49ec198ada19 100644
--- a/pkgs/applications/emulators/craftos-pc/default.nix
+++ b/pkgs/applications/emulators/craftos-pc/default.nix
@@ -15,18 +15,18 @@
 }:
 
 let
-  version = "2.8.2";
+  version = "2.8.3";
   craftos2-lua = fetchFromGitHub {
     owner = "MCJack123";
     repo = "craftos2-lua";
     rev = "v${version}";
-    hash = "sha256-Kv0supnYKWLaVqOeZAzQNd3tQRP2KJugZqytyoj8QtY=";
+    hash = "sha256-OCHN/ef83X4r5hZcPfFFvNJHjINCTiK+COf369/WPsA=";
   };
   craftos2-rom = fetchFromGitHub {
     owner = "McJack123";
     repo = "craftos2-rom";
     rev = "v${version}";
-    hash = "sha256-5ZsLsqrkO02NLJCzsgf0k/ifsqNybTi4DcB9GLmWDHw=";
+    hash = "sha256-YidLt/JLwBMW0LMo5Q5PV6wGhF0J72FGX+iWYn6v0Z4=";
   };
 in
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "MCJack123";
     repo = "craftos2";
     rev = "v${version}";
-    hash = "sha256-ozebHgUgwdqYtWAyL+EdwpjEvZC+PkWcLYCPWz2FjSw=";
+    hash = "sha256-DbxAsXxpsa42dF6DaLmgIa+Hs/PPqJ4dE97PoKxG2Ig=";
   };
 
   nativeBuildInputs = [ patchelf unzip ];
