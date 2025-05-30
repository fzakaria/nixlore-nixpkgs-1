From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] electron-chromedriver_35: 35.3.0 -> 35.5.0
Date: Fri, 30 May 2025 15:35:49 +0000
Message-ID: <412383.patch.5aaae8e21879@nixpkgs.nixlore.dev>
In-Reply-To: <412383@nixpkgs.nixlore.dev>
References: <412383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412383/commits/5aaae8e21879149c9c5eb73f2abf655f4cefc02e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.5.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.3.0...v35.5.0
- Fixes CVE-2025-4609
- Fixes CVE-2025-4664

(cherry picked from commit f7dccadbd9e7217296d6e7adc828a9dac7e27d08)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 7cd3e1d1c684..5b1c764b4727 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -67,14 +67,14 @@
     },
     "35": {
         "hashes": {
-            "aarch64-darwin": "cab8392356a0eecea3cc0ce0484ec721ed55e5343aeda4e4bab43bf874eca03f",
-            "aarch64-linux": "bd73195f28a134b48c6872d4fd2b02cbf556ce6b9542c2eb0db24a1973947711",
-            "armv7l-linux": "d757d538247f3225d0334eeb0f707fcd3fb483ed920be7d17ada7a27ade7068b",
-            "headers": "0z8lzgjbbiaap9qwiyz6xpa42vfjdrwa5a27r5wyy2p8qsprv6xa",
-            "x86_64-darwin": "1ef4c2712558300fe12c279199275d9fb911b790abcada98d85fcb41db4fa98a",
-            "x86_64-linux": "4a82a0322279e98de71ae7599dd1d152b16a69e794e54a4a17f5d1cdd2aaa9ea"
+            "aarch64-darwin": "511a3c6a6b6032985224bcbc1c4884f8673f7573bde7f3919e9797d6645b53c4",
+            "aarch64-linux": "25923b319e958285847d4e5c154eb7877b49380042a20c781185d8b6eb558afa",
+            "armv7l-linux": "d67750b53d37699ade36ebe1912bd72b64af6e825d2d0ac5095531a0b84b191d",
+            "headers": "03hcv2gkry4cmymkp0i1d2lfhxwicnsh0xz8vi9v0bj32f8cky8r",
+            "x86_64-darwin": "c995faf74d2d7e5b6000b8a1e9551d60e396a19a29796608a090417388a9dd1a",
+            "x86_64-linux": "a1ef549561d64a9d10c1e658f8e86cd735d4261f0c4fc871d8c342240c23d9e0"
         },
-        "version": "35.3.0"
+        "version": "35.5.0"
     },
     "36": {
         "hashes": {
