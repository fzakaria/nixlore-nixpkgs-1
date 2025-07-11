From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] electron-chromedriver_35: 35.7.0 -> 35.7.1
Date: Fri, 11 Jul 2025 10:57:15 +0000
Message-ID: <424286.patch.62bc31487c65@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/62bc31487c65eac321d619beb4fba24d8e48d155
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.7.0...v35.7.1

(cherry picked from commit 559718bf5efe1c2c4175c527d8943421b3020bb4)
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 9f3e42ef0aec..74b8134d89ba 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -23,14 +23,14 @@
     },
     "35": {
         "hashes": {
-            "aarch64-darwin": "02f0b20ae36f97eb6a885ea9e70fce75a4a2cdb2f45cf2ecfa3d0413080b50d0",
-            "aarch64-linux": "fdd9185202404eea5975430545b5d7ee158d8f805f143ef877437248cb8b6b49",
-            "armv7l-linux": "874f3ce99e545e5cefc3f5570c415e7458cc75b8e0b4de4719c123398c79f51b",
+            "aarch64-darwin": "2760c01ae0a292a1d20d3d2fab52120800d5734156e71671b458c6539fd24eee",
+            "aarch64-linux": "038555b79c6f0fdf287cbd1943f9c8109e24c88290d6c4b2947159287129daca",
+            "armv7l-linux": "1b9350313d5fdf4774a51d7b8a4149d49d3ca86e789e682794b0499b54e9ae3f",
             "headers": "1w8qcgsbii6gizv31i1nkbhaipcr6r1x384wkwnxp60dk9a6cl59",
-            "x86_64-darwin": "7a3c8c8153f3aaa755bbe91c8dd6b542897efa6d7baf1cfbdde4ae6a6a0dd883",
-            "x86_64-linux": "8751624fd3edfc407d0e149dedbc57c614b396b46e0fa45123398e992d1762b5"
+            "x86_64-darwin": "f9ff3b3eb747a2fa0e98e6c408a52e4272d05e477aaa3442debc587e823b385d",
+            "x86_64-linux": "29d379865c8b72645b3d81585af308ebb96cca0c500191bfd042f844d01fa9b8"
         },
-        "version": "35.7.0"
+        "version": "35.7.1"
     },
     "36": {
         "hashes": {
