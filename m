From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] electron-chromedriver_35: 35.1.2 -> 35.1.5
Date: Wed, 30 Apr 2025 22:09:44 +0000
Message-ID: <403162.patch.fb4d7c1c4ecf@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/fb4d7c1c4ecfd80ea4fcfe6ef1f81a24e3a91e46
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.1.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.1.2...v35.1.5

(cherry picked from commit 70b41fb797218129b4e16ea5bdfa886918d95852)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index aa2081b7db8d..3eb8da0be6ff 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -67,13 +67,13 @@
     },
     "35": {
         "hashes": {
-            "aarch64-darwin": "df9ef717c02b38d9f5d85381d2f4f9f7604b74a439bd7998b351c2ba5fed7039",
-            "aarch64-linux": "47bafd3cce09a617b4fea65e6a7a440f2eb15f1419b93c037f52e4b50927922c",
-            "armv7l-linux": "9d95d2685426965c2dab2631ad07b91085967fc98ba9539bca65d2ce189d3574",
-            "headers": "1y6d1nygfg6hdcjlzzgdz12hvh8j3xihhg9sg7p6fkmqkll4fyyb",
-            "x86_64-darwin": "4a1e4b18fc9e7f8903d1041bd43d3b21a589525a83a87ca8a0f77b2615107cb2",
-            "x86_64-linux": "8dca29ef167b7afaaff6737bd1c17312a08b01ebd9fb4b2737491523c4e8a504"
+            "aarch64-darwin": "45973f88036225d42b1b41d2c548bd4b6644d0732fcff0812b947ab7ef7cc26d",
+            "aarch64-linux": "4d6d45aa412b208778b96e32f962280daaadb9665dc741de65b1a843dbf293fa",
+            "armv7l-linux": "823a47c6ba61833bba0cf19fe9f708559a9278c00ae45f3cf69b2f857f6401ac",
+            "headers": "1la2xfr8lyvq7dc4mxllj3qksrrwxmz3nc2fnr2h0l08bfn2y1ay",
+            "x86_64-darwin": "870e715f2d18279c0d1b12b07b035fa227851228d37b998e440b5bccf770b0e1",
+            "x86_64-linux": "d727308b69df75bdfdf893f39128f68b8bbac31ad292536cf0480b6e38e0488d"
         },
-        "version": "35.1.2"
+        "version": "35.1.5"
     }
 }
