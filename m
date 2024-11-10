From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dprint: 0.47.2 -> 0.47.5
Date: Sun, 10 Nov 2024 12:05:39 +0000
Message-ID: <354977.patch.4155ccc122bb@nixpkgs.nixlore.dev>
In-Reply-To: <354977@nixpkgs.nixlore.dev>
References: <354977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354977/commits/4155ccc122bb63eddb310b279ad577b87046f081
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dprint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/dprint/default.nix b/pkgs/development/tools/dprint/default.nix
index e39f4251843b..910d19d89c4a 100644
--- a/pkgs/development/tools/dprint/default.nix
+++ b/pkgs/development/tools/dprint/default.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "dprint";
-  version = "0.47.2";
+  version = "0.47.5";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-zafRwiXfRACT6G408pXLCk7t6akabOs1VFLRF9SeNWI=";
+    hash = "sha256-1TfROcng9hF8j2PR+LEXNWnIKLapTPU1QunoCi5NxhI=";
   };
 
-  cargoHash = "sha256-86ecnwDDVvgXgBBodP2rSZOn+R52Jap8RCKILttGOn8=";
+  cargoHash = "sha256-EliiKKRt+7IMPR8+0OWn+YKizPT9SZjVALAdbwi301w=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     CoreFoundation
