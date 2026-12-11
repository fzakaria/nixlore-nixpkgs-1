From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmpd: 0.19.0 -> 0.19.1
Date: Fri, 11 Dec 2026 17:17:36 +0000
Message-ID: <600914.patch.b7cdd19b605d@nixpkgs.nixlore.dev>
In-Reply-To: <600914@nixpkgs.nixlore.dev>
References: <600914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600914/commits/b7cdd19b605d0d7bbdb70a05805f31d8ab65a6b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 981ac7c2edd8ac936d8a753e3f34c27f584cf613)
---
 pkgs/by-name/rm/rmpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rm/rmpd/package.nix b/pkgs/by-name/rm/rmpd/package.nix
index 0fbb1897081b..67ad58575dac 100644
--- a/pkgs/by-name/rm/rmpd/package.nix
+++ b/pkgs/by-name/rm/rmpd/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rmpd";
-  version = "0.19.0";
+  version = "0.19.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "M0Rf30";
     repo = "rmpd";
     tag = finalAttrs.version;
-    hash = "sha256-fjOD3W8VSA1smFhMP3iqSsz9+9zthwi/kFeGmyNuBMA=";
+    hash = "sha256-n6miRQCFYNibBJoAI70QC/6Z1JHxCxkACXW3X5utte8=";
   };
 
-  cargoHash = "sha256-kfgkZovTA4DAuVEywMhzhM0ezDz1ZCDVLhbVZfF7j0Y=";
+  cargoHash = "sha256-F4SBRpkA+QfOcBnoBvdb7vGynvxzS5X3q7IUVOkhndY=";
 
   postPatch = ''
     rm .cargo/config.toml
