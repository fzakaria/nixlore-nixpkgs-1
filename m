From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] electron-chromedriver_35: 35.1.2 -> 35.1.5
Date: Mon, 14 Apr 2025 14:14:26 +0000
Message-ID: <398574.patch.d20fe5705487@nixpkgs.nixlore.dev>
In-Reply-To: <398574@nixpkgs.nixlore.dev>
References: <398574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398574/commits/d20fe5705487d179b28d7d5f124690c3ca47ece6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.1.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.1.2...v35.1.5
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index d0a28a994af6..f5022d4cb686 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -34,13 +34,13 @@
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
