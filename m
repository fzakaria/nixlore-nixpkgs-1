From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asterisk: 20.9.3 -> 20.11.0
Date: Tue, 14 Jan 2025 21:36:04 +0000
Message-ID: <373859.patch.9a9f21585607@nixpkgs.nixlore.dev>
In-Reply-To: <373859@nixpkgs.nixlore.dev>
References: <373859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373859/commits/9a9f215856070edc5bd93758e508f0e9f8a46723
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca0c858a92f5edbafb9b1085f27b99febb95910c)
---
 pkgs/servers/asterisk/versions.json | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/asterisk/versions.json b/pkgs/servers/asterisk/versions.json
index 19e2e2651d11..c460b289f9c2 100644
--- a/pkgs/servers/asterisk/versions.json
+++ b/pkgs/servers/asterisk/versions.json
@@ -1,14 +1,18 @@
 {
   "asterisk_18": {
-    "sha256": "70af95d1067a5afec7acbf98a242d853ae5dc8637c8f20d1f30d0dcf96eadb29",
-    "version": "18.24.3"
+    "sha256": "5da6fbd94f668115ae85aabf484a8b584faac72d75ed98bbb2bb800eeb17db3e",
+    "version": "18.26.0"
   },
   "asterisk_20": {
-    "sha256": "3d3d3c558f0ca9c3209a6aa7c561c2b85a1ab1b4099d4995f33c917b4cff9ee4",
-    "version": "20.9.3"
+    "sha256": "69325bf5ae0b38b361c9fd2f936fafdf2387be9812e857bdeb379cbec252bcca",
+    "version": "20.11.0"
   },
   "asterisk_21": {
-    "sha256": "bd9f492d3a9e6a5c9f0a69440402be61285d14df9dc7049377f29f9cbecfeeda",
-    "version": "21.4.3"
+    "sha256": "a46e22478b891b2e6d7ce9ba7b1908c6a7f1c4095c013d95415864da80ab2831",
+    "version": "21.6.0"
+  },
+  "asterisk_22": {
+    "sha256": "c892e9a51919d62bee2bed8b7c6f59ec79dfd48768ae289df61dba2da83f4413",
+    "version": "22.1.0"
   }
 }
