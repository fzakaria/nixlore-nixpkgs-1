From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wallust: 3.0.0 -> 3.1.0
Date: Wed, 16 Oct 2024 05:55:38 +0000
Message-ID: <348965.patch.819f1c867d6d@nixpkgs.nixlore.dev>
In-Reply-To: <348965@nixpkgs.nixlore.dev>
References: <348965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348965/commits/819f1c867d6d5fd21aef00034c7f41bce989c6ef
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/explosion-mental/wallust/releases/tag/3.1.0
Diff: https://codeberg.org/explosion-mental/wallust/compare/3.0.0...3.1.0
---
 pkgs/by-name/wa/wallust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wallust/package.nix b/pkgs/by-name/wa/wallust/package.nix
index e7db47b118ed..adb5c25302c0 100644
--- a/pkgs/by-name/wa/wallust/package.nix
+++ b/pkgs/by-name/wa/wallust/package.nix
@@ -7,7 +7,7 @@
 , installShellFiles
 }:
 let
-  version = "3.0.0";
+  version = "3.1.0";
 in
 rustPlatform.buildRustPackage {
   pname = "wallust";
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage {
     owner = "explosion-mental";
     repo = "wallust";
     rev = version;
-    hash = "sha256-vZTHlonepK1cyxHhGu3bVBuOmExPtRFrAnYp71Jfs8c=";
+    hash = "sha256-Tad+zyhmTr734GEW0A4SNrfWzqcL0gLFsM6MoMrV17k=";
   };
 
-  cargoHash = "sha256-o6VRekazqbKTef6SLjHqs9/z/Q70auvunP+yFDkclpg=";
+  cargoHash = "sha256-SEaq0qeWuDeIeCqz9imb5nV4WK44CF5wIwG62nhyqlU=";
 
   nativeBuildInputs = [ makeWrapper installShellFiles ];
 
