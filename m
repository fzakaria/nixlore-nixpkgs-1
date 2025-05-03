From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] rojo: 7.5.0 -> 7.5.1
Date: Sat, 03 May 2025 15:41:26 +0000
Message-ID: <403942.patch.3587cd3e4624@nixpkgs.nixlore.dev>
In-Reply-To: <403942@nixpkgs.nixlore.dev>
References: <403942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403942/commits/3587cd3e4624a8300364295c6ce43f455be5564c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rojo-rbx/rojo/releases/tag/v7.5.1

Diff: https://github.com/rojo-rbx/rojo/compare/v7.5.0...v7.5.1
---
 pkgs/by-name/ro/rojo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rojo/package.nix b/pkgs/by-name/ro/rojo/package.nix
index b9ffe39d18c7..98ba0af5c25d 100644
--- a/pkgs/by-name/ro/rojo/package.nix
+++ b/pkgs/by-name/ro/rojo/package.nix
@@ -9,18 +9,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rojo";
-  version = "7.5.0";
+  version = "7.5.1";
 
   src = fetchFromGitHub {
     owner = "rojo-rbx";
     repo = "rojo";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-aCwQ07z7MhBS4C03npwjQOmfJXwD7trYo/upT3GAkHU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-awMio62guyP5qZH4i5hwXV5re6o45HDwqIJb3Dd71Is=";
     fetchSubmodules = true;
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-naItqyJaIxFZuswbrE8RZqMffGy1MaIa0RX9RLOWmyw=";
+  cargoHash = "sha256-iWRjXC+JaBA/z2eOHiiqFFtS2gug5/hkIpYrPdHyux0=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
