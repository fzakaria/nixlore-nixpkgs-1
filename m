From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] omp: 19.1.1 -> 19.2.1
Date: Fri, 11 Dec 2026 14:15:19 +0000
Message-ID: <600830.patch.c3e124d8e74d@nixpkgs.nixlore.dev>
In-Reply-To: <600830@nixpkgs.nixlore.dev>
References: <600830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600830/commits/c3e124d8e74d5f485a3d924047c3987524f0c83a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.2.1

(cherry picked from commit 42676ba6273e3ccc55a5c7a2865a923f359872e3)
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 2fe34462487e..13d92d333ad3 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -34,7 +34,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.1.1";
+  version = "19.2.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NcYk0wu54+NmwsumDgRgDrsh5ZlbaQ2NJHgS90cxskw=";
+    hash = "sha256-eAS8dfeVmTOG/4vhVtK1ATblh2TfSdp8JTPWZ1Y0Siw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-i3KsqsSJHAGbamHfsF/FVdvXkXN9B/qoKcgAjz9TJ9I=";
+    hash = "sha256-JgeCMcBV1TMYJ6uJh5iA9UR8/hduPGL+Y/gOCDGOPLs=";
   };
 
   postPatch = ''
