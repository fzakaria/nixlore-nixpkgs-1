From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Thu, 27 Mar 2025 20:43:06 +0000
Message-ID: <393108.c2759431496@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2759431496
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

busy week for immich
https://github.com/immich-app/immich/releases/tag/v1.130.3

```diff
diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index 552b7aacd39f..e84018224f45 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,22 +1,22 @@
 {
-  "version": "1.130.2",
-  "hash": "sha256-SVSoQM0xGw2KSoxRq+dsLq5wUGrreIfAhCXxvPZoH6Y=",
+  "version": "1.130.3",
+  "hash": "sha256-qMRX8gwoagZJwhMg/1X+ZItFyC73qxLR8pHujWu1rog=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-Kieg2qU0LqpGq5KDuENBh8kFcLS5+fxD0yzgoBonOzo=",
-      "version": "2.2.56"
+      "npmDepsHash": "sha256-l8Aw9V6bwj/kauBmmKGiqytzjGwyXL1qlEg54eQcddQ=",
+      "version": "2.2.57"
     },
     "server": {
-      "npmDepsHash": "sha256-Vyb0zXikKZ41X8brDooQzwhkqzz4MF3GKUrDi825G74=",
-      "version": "1.130.2"
+      "npmDepsHash": "sha256-4FiD1+lVqth3MNzityx3oAo/LLXkfTaA57vG4KUhUcM=",
+      "version": "1.130.3"
     },
     "web": {
-      "npmDepsHash": "sha256-91XGjsGUfCouZgXIB8BX/6CST6NlDp6WAPLXsEbd1r0=",
-      "version": "1.130.2"
+      "npmDepsHash": "sha256-nUMXNdEK8Dyai0/NKcXD8bB+aH/ZeiDcQmRKVzo9cqc=",
+      "version": "1.130.3"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-FSxhTX5Fc2Ez6WX3jmnmvXV4CuRQrl94UwhCY/JBvhE=",
-      "version": "1.130.2"
+      "npmDepsHash": "sha256-B8NqGLgmT126Cf0uPx4Eka60i3mNPskvHnfVTEqf0BY=",
+      "version": "1.130.3"
     },
     "geonames": {
       "timestamp": "20250325151913",
```
