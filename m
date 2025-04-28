From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 51.10 -> 51.11
Date: Mon, 28 Apr 2025 23:08:58 +0000
Message-ID: <402671.patch.b650259db6c2@nixpkgs.nixlore.dev>
In-Reply-To: <402671@nixpkgs.nixlore.dev>
References: <402671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402671/commits/b650259db6c2450854ab804020fda72deb98c9c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index ff5d22df9714..10234e0ef97a 100644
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
@@ -96,7 +96,7 @@
     }
   },
   "therapist": {
-    "version": "42.1.12",
+    "version": "42.1.13",
     "maxDfVersion": "51.10",
     "git": {
       "url": "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
