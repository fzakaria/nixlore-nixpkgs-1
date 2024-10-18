From: "Krisztian Szabo" <thenonameguy24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemamap: 0.4.0 -> 0.4.3
Date: Fri, 18 Oct 2024 11:08:43 +0000
Message-ID: <349511.patch.44cb9e293721@nixpkgs.nixlore.dev>
In-Reply-To: <349511@nixpkgs.nixlore.dev>
References: <349511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349511/commits/44cb9e293721c59ada40019feb25eff168df7010
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemamap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/schemamap/package.nix b/pkgs/by-name/sc/schemamap/package.nix
index f8f0e962b020..b3999fce965c 100644
--- a/pkgs/by-name/sc/schemamap/package.nix
+++ b/pkgs/by-name/sc/schemamap/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "0.4.0";
+  version = "0.4.3";
 in
 rustPlatform.buildRustPackage rec {
   pname = "schemamap";
@@ -19,12 +19,12 @@ rustPlatform.buildRustPackage rec {
     owner = "schemamap";
     repo = "schemamap";
     rev = "v${version}";
-    hash = "sha256-L5p7Kh5sQAlDHrXgWUuiYZb3sV0Mp2ODEOMQsaB0iMs=";
+    hash = "sha256-YR7Ucd8/Z1hOUNokmfSVP2ZxDL7qLb6SZ86/S7V/GKk=";
   };
 
   sourceRoot = "${src.name}/rust";
 
-  cargoHash = "sha256-rwAujQC/zV5nH5YQdjPRyf1L7SYSbdS3FJ5SAVMlhRE=";
+  cargoHash = "sha256-iq1/8oWVgiqdYfmJKzrIe9gkCz7fDw08QcaQgfd7vuo=";
 
   buildInputs =
     [ openssl ]
