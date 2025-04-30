From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] electron-chromedriver_33: 33.4.9 -> 33.4.10
Date: Wed, 30 Apr 2025 22:09:50 +0000
Message-ID: <403162.patch.788d2370af92@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/788d2370af929e708ac6f27191126073c37fbac2
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.9...v33.4.10

(cherry picked from commit 5def263fbedff5dc12d3c9d509f002b449ceac30)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 241e2bac3171..91952424d464 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -45,14 +45,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "f13e2d405a72749ba2c0a740a1d5606e2302b1b020694b08a6f1c0ce81430197",
-            "aarch64-linux": "7757dd128b538fbc4836724966ba5b041cbbc415cac245b3f992d9fa7bd43ed2",
-            "armv7l-linux": "506d9907d40066ef3a1cd87a00bdf141992e59303601104e1ae8f60a9e410c42",
-            "headers": "0gwin292x5ryx41kw0c801b4ipin9q1agnigdv31vcd4y0na2p3s",
-            "x86_64-darwin": "2330d31c8d3703e32fbb394bd005bb5d62a5a98ec2435bdd98df4cadb81f96d3",
-            "x86_64-linux": "1dcfbf6c6cf572b64565cfc3dfc52c7832a03c66a1e621b25d1fad36c244ea9c"
+            "aarch64-darwin": "7673d1e80d42cea706a36af275c1a42061c7baa36e79e738671907f865c70725",
+            "aarch64-linux": "12c30544df2cfc2d678451dc62c8007d482394df08d6824fb91ccabf1a3bc794",
+            "armv7l-linux": "b96563ecb3433e28a2ea50a3d9e4ef0c8c349e8264a118558c5b5927d394330a",
+            "headers": "178h07gjjxdx4kjcwp9ywnwc0qxh5gh70jj07n2xb9cp5whvfn0p",
+            "x86_64-darwin": "77cd5f40655a709a5eecfb9fe2fe4421bcd527a45ae0f02a2b34c71feae25f5c",
+            "x86_64-linux": "d932f18b72949832b13c446faddb2f56a16dfff08286251f14d69315c5f2dc9b"
         },
-        "version": "33.4.9"
+        "version": "33.4.10"
     },
     "34": {
         "hashes": {
