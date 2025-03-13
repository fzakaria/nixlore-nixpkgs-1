From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] akkoma: remove unused rec
Date: Thu, 13 Mar 2025 17:18:40 +0000
Message-ID: <389560.patch.6dddd1c39199@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560/commits/6dddd1c391998e910f3b272428ebb47499139728
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cceae71bd2e9198cc85b7a70ee43ee31bd5bb315)
---
 pkgs/servers/akkoma/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index c4ac00fdd951..a3847bb9a746 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -89,7 +89,7 @@ beamPackages.mixRelease rec {
           postInstall = "mv priv/* $out/lib/erlang/lib/${name}-${version}/priv/";
         };
 
-        concurrent_limiter = beamPackages.buildMix rec {
+        concurrent_limiter = beamPackages.buildMix {
           name = "concurrent_limiter";
           version = "0.1.1";
 
@@ -102,7 +102,7 @@ beamPackages.mixRelease rec {
           };
         };
 
-        elasticsearch = beamPackages.buildMix rec {
+        elasticsearch = beamPackages.buildMix {
           name = "elasticsearch";
           version = "1.0.1";
 
@@ -115,7 +115,7 @@ beamPackages.mixRelease rec {
           };
         };
 
-        mfm_parser = beamPackages.buildMix rec {
+        mfm_parser = beamPackages.buildMix {
           name = "mfm_parser";
           version = "0.1.0";
 
@@ -135,7 +135,7 @@ beamPackages.mixRelease rec {
           patchPhase = mimeTypePatchPhase;
         };
 
-        search_parser = beamPackages.buildMix rec {
+        search_parser = beamPackages.buildMix {
           name = "search_parser";
           version = "0.1.0";
 
@@ -149,7 +149,7 @@ beamPackages.mixRelease rec {
           beamDeps = with final; [ nimble_parsec ];
         };
 
-        temple = beamPackages.buildMix rec {
+        temple = beamPackages.buildMix {
           name = "temple";
           version = "0.9.0-rc.0";
 
@@ -180,7 +180,7 @@ beamPackages.mixRelease rec {
           dontUseCmakeConfigure = true;
         };
 
-        http_signatures = beamPackages.buildMix rec {
+        http_signatures = beamPackages.buildMix {
           name = "http_signatures";
           version = "0.1.3";
 
