From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] immich: 1.125.7 -> 1.126.1
Date: Thu, 27 Feb 2025 06:11:48 +0000
Message-ID: <385479.patch.6d4d031c99f7@nixpkgs.nixlore.dev>
In-Reply-To: <385479@nixpkgs.nixlore.dev>
References: <385479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385479/commits/6d4d031c99f7d0a64c8dc3ee7eb61f9bb7c0d8bd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/refs/tags/v1.125.7...v1.126.1

Changelog: https://github.com/immich-app/immich/releases/tag/v1.126.0
(cherry picked from commit 0c60920eb5ff9b8c30ad45495cb7610b53e6a2b9)
---
 pkgs/by-name/im/immich/sources.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index 7e2d317c5608..01e73c01ac11 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,22 +1,22 @@
 {
-  "version": "1.125.7",
-  "hash": "sha256-xXxLSfJgdBprDloJwjqLssux/M9+sOyyrzoqGp/dfOM=",
+  "version": "1.126.1",
+  "hash": "sha256-sUdnuO/FhTCpYEqeJ5DTL4AQZC1Li990M2viWPCxnFc=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-rAL+0GxC/GrgWwc5Z0hsJwInpQ/Afk+O2Pwz+I8vtk0=",
-      "version": "2.2.48"
+      "npmDepsHash": "sha256-Al2cA4Fqn4IFMDyvoaRpxuAqbiwN9uP16RGapIQonps=",
+      "version": "2.2.50"
     },
     "server": {
-      "npmDepsHash": "sha256-s20zBaB/uBDZe60OKtZkHte5AaYtsaKQtkObEl7SXDU=",
-      "version": "1.125.7"
+      "npmDepsHash": "sha256-qjSX8tu4HTYZneb7+hfPvcbU2raoeNuAbSXJlr0k0V4=",
+      "version": "1.126.1"
     },
     "web": {
-      "npmDepsHash": "sha256-1zwtrFcs7mW2wMIQSwPU/CT3XxHZoIeh5KC/vZEPL4E=",
-      "version": "1.125.7"
+      "npmDepsHash": "sha256-LlOVgSrfSWIp8VSwKwUb/1sxLOjVqssXAyfVhVPtle4=",
+      "version": "1.126.1"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-vjgalQXHOllSCkVAG6bm0jVM68V20WIFgV9L/mCkklU=",
-      "version": "1.125.7"
+      "npmDepsHash": "sha256-noStzQk2AGWDqDiRNBvfd+hWF+RXgwoh9s08vRMiK2w=",
+      "version": "1.126.1"
     },
     "geonames": {
       "timestamp": "20250129185843",
