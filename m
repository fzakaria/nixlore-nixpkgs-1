From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer: 5.0.5 -> 5.0.6
Date: Fri, 28 Mar 2025 15:53:24 +0000
Message-ID: <394036.patch.277f4ea2b397@nixpkgs.nixlore.dev>
In-Reply-To: <394036@nixpkgs.nixlore.dev>
References: <394036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394036/commits/277f4ea2b397798efc231619949de95e64962716
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vrana/adminer/compare/v5.0.5...v5.0.6
---
 pkgs/by-name/ad/adminer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index 5b6f94424f6f..b9d7020b0010 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -8,13 +8,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.0.5";
+  version = "5.0.6";
   pname = "adminer";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
     url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
-    hash = "sha256-7VAy9bE9dUZpkKtRMUa/boA6NlfZ7tBT/2x1POtazoM=";
+    hash = "sha256-0isui2gHcnMC9A+QLVb9BHJoOXzEYcDQplVU1iPbMFc=";
   };
 
   nativeBuildInputs = [
