From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vitejs: 7.3.1 -> 8.4.1 (#596266, #534490, #507899, #507928, #507908)
Date: Sat, 12 Dec 2026 11:57:08 +0000
Message-ID: <601291.patch.6d9a54b639ec@nixpkgs.nixlore.dev>
In-Reply-To: <601291@nixpkgs.nixlore.dev>
References: <601291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601291/commits/6d9a54b639ec17c704bdb60652b2ca4431a4931c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 3a9dff64e33c18b37211ed99d590e8ea2b7ac5d0)
---
 pkgs/by-name/vi/vitejs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
index 2d3482dc30bb..26c19112bcea 100644
--- a/pkgs/by-name/vi/vitejs/package.nix
+++ b/pkgs/by-name/vi/vitejs/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_10,
+  pnpm_12,
   nodejs_24,
   makeWrapper,
   pnpmConfigHook,
@@ -11,20 +11,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vitejs";
-  version = "7.3.1";
+  version = "8.4.1";
 
   src = fetchFromGitHub {
     owner = "vitejs";
     repo = "vite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ewtFvWeNFb6LowvA83p53+ilsMDugLzXK1I63lhZUAU=";
+    hash = "sha256-msKMVg3+trO2SuUIlUGuHzqS3S2jUOey1sIaEQQeQ1U=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     nodejs_24
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
   ];
 
   pnpmWorkspaces = [ "vite" ];
@@ -35,9 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    pnpm = pnpm_10;
+    pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-YyR1avmsfU0JhvJw7tr6nQN6cKRLKzDfMBmAn+4RNm0=";
+    hash = "sha256-DSYbfF5BUJH4jNmxH6/+7YtPf8JxZ9fOj9J0Wem+13o=";
   };
 
   buildPhase = ''
