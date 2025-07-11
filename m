From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] electron-chromedriver_37: 37.2.0 -> 37.2.1
Date: Fri, 11 Jul 2025 10:57:19 +0000
Message-ID: <424286.patch.4fa3a0fd5655@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/4fa3a0fd565540814dd824c03c01bec9cf18d633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.2.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.2.0...v37.2.1

(cherry picked from commit e1ef61732546aaa9b5b4007df6559ec76ecd4034)
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index b7eae1e81eac..cdcf59551c0e 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -45,13 +45,13 @@
     },
     "37": {
         "hashes": {
-            "aarch64-darwin": "561315933a2630cf7d515abfc19b55c0590ced5c32e3570409d51f04351c4f33",
-            "aarch64-linux": "201e24232cde4e9ca111ff6146683edb50112e2d220dec3f03ef1248893ba2cd",
-            "armv7l-linux": "7a9b5eb3596af4b9c4e422b6fcb21301887f4e9f4a5f6ba6259abf6ec9a23b93",
+            "aarch64-darwin": "20a854527dac40c643faefa3bd96cc7edc633399da825ff89b67ab5b03728b42",
+            "aarch64-linux": "9b9810af731ca62c75ba49339943e4b251ccba8b0890f0933dfa831333a778ff",
+            "armv7l-linux": "5b36d24fe9c6b26b4734ac70f35f6fd50098175acb207fc87187be4fb38ebb4e",
             "headers": "18w6pjbs29aqvdiscwl55ajvpib63y4q7g7y4q7hy0nr2vvzycja",
-            "x86_64-darwin": "ea4b904215f5c8897f594d04fa7cc8222a4ef7112f436a6126b99bc993f50977",
-            "x86_64-linux": "26a8e09b3960a8825e3c7d2165d434d9b0016f0d61c81c099c0b9a596646f62c"
+            "x86_64-darwin": "8398fa0578a60eebb90436749d66d09e23bf4a0c705117bbfa455cb4a5b19746",
+            "x86_64-linux": "413b3e0fb051953d97c920a480ebe364bcd668f31a5ae51c3472d4007bfe4dc5"
         },
-        "version": "37.2.0"
+        "version": "37.2.1"
     }
 }
