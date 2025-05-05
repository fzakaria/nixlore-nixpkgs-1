From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dwarf-fortress-packages: DF 51.10 -> DF 51.11; DT 42.1.12 -> DT 42.1.13
Date: Mon, 05 May 2025 05:21:15 +0000
Message-ID: <404283.patch.d6bf3a004773@nixpkgs.nixlore.dev>
In-Reply-To: <404283@nixpkgs.nixlore.dev>
References: <404283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404283/commits/d6bf3a0047733966538c2a80fb116d9df002897b
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed the following automatic DF updates:

- DF 51.10 -> DF 51.11
- DT 42.1.12 -> DT 42.1.13
---
 pkgs/games/dwarf-fortress/df.lock.json | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index ff5d22df9714..5ffff70c7e9a 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "51.10",
+      "linux": "51.11",
       "darwin": "0.47.05"
     },
     "versions": {
-      "51.10": {
+      "51.11": {
         "df": {
-          "version": "51.10",
+          "version": "51.11",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_51_10_linux.tar.bz2",
-              "outputHash": "sha256-r4dadc/nch2smNHt4Ixa2FG2Sc1NFmY88iSnFFeMcz0="
+              "url": "https://www.bay12games.com/dwarves/df_51_11_linux.tar.bz2",
+              "outputHash": "sha256-51cwIFMm5cwSaXjjhpz4pS3D8B5/Mt5+k1ALu1F+JWc="
             }
           }
         },
         "hack": {
-          "version": "51.10-r1",
+          "version": "51.11-r1.2",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "51.10-r1",
-            "outputHash": "sha256-TsgafCiLX/IZXgBdqQaRt7hmATwKz80x2xclCwdE3fM="
+            "revision": "51.11-r1.2",
+            "outputHash": "sha256-x8zY8IGDhnyoeNz24Mt00o+2XLzSHZG165MXQHXW+YA="
           },
-          "xmlRev": "ec3ab067aef716817d9c5b84a6fb85bc22516caa"
+          "xmlRev": "6502bdefd1796315365a7bb58e30e0ce34359bea"
         }
       },
       "50.15": {
@@ -96,12 +96,12 @@
     }
   },
   "therapist": {
-    "version": "42.1.12",
-    "maxDfVersion": "51.10",
+    "version": "42.1.13",
+    "maxDfVersion": "51.11",
     "git": {
       "url": "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
-      "revision": "v42.1.12",
-      "outputHash": "sha256-/6tiFjfrAziw7XeEzPoNFgrsXk8Z7ea2PGjCvJlRt+A="
+      "revision": "v42.1.13",
+      "outputHash": "sha256-y/kUur/BTArznrEzw54FZBrxnD2KXHcwfrHE4WvoemA="
     }
   }
 }
