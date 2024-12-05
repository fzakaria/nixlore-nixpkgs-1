From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eintopf: 0.14.2 -> 0.14.3
Date: Thu, 05 Dec 2024 10:29:44 +0000
Message-ID: <362037.patch.e4daa19f5ff4@nixpkgs.nixlore.dev>
In-Reply-To: <362037@nixpkgs.nixlore.dev>
References: <362037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362037/commits/e4daa19f5ff49d4c7ae9ad7ed745e991483e5aec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ded2c6807a9732518cf215d8efebefb212f1df3c)
---
 pkgs/by-name/ei/eintopf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eintopf/package.nix b/pkgs/by-name/ei/eintopf/package.nix
index 8cb08bc68d56..778741640a30 100644
--- a/pkgs/by-name/ei/eintopf/package.nix
+++ b/pkgs/by-name/ei/eintopf/package.nix
@@ -7,13 +7,13 @@
 }:
 
 let
-  version = "0.14.2";
+  version = "0.14.3";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "Klasse-Methode";
     repo = "eintopf";
     rev = "v${version}";
-    hash = "sha256-38lVbgAjKsg/yXGFmIdw4KmvfIDCAE3K6qhvza3c+dU=";
+    hash = "sha256-cWHWRxZFoArBB5PiuY6EQubKJKm3/79fwNhnABOtBrM=";
   };
   frontend = callPackage ./frontend.nix { inherit src version; };
 in
