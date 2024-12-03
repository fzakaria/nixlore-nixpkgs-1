From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eintopf: 0.14.2 -> 0.14.3
Date: Tue, 03 Dec 2024 13:42:11 +0000
Message-ID: <361453.patch.ded2c6807a97@nixpkgs.nixlore.dev>
In-Reply-To: <361453@nixpkgs.nixlore.dev>
References: <361453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361453/commits/ded2c6807a9732518cf215d8efebefb212f1df3c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
