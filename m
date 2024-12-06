From: "Saeverix" <email@github.vries.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resources: 1.6.0 -> 1.7.0
Date: Fri, 06 Dec 2024 02:48:53 +0000
Message-ID: <362291.patch.9cf937e9d905@nixpkgs.nixlore.dev>
In-Reply-To: <362291@nixpkgs.nixlore.dev>
References: <362291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362291/commits/9cf937e9d9050a6c86e0c34732b8dec6c3795f21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nokyan/resources/compare/refs/tags/v1.6.0...v1.7.0

Changelog: https://github.com/nokyan/resources/releases/tag/v1.7.0
(cherry picked from commit 485abf95896f8dec3f3656d34c12e5f42ea43d0e)
---
 pkgs/by-name/re/resources/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index da4338e56e9b..080abee14620 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -20,19 +20,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "resources";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "nokyan";
     repo = "resources";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-RYpPg9dEasHkXF2eHpeCze5j0FC1+9/J0e2lRw8AdKc=";
+    hash = "sha256-mnOpWVJTNGNdGd6fMIZl3AOF4NbtMm1XS8QFqfAF/18=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit (finalAttrs) src;
     name = "resources-${finalAttrs.version}";
-    hash = "sha256-zliLpmunlxRsWv9N8AswVoRqcNy5PuI5NzNjaXyTiGk=";
+    hash = "sha256-vIqtKJxKQ/mHFcB6IxfX27Lk2ID/W+M4hQnPB/aExa4=";
   };
 
   nativeBuildInputs = [
