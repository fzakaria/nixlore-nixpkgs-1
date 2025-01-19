From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tegola:_0.21.0_=E2=86=92_0.21.2?=
Date: Sun, 19 Jan 2025 04:11:16 +0000
Message-ID: <374957.patch.47a666c93348@nixpkgs.nixlore.dev>
In-Reply-To: <374957@nixpkgs.nixlore.dev>
References: <374957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374957/commits/47a666c93348704beafe7eae3a63bf3cb13a52ad
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tegola/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tegola/package.nix b/pkgs/by-name/te/tegola/package.nix
index 5ec1f983e343..00ca64faf802 100644
--- a/pkgs/by-name/te/tegola/package.nix
+++ b/pkgs/by-name/te/tegola/package.nix
@@ -5,13 +5,13 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.21.0";
+  version = "0.21.2";
 
   src = fetchFromGitHub {
     owner = "go-spatial";
     repo = "tegola";
     tag = "v${version}";
-    hash = "sha256-EXCh+5t2+7j/huIKUWOqG7u+Lo4eziyvPkDGpw3xaO8=";
+    hash = "sha256-aJCxxeewOm7DOHmehnsDKoQPwPnUMsjVit41ccY6tLg=";
   };
 
   frontend = buildNpmPackage {
@@ -20,7 +20,7 @@ let
 
     src = "${src}/ui";
 
-    npmDepsHash = "sha256-rhUdWt1X5/F0uvT8gI1T9ei6Y+HK1tKj2fuTKlMAwJk=";
+    npmDepsHash = "sha256-DHJ+l3ceLieGG97kH1ri+7yZAv7R2lVYRdBhjXCy/iM=";
 
     installPhase = ''
       cp -r dist $out
