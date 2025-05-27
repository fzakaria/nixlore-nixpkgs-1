From: "as3ii" <as3ii777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joshuto: 0.9.8-unstable-2024-07-20 -> 0.9.9
Date: Tue, 27 May 2025 21:07:10 +0000
Message-ID: <411534.patch.34561f419029@nixpkgs.nixlore.dev>
In-Reply-To: <411534@nixpkgs.nixlore.dev>
References: <411534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411534/commits/34561f41902952d36ffaedfb35a9c0a95b9f4219
X-GitHub-Login: as3ii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kamiyaa/joshuto/releases/tag/v0.9.9
---
 pkgs/by-name/jo/joshuto/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/joshuto/package.nix b/pkgs/by-name/jo/joshuto/package.nix
index 72e1c48a3d94..8ee2f19fd5b2 100644
--- a/pkgs/by-name/jo/joshuto/package.nix
+++ b/pkgs/by-name/jo/joshuto/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "joshuto";
-  version = "0.9.8-unstable-2024-07-20";
+  version = "0.9.9";
 
   src = fetchFromGitHub {
     owner = "kamiyaa";
     repo = "joshuto";
-    rev = "d10ca32f8a2fea1afb6a5466b7dd29513066c996";
-    hash = "sha256-T5NfPPl8bAp3pcY1A7Dm37wC3+xrtYdoGEe4QOYgwUw=";
+    rev = "v${version}";
+    hash = "sha256-hfu3Verbrq0to3I5/gX6ZhVr7ewjHNamzvaUcmcUIRU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-By7vwdNocNDQAbeD6CUcp0OOlqs5oZ2WLdE4VHSh3cI=";
+  cargoHash = "sha256-K/++/NdOLSvhxQ8LBS+jnthCRJxScoOjWSp7pmfHVaQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
