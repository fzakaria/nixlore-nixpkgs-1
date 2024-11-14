From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photofield: 0.17.0 -> 0.17.1
Date: Thu, 14 Nov 2024 22:32:39 +0000
Message-ID: <356020.patch.2930dad2b66a@nixpkgs.nixlore.dev>
In-Reply-To: <356020@nixpkgs.nixlore.dev>
References: <356020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356020/commits/2930dad2b66ad1b402d9a2d30abf5eb245be94c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photofield/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/photofield/package.nix b/pkgs/by-name/ph/photofield/package.nix
index 0858765f8caf..d26788d07a03 100644
--- a/pkgs/by-name/ph/photofield/package.nix
+++ b/pkgs/by-name/ph/photofield/package.nix
@@ -11,13 +11,13 @@
 }:
 
 let
-  version = "0.17.0";
+  version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = "SmilyOrg";
     repo = "photofield";
     rev = "refs/tags/v${version}";
-    hash = "sha256-GYU0BR5X3s3SGmZEFMyK7m+zUa2i2E9krAbtk8dwPdg=";
+    hash = "sha256-leCXj8vETlrU1fwTqLcjcCGvhWWC1ESjpNDWSytAq4s=";
   };
 
   webui = buildNpmPackage {
