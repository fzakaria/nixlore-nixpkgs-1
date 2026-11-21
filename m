From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.docker.docker: 0.18.0 -> 0.19.2
Date: Sat, 21 Nov 2026 13:03:16 +0000
Message-ID: <591290.patch.283c16bfe1ac@nixpkgs.nixlore.dev>
In-Reply-To: <591290@nixpkgs.nixlore.dev>
References: <591290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591290/commits/283c16bfe1ac44f1290f32f8ab7fd35d0f7c74e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/docker.docker/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix b/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
index 2abc84aba7d9..fefd88036f00 100644
--- a/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
@@ -7,15 +7,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-jfjd2V7IJ4GQlz/pXmrY/LlBjQ2qtlsQV4ZRD8RiWTg=";
+      hash = "sha256-tJYg0HXRJUkczDHhv83n6iYVwL1FugZUqwkYgUHIfMs=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-ugluaghNNZ/VrQORVIhc0Fuv3rHo++LO3Uwg2ujmsQc=";
+      hash = "sha256-/58ECcIkpWS/3XsDRJMH2rulqlk9U7x+h++g41Lp7LA=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-6NhhAhE+r3m5tY1eR8ibKeMivmCqPooAt2rkWjWkv2w=";
+      hash = "sha256-bo3RhfIh/2fX10pyJG1ZwJmTTlDejE+supcziKYkD6s=";
       arch = "darwin-arm64";
     };
   };
@@ -29,7 +29,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     publisher = "docker";
     name = "docker";
-    version = "0.18.0";
+    version = "0.19.2";
   };
 
   meta = {
