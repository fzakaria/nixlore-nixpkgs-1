From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bacon: 3.26.0 -> 3.27.0
Date: Sat, 12 Dec 2026 18:03:20 +0000
Message-ID: <601447.patch.29ba96d5178f@nixpkgs.nixlore.dev>
In-Reply-To: <601447@nixpkgs.nixlore.dev>
References: <601447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601447/commits/29ba96d5178f51001b65385c078d2f1d514b01ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Canop/bacon/compare/v3.26.0...v3.27.0

Changelog: https://github.com/Canop/bacon/blob/v3.27.0/CHANGELOG.md
---
 pkgs/by-name/ba/bacon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
index 208d89f456f3..3b3bfb72e674 100644
--- a/pkgs/by-name/ba/bacon/package.nix
+++ b/pkgs/by-name/ba/bacon/package.nix
@@ -27,17 +27,17 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bacon";
-  version = "3.26.0";
+  version = "3.27.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "bacon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PFPHGY8akIZntz/LHUyQph6c+YD4OlppAPd3ols8Htg=";
+    hash = "sha256-G7eqk/KLM9qNnd6EeETovcpFxlHoDJrkdl8uAZpEVFY=";
   };
 
-  cargoHash = "sha256-Sl7122Z8irYPVTGUlkwTyrt/f3ZCPlLJG6GP+C7ENGM=";
+  cargoHash = "sha256-LdGgAoz7HpO901NYqgHUxH1nwmFe1H8Dyo3a9M+kIQk=";
 
   buildFeatures = lib.optionals withSound [
     "sound"
