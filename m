From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swww: 0.10.0-unstable-2025-05-27 -> 0.10.1
Date: Sat, 31 May 2025 09:29:02 +0000
Message-ID: <412629.patch.976e5cb464a4@nixpkgs.nixlore.dev>
In-Reply-To: <412629@nixpkgs.nixlore.dev>
References: <412629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412629/commits/976e5cb464a460a463e9ca64293d9ec3043e572a
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LGFae/swww/releases/tag/v0.10.1
Diff: https://github.com/LGFae/swww/compare/800619eb70c0f4293a5b449103f55a0a3cfe2963...v0.10.1
---
 pkgs/by-name/sw/swww/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
index ee26b51a9786..f45d9c276390 100644
--- a/pkgs/by-name/sw/swww/package.nix
+++ b/pkgs/by-name/sw/swww/package.nix
@@ -13,19 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swww";
-  version = "0.10.0-unstable-2025-05-27";
+  version = "0.10.1";
 
-  # Fixes build for locating wayland.xml, go back to regular tagged releases at next version bump
-  # https://codeberg.org/LGFae/waybackend/issues/2
   src = fetchFromGitHub {
     owner = "LGFae";
     repo = "swww";
-    rev = "800619eb70c0f4293a5b449103f55a0a3cfe2963";
-    hash = "sha256-zkw1r2mmICkplgXTyN6GckTy0XEBAEoz4H1VQuP8eMU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HEocjIsij9k4NjcmI8YRW6yzrYh+i3XN9YkRTr5fzDE=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-L2mbQJ0dAiB8+NOATnrPhVrjHvE5zjA1frhPbLUJ3sI=";
+  cargoHash = "sha256-muWY99OtzG0AumbKpYoxNSjhXHYmkiwElVUdp2zE8a0=";
 
   buildInputs = [
     lz4
