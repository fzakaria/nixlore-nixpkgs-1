From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orz: 1.6.2 -> 1.6.2-unstable-2024-11-08
Date: Sat, 25 Jan 2025 11:15:48 +0000
Message-ID: <376659.patch.a76855f538c4@nixpkgs.nixlore.dev>
In-Reply-To: <376659@nixpkgs.nixlore.dev>
References: <376659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376659/commits/a76855f538c487c23b2d910b3943c1569724f65b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last upstream release was in 2020.  Untested, but required for
fetchCargoVendor compatibility.
---
 pkgs/by-name/or/orz/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/or/orz/package.nix b/pkgs/by-name/or/orz/package.nix
index 6acd6736266d..3c460dc674d5 100644
--- a/pkgs/by-name/or/orz/package.nix
+++ b/pkgs/by-name/or/orz/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "orz";
-  version = "1.6.2";
+  version = "1.6.2-unstable-2024-11-08";
 
   src = fetchFromGitHub {
     owner = "richox";
     repo = "orz";
-    rev = "v${version}";
-    hash = "sha256-Yro+iXlg18Pj/AkU4IjvgA88xctK65yStfTilz+IRs0=";
+    rev = "c828a50f18a309d4715741056db74941e6a98867";
+    hash = "sha256-PVso4ufBwxhF1yhzIkIwSbRJdnH9h8gn3nreWQJDMn4=";
   };
 
-  cargoHash = "sha256-aUsRbIajBP6esjW7Wj7mqIkbYUCbZ2GgxjRXMPTnHYg=";
+  cargoHash = "sha256-xCPj8GPTO168g9tg75qfkUtGbDCmyFDP4c/gygpEMXE=";
 
   outputs = [
     "out"
