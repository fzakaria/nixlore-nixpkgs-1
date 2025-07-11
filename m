From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] electron_35-bin: 35.6.0 -> 35.7.0
Date: Fri, 11 Jul 2025 10:57:05 +0000
Message-ID: <424286.patch.7c53ffaeca6a@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/7c53ffaeca6a7cdba224d7060b464a8a821949c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.6.0...v35.7.0

(cherry picked from commit 6feb1baf70c18c707669c4234174950ee4831abf)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 65989393576a..8dafd9c096d8 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -23,14 +23,14 @@
     },
     "35": {
         "hashes": {
-            "aarch64-darwin": "ddf4f0838d92f604361eabea5cefc3557276e2ae3a9cff113c2bfc6b9204a114",
-            "aarch64-linux": "c3fc5a70de2e97679fd7124ebb57a7c16c465d76a00832b66a545a444eb8e9be",
-            "armv7l-linux": "9b68c777af440e0ce4fc0f0dad244cd076586c6110dffde5823c88393bacc4df",
-            "headers": "00r5swhxsv7bj8k35ymmprp1mvz337f066jhh1xsh437b1abvscp",
-            "x86_64-darwin": "93bae50a81f476b07d6bc0d652bd21ec592e61135047b2e4e69c5e931c67459d",
-            "x86_64-linux": "94f3987a46b7cc39f16dc3428e304dd0dee679f3266fbea85ccfeb3daabb2c45"
+            "aarch64-darwin": "5256f192ca519431a3e860213b0693d61e94aa45795824b63906b22a351bc946",
+            "aarch64-linux": "361a28f6786c6864abf2d5e3f78252bf894166d2374dae0e8136cea671cf7f81",
+            "armv7l-linux": "96358f42b232cb595db91a6d32f04539153b54a3867ac2db37e7c0d42ff4829a",
+            "headers": "1w8qcgsbii6gizv31i1nkbhaipcr6r1x384wkwnxp60dk9a6cl59",
+            "x86_64-darwin": "d03f88f68e62dc377ee06aae1dd4d8a22046df7a13450de5d88572ed32e413df",
+            "x86_64-linux": "8c667169cf7e85463677b44d96ec795ab05974a1f3224ad020542580d65c66a5"
         },
-        "version": "35.6.0"
+        "version": "35.7.0"
     },
     "36": {
         "hashes": {
