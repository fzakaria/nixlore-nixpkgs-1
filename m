From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/35] cosmic-screenshot: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:40 +0000
Message-ID: <599787.patch.31aa52ecc885@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/31aa52ecc885671c69bec910710964fed38b0894
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112040.71x81k41cZOOGWU8kjkAHrmFJlx2CIuSyCVJPExI17A@z>

Diff: https://github.com/pop-os/cosmic-screenshot/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit d507ac4cd409a3bacc6d3f50588f40c4ab9fdfde)
---
 pkgs/by-name/co/cosmic-screenshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-screenshot/package.nix b/pkgs/by-name/co/cosmic-screenshot/package.nix
index 74b9a77201ab..95638fa6bb30 100644
--- a/pkgs/by-name/co/cosmic-screenshot/package.nix
+++ b/pkgs/by-name/co/cosmic-screenshot/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-screenshot";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-screenshot";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-LbKSj+pNY4ysfYJ4nsISo3VEtppNO9HW+dYtRagGkiA=";
+    hash = "sha256-C7SXk2pH+v5eyCAMINlEuYz7CXx6bnfFvf+mi2urQ8M=";
   };
 
-  cargoHash = "sha256-gkXcv57yCtAj1FIAcIIfwzifpTJrQ6jnOnwaaMibyNs=";
+  cargoHash = "sha256-9qpUoiJaVCG0z/nQ8lOEiay+TzODtCXfhTjIYq3gPCM=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
