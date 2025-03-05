From: "Builditluc" <git@builditluc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youki: 0.5.1 -> 0.5.2
Date: Wed, 05 Mar 2025 12:34:11 +0000
Message-ID: <387281.patch.69f4e479da22@nixpkgs.nixlore.dev>
In-Reply-To: <387281@nixpkgs.nixlore.dev>
References: <387281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387281/commits/69f4e479da22b8d6e746259aca875a56314bc61e
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containers/youki/compare/v0.5.1...v0.5.2

Changelog: https://github.com/containers/youki/releases/tag/v0.5.2
---
 pkgs/by-name/yo/youki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/youki/package.nix b/pkgs/by-name/yo/youki/package.nix
index 0abce5e40818..3bda83d3a1b1 100644
--- a/pkgs/by-name/yo/youki/package.nix
+++ b/pkgs/by-name/yo/youki/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "youki";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-cybh83mbTG5V1vb5WDWh0uozJa3fha2ciTGMvHOaEQk=";
+    hash = "sha256-w8NCAjOLkb2vJYgtB5gAqvtNGnD/1TRc3KmoEygJNbQ=";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-7kiQNiOJrn1wQorzSXLcwTZLAImPw2SFOdteG9hibZ0=";
+  cargoHash = "sha256-eSAXx/OKwIb1v684TNhVym5CM8tlkJzAFxT+1NCY7Yw=";
 
   meta = with lib; {
     description = "Container runtime written in Rust";
