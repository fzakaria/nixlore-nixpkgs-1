From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.fileutils: 0.6.4 -> 0.6.6
Date: Fri, 27 Dec 2024 14:12:13 +0000
Message-ID: <368554.patch.377dd13b7788@nixpkgs.nixlore.dev>
In-Reply-To: <368554@nixpkgs.nixlore.dev>
References: <368554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368554/commits/377dd13b7788f5a2624968932682afd079e6ac72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/fileutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fileutils/default.nix b/pkgs/development/ocaml-modules/fileutils/default.nix
index 9305760710b4..f186f15d6b2d 100644
--- a/pkgs/development/ocaml-modules/fileutils/default.nix
+++ b/pkgs/development/ocaml-modules/fileutils/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage rec {
   pname = "fileutils";
-  version = "0.6.4";
+  version = "0.6.6";
 
   src = fetchurl {
     url = "https://github.com/gildor478/ocaml-fileutils/releases/download/v${version}/fileutils-${version}.tbz";
-    hash = "sha256-enu2vGo2tuvawrTkap6bENNmxaLUQXpfHWih+7oKRF8=";
+    hash = "sha256-eW1XkeK/ezv/IAz1BXp6GHhDnrzXTtDxCIz4Z1bVK+Y=";
   };
 
   minimalOCamlVersion = "4.03";
