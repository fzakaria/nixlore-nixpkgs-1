From: "Stefan Visser" <stefan.visser@apm-ecampus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.minify-html: 0.15.0 -> 0.16.4
Date: Tue, 25 Mar 2025 12:00:05 +0000
Message-ID: <393059.patch.628ad9a59ff8@nixpkgs.nixlore.dev>
In-Reply-To: <393059@nixpkgs.nixlore.dev>
References: <393059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393059/commits/628ad9a59ff829cb51804b98d9c8e21bb96daed6
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wilsonzlin/minify-html/compare/v0.15.0...v0.16.4

Changelog: https://github.com/wilsonzlin/minify-html/blob/v0.16.4/CHANGELOG.md
---
 pkgs/development/python-modules/minify-html/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/minify-html/default.nix b/pkgs/development/python-modules/minify-html/default.nix
index 4d3c20ef6232..d2e9eba7cf2f 100644
--- a/pkgs/development/python-modules/minify-html/default.nix
+++ b/pkgs/development/python-modules/minify-html/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "minify-html";
-  version = "0.15.0";
+  version = "0.16.4";
 
   pyproject = true;
 
@@ -15,13 +15,13 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "minify_html";
-    hash = "sha256-z0w2tvmvOwkBvSoKKds7CcDN8MONPd4o5oNbzg9gXTc=";
+    hash = "sha256-3UjI/5ZhoQNHYkAqdBGzFohnqXP4/Hiwn2foGCC2TSI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-f93gKKQRkjxQJ49EK/0UI+BzFEa6iSfDX/0gNysSDmc=";
+    hash = "sha256-NLPei6ajR55mLyFhsjzUpXB/TsqqeDvP8yKE74t0ufk=";
   };
 
   nativeBuildInputs = with rustPlatform; [
