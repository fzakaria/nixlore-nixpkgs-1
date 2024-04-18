From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] update hashes
Date: Thu, 18 Apr 2024 10:40:07 +0000
Message-ID: <305026.patch.07a75ccd55d9@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/07a75ccd55d97571960f6251570832dacc258842
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 2 +-
 pkgs/by-name/ve/vesktop/package.nix               | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index a78b41720ddc..3dcefa500a3f 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     dontFixup = true;
     outputHashMode = "recursive";
     outputHash = {
-      x86_64-linux = "sha256-eY4n8XN+ItCqECUe/L96qQ412fiwekGqTuLW4GphBnw=";
+      x86_64-linux = "sha256-GlbuAiotBISegpmbTlz9uXc84hwiD5Ei6WCdIVpu2UQ=";
       aarch64-linux = "sha256-MZzuqGhmxbDOCMzBP9jHOPrHk6ENusvyX7iDyaq+lD4=";
       x86_64-darwin = lib.fakeHash;
       aarch64-darwin = lib.fakeHash;
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 1eea2f2a52d5..8108b41f6fee 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       dontBuild = true;
       dontFixup = true;
       outputHashMode = "recursive";
-      outputHash = "sha256-Sh13osBeckKcaKVinHFhnJkqbVHBbiVi4M7wpIN8vdo=";
+      outputHash = "sha256-QGFnMDqCIP7vIBY1CpwYrYM41P0rkCMDIXsrKWnDD+U=";
     };
 
   nativeBuildInputs = [
