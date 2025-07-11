From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] electron-chromedriver_36: 36.6.0 -> 36.7.0
Date: Fri, 11 Jul 2025 10:57:08 +0000
Message-ID: <424286.patch.dace6a7b5cca@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/dace6a7b5ccaa83aa239d8931f720010a37ccdf1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.6.0...v36.7.0

(cherry picked from commit 376eed2fef246cdfb02d79e9b16327ad9f201368)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index e30050cb1cd8..0fcfc045c893 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -34,14 +34,14 @@
     },
     "36": {
         "hashes": {
-            "aarch64-darwin": "5042087ef83d34433d751360cdc7f9a02cbc839c3008a781048624ceaede4ce1",
-            "aarch64-linux": "2a1386a4c5d0f5c01c2d1880378bfb26b5b972e3349f04205aeec0c17baa4d15",
-            "armv7l-linux": "f66b00fa540094d687f2f3f05115d563289353f8d997b88a8605a509ea48cc33",
-            "headers": "1glxjnwmah7m51nw9pcf0mjnx19bjybxkcda233dfhyrxf2i8zsq",
-            "x86_64-darwin": "6cdd32f63a5b41ad653316e622655686f17ab26e4bf291beefc18705d504b98d",
-            "x86_64-linux": "859c853712a4addb77d4fb1019e27063ef8825004bb93219e991cf5b4103ccb8"
+            "aarch64-darwin": "de19859e616f606924864ab2b5d32bd0149556f2a2de05524d488a63e980f27c",
+            "aarch64-linux": "b49adbe5fd890cff44d478a459b9577807211cb56cc7054432a2369770fd0559",
+            "armv7l-linux": "36df8c199859afbafdad321d82acd6376030f185803d23414adb9cb3650194aa",
+            "headers": "09808hmprjpm33h5lx739i1yllwqy89n62ycaxrh6w42sncb2gm9",
+            "x86_64-darwin": "0ae6e46fd5d62691224684581d0803b987de89cd28253971062bc84d8715fc2e",
+            "x86_64-linux": "2abaa69b486ab17a960fea8432bd82d55a77a759dbc43702d0363dd209b0c807"
         },
-        "version": "36.6.0"
+        "version": "36.7.0"
     },
     "37": {
         "hashes": {
