From: "Uwe Schlifkowitz" <supertuwe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tera-cli: 0.4.0 -> 0.5.0
Date: Sat, 08 Feb 2025 18:24:56 +0000
Message-ID: <380420.patch.a902b13ea02c@nixpkgs.nixlore.dev>
In-Reply-To: <380420@nixpkgs.nixlore.dev>
References: <380420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380420/commits/a902b13ea02cb370763687f4e935bd63a52075ee
X-GitHub-Login: 365tuwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tera-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tera-cli/package.nix b/pkgs/by-name/te/tera-cli/package.nix
index 2b9f6077c088..66429fa08504 100644
--- a/pkgs/by-name/te/tera-cli/package.nix
+++ b/pkgs/by-name/te/tera-cli/package.nix
@@ -5,17 +5,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "tera-cli";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "chevdor";
     repo = "tera-cli";
     rev = "v${version}";
-    hash = "sha256-mYFvqzSnTljzRbb9W4/hY7fOO35UF31P5M49JkM58R8=";
+    hash = "sha256-TN3zkxZC0Y9lev2wmvzwyLU+t4rNwut/dQILIA7+qbw=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-7UKdnq5xmkO95Sf9YR3LqS2RoUYGbvWqRYUXNQXfkf0=";
+  cargoHash = "sha256-+qf/MlifpVXzDpADJoTqxU40wDntcPu+bW7eq6/iubk=";
 
   meta = with lib; {
     description = "Command line utility to render templates from json|toml|yaml and ENV, using the tera templating engine";
