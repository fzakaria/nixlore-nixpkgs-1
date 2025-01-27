From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n98-magerun: switch to buildComposerProject2
Date: Mon, 27 Jan 2025 09:54:45 +0000
Message-ID: <377265.patch.86e93f9cfd3d@nixpkgs.nixlore.dev>
In-Reply-To: <377265@nixpkgs.nixlore.dev>
References: <377265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377265/commits/86e93f9cfd3d6781a7a5911e2bbaea3dffd153d4
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n9/n98-magerun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/n9/n98-magerun/package.nix b/pkgs/by-name/n9/n98-magerun/package.nix
index c7012f32b1eb..52786701b49a 100644
--- a/pkgs/by-name/n9/n98-magerun/package.nix
+++ b/pkgs/by-name/n9/n98-magerun/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-php81.buildComposerProject (finalAttrs: {
+php81.buildComposerProject2 (finalAttrs: {
   pname = "n98-magerun";
   version = "2.3.0";
 
@@ -16,7 +16,7 @@ php81.buildComposerProject (finalAttrs: {
     hash = "sha256-/RffdYgl2cs8mlq4vHtzUZ6j0viV8Ot/cB/cB1dstFM=";
   };
 
-  vendorHash = "sha256-n608AY6AQdVuN3hfVQk02vJQ6hl/0+4LVBOsBL5o3+8=";
+  vendorHash = "sha256-huYLbqJaxeSST2WGcSdk4gR3d3KWSkIK/6tzVpCw0oQ=";
 
   passthru.updateScript = nix-update-script {
     # Excludes 1.x versions from the Github tags list
