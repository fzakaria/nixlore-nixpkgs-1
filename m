From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] electron-chromedriver_33: 33.4.8 -> 33.4.9
Date: Wed, 30 Apr 2025 22:09:40 +0000
Message-ID: <403162.patch.5f6c31107166@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/5f6c31107166a76b82d3541f0f85bd634ee87a24
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.8...v33.4.9

(cherry picked from commit 522a03b52640f7e1bdd60da818dfbb9a5ea37ad1)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 2a61a1981584..92fd974d4ed8 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -45,14 +45,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "70fd7d0e788c76f750f50e09ac12956cb2393ae8160f412b48bd32da076d53c4",
-            "aarch64-linux": "e3edec29ac7a4dff69957b7848de324816c68215ba413d5536f934ea3b41c362",
-            "armv7l-linux": "67de15769a70713c7422bd6eb1390f4150e83218e5bdba7409eaaa429c640b1b",
-            "headers": "1ji9mxjh2pigx1ldvp6m9ydlkcyvl6mrrpqsbvzvxd2spppzih0d",
-            "x86_64-darwin": "476d91e836986d49518da86869a2b923417718d8be008ef50738ef5920a995ba",
-            "x86_64-linux": "8109a11081311b94b2fbf38cb9e505857aaf5dbc952cc5d0c2fd6477603084f6"
+            "aarch64-darwin": "f13e2d405a72749ba2c0a740a1d5606e2302b1b020694b08a6f1c0ce81430197",
+            "aarch64-linux": "7757dd128b538fbc4836724966ba5b041cbbc415cac245b3f992d9fa7bd43ed2",
+            "armv7l-linux": "506d9907d40066ef3a1cd87a00bdf141992e59303601104e1ae8f60a9e410c42",
+            "headers": "0gwin292x5ryx41kw0c801b4ipin9q1agnigdv31vcd4y0na2p3s",
+            "x86_64-darwin": "2330d31c8d3703e32fbb394bd005bb5d62a5a98ec2435bdd98df4cadb81f96d3",
+            "x86_64-linux": "1dcfbf6c6cf572b64565cfc3dfc52c7832a03c66a1e621b25d1fad36c244ea9c"
         },
-        "version": "33.4.8"
+        "version": "33.4.9"
     },
     "34": {
         "hashes": {
