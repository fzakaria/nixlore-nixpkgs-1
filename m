From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rage: 0.11.0 -> 0.11.1
Date: Wed, 18 Dec 2024 16:47:14 +0000
Message-ID: <366224.patch.93855111efb5@nixpkgs.nixlore.dev>
In-Reply-To: <366224@nixpkgs.nixlore.dev>
References: <366224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366224/commits/93855111efb5d851eb47107ab193e7b847536b44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/str4d/rage/compare/v0.11.0...v0.11.1

Changelog: https://github.com/str4d/rage/blob/v0.11.1/rage/CHANGELOG.md
(cherry picked from commit a0c8eae02c5842b659fa410d41181abcf9405735)
---
 pkgs/by-name/ra/rage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
index d7853cda2f63..35b74c1e6e64 100644
--- a/pkgs/by-name/ra/rage/package.nix
+++ b/pkgs/by-name/ra/rage/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rage";
-  version = "0.11.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "str4d";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-4ongCmO88IJjUPz35jOOpG4XpfVGYdA3GR2w3E/h+M4=";
+    hash = "sha256-aZs1iqfpsiMuhxXNqRatpKD99eDBCsWHk4OPpnnaB70=";
   };
 
-  cargoHash = "sha256-Nhm6xn7Upc9m+sTU9Pw3NGdpvwHvb4JGN6CQuMykILo=";
+  cargoHash = "sha256-2cbW5GexETIjDzKjeYB7my3Q7Ev5fRrWh8eaBYZLmGM=";
 
   nativeBuildInputs = [
     installShellFiles
