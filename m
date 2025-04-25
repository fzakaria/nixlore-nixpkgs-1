From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/73] immich: 1.131.3 -> 1.132.1
Date: Fri, 25 Apr 2025 18:55:27 +0000
Message-ID: <401842.patch.6fc3febc6921@nixpkgs.nixlore.dev>
In-Reply-To: <401842@nixpkgs.nixlore.dev>
References: <401842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401842/commits/6fc3febc692102875cb588cca0b8ede4f6c38e52
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/refs/tags/v1.131.3...refs/tags/v1.132.1

Changelog: https://github.com/immich-app/immich/releases/tag/v1.132.0
           https://github.com/immich-app/immich/releases/tag/v1.132.1
---
 pkgs/by-name/im/immich/sources.json | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index c93d6b0b35d5..cf237afa0a06 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,26 +1,26 @@
 {
-  "version": "1.131.3",
-  "hash": "sha256-ZSi9DfyGzkEOiCVEdLu16xzjbmwuMIodD9zMwW72Ppo=",
+  "version": "1.132.1",
+  "hash": "sha256-nZ7kG60TTOVB4yGUsRrcHuWwIamsWlJ7zBvJCP9d4zQ=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-FNIrVdEvibIWq7yeHU76PNoolwJPPuCtcL3X6OeZ67U=",
-      "version": "2.2.61"
+      "npmDepsHash": "sha256-PZOYCJ5FQboy5uVZCqJ4CfxDVSHburP4kxhi01HrKns=",
+      "version": "2.2.63"
     },
     "server": {
-      "npmDepsHash": "sha256-3557g6XH/FLXwZQ27IxgM55bzKrF+TLUBLI26PNjKec=",
-      "version": "1.131.3"
+      "npmDepsHash": "sha256-p46OKwRpk9n15201ImLMlDokezJPXD+GXUWtSHduGfU=",
+      "version": "1.132.1"
     },
     "web": {
-      "npmDepsHash": "sha256-DIsWAfkEhIYnomC1AFpl2vLFxREhe0ofWs6ntFk9qXA=",
-      "version": "1.131.3"
+      "npmDepsHash": "sha256-HEwmwn1DP+9WnqYSOcR2AoOLU7tTjwi2fN17Vq9cZVE=",
+      "version": "1.132.1"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-q0cg1yCZVM6DmvGYrI5fyGcA1fOyDhYZYvBsIPV05A8=",
-      "version": "1.131.3"
+      "npmDepsHash": "sha256-Mdn7pmYJmdizQlVINCme6wv6ocqyrBO6U4F5x2xJonc=",
+      "version": "1.132.1"
     },
     "geonames": {
-      "timestamp": "20250331194635",
-      "hash": "sha256-1YAHhoIH0xJvs9qYNekQF02NQROKlDZTa5bAQlUdE3s="
+      "timestamp": "20250424184923",
+      "hash": "sha256-f0IMmEEyw0JSm+u3zgcE4dtTfPpAKvhDFhlqA9F8cVg="
     }
   }
 }
