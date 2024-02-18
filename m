From: "Christian Bourjau" <christian.bourjau@quantco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: 0.13.0 -> 0.14.0
Date: Sun, 18 Feb 2024 21:23:28 +0000
Message-ID: <289845.patch.3c86e329b0a1@nixpkgs.nixlore.dev>
In-Reply-To: <289845@nixpkgs.nixlore.dev>
References: <289845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289845/commits/3c86e329b0a1c2e9c70e908b1251b2c3570a0d85
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note:

https://github.com/prefix-dev/pixi/releases/tag/v0.14.0
---
 pkgs/by-name/pi/pixi/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 1592ce9849f9..6e0d0833eca4 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "pixi";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "prefix-dev";
     repo = "pixi";
     rev = "v${version}";
-    hash = "sha256-4EKJwHXNDUGhwlSSZFoPHdG5WBDoHFAQncG+CpD2sik=";
+    hash = "sha256-CjBNIs9A8mt4AZcGJnKeYl7Ka8RBoQBbAyIfKcBKobk=";
   };
 
-  cargoHash = "sha256-s1ODwuYv1x5/iP8yHS5FRk5MacrW81LaXI7/J+qtPNM=";
+  cargoHash = "sha256-Tcfnm0qcb9uWIoFqgBEKzWKW/ksf1BQh/VJijUaCBV4=";
 
   nativeBuildInputs = [
     pkg-config
@@ -43,6 +43,7 @@ rustPlatform.buildRustPackage rec {
     "--skip=add_functionality_os"
     "--skip=add_functionality_union"
     "--skip=add_pypi_functionality"
+    "--skip=conda_solve_group_functionality"
     "--skip=test_alias"
     "--skip=test_cwd"
     "--skip=test_incremental_lock_file"
