From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immich: 1.119.0 -> 1.119.1 -- Includes commit 74e0f237ea3fa5877560a376fef5e07d1917027b from @dotlambda for 1.118.2 -> 1.119.0
Date: Thu, 31 Oct 2024 05:04:27 +0000
Message-ID: <352535.patch.9a2e6a64b31d@nixpkgs.nixlore.dev>
In-Reply-To: <352535@nixpkgs.nixlore.dev>
References: <352535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352535/commits/9a2e6a64b31d18eee431fad86f38f0f4ce3476c3
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/sources.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index 27044f2a25f4..f60803518f8d 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,22 +1,22 @@
 {
-  "version": "1.119.0",
-  "hash": "sha256-mflVxz+Pxv7xS4onsjRQ1lMZ43U/rkuqO6vPRon7Gms=",
+  "version": "1.119.1",
+  "hash": "sha256-AH3p9Qzoy9VkniHaGf2Ia4LrtP24SiKqENpdZnWi1QQ=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-QClG/WQK2MbVKuR0Wk9+TdSTAbemtFeg7GkKjvEjC4c=",
-      "version": "2.2.27"
+      "npmDepsHash": "sha256-dvHkRbiXTEf5d+GeuHrCQyH+ATxaI+kp52n4gB4arN4=",
+      "version": "2.2.28"
     },
     "server": {
-      "npmDepsHash": "sha256-9mMnOiKsTTO4PJUKYN668yjIELeFUgdqSx6Gf87UYVU=",
-      "version": "1.119.0"
+      "npmDepsHash": "sha256-HWuFjH1OCJAn1xRXlqxjNFz3wl2iWcVw7K5Jk1gZKao=",
+      "version": "1.119.1"
     },
     "web": {
-      "npmDepsHash": "sha256-ieTGMywR26msYqmQOK/q/l3O6/Vkmu0TLFn956kK/xE=",
-      "version": "1.119.0"
+      "npmDepsHash": "sha256-1ezw1dXrNlA535LQmWfEhoJrmukBls/wqayVVmDeEXM=",
+      "version": "1.119.1"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-NLvuHTVWuzv5G0ONu3S3K8AgyliTZowYQN0fzYhWtUQ=",
-      "version": "1.119.0"
+      "npmDepsHash": "sha256-pWEJIhKx1xlW7ljd4vSZcVpxpMxqKLZzTc9qFKU/S7A=",
+      "version": "1.119.1"
     }
   }
 }
