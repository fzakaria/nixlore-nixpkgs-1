From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oo7: 0.4.0 -> 0.4.3
Date: Mon, 24 Mar 2025 18:51:37 +0000
Message-ID: <392818.patch.dd9f7c492b55@nixpkgs.nixlore.dev>
In-Reply-To: <392818@nixpkgs.nixlore.dev>
References: <392818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392818/commits/dd9f7c492b55220696e658e2c30af7b62070927a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bilelmoussaoui/oo7/compare/0.4.0...0.4.3

Changelog: https://github.com/bilelmoussaoui/oo7/releases/tag/0.4.3
(cherry picked from commit 9d70afb7989303180e9b8f8851b3888785f270c5)
---
 pkgs/by-name/oo/oo7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index dfceda909efa..a8423aafa988 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "oo7";
-  version = "0.4.0";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "bilelmoussaoui";
     repo = "oo7";
     rev = version;
-    hash = "sha256-4QEFlQJt2qMf1SxP4OUP2rkmx6OjvNJ/tibuwZLRwus=";
+    hash = "sha256-P20hxwTT/O4o+Z1LnXJJkeEHv1IILfj4/pPMNde55mY=";
   };
 
   # TODO: this won't cover tests from the client crate
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
   buildAndTestSubdir = "cli";
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-WqEHYywkFcHyoT55IuTFt5tfeeEtVhNc7VhuEc0nFfk=";
+  cargoHash = "sha256-VNgbdvX5ttW+/V2Zzkd3rGIjVe1ENRE6WLg7M48ij7o=";
 
   nativeBuildInputs = [ pkg-config ];
 
