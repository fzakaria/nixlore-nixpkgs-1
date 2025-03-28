From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailspin: 4.0.0 -> 5.4.3
Date: Fri, 28 Mar 2025 14:45:12 +0000
Message-ID: <394019.patch.47ebc67fae7d@nixpkgs.nixlore.dev>
In-Reply-To: <394019@nixpkgs.nixlore.dev>
References: <394019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394019/commits/47ebc67fae7db64e92d1738f7a43891b6ee0e8b7
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bensadeh/tailspin/releases/tag/5.0.0
https://github.com/bensadeh/tailspin/releases/tag/5.1.0
https://github.com/bensadeh/tailspin/releases/tag/5.2.0
https://github.com/bensadeh/tailspin/releases/tag/5.2.1
https://github.com/bensadeh/tailspin/releases/tag/5.3.0
https://github.com/bensadeh/tailspin/releases/tag/5.4.0
https://github.com/bensadeh/tailspin/releases/tag/5.4.1
https://github.com/bensadeh/tailspin/releases/tag/5.4.2
https://github.com/bensadeh/tailspin/releases/tag/5.4.3

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/ta/tailspin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
index 79c6a87bfd85..d470064d2635 100644
--- a/pkgs/by-name/ta/tailspin/package.nix
+++ b/pkgs/by-name/ta/tailspin/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tailspin";
-  version = "4.0.0";
+  version = "5.4.3";
 
   src = fetchFromGitHub {
     owner = "bensadeh";
     repo = "tailspin";
     tag = finalAttrs.version;
-    hash = "sha256-5VbxQDK69If5N8EiS8sIKNqHkCAfquOz8nUS7ynp+nA=";
+    hash = "sha256-Y0qMmSFfCXP8jErecVFgzle7USus14kOPlj+n22QZAo=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-QkdnmeXor2K0c5m/TV5hYl1oSPWpykPfZy/ZRqFUt1s=";
+  cargoHash = "sha256-9FLMvdOxXEEe6P0toc8WaRIHvtt24SA1Au+PXb/bYOM=";
 
   postPatch = ''
     substituteInPlace tests/utils.rs --replace-fail \
