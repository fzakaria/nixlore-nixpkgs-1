From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] electron-chromedriver_34: 34.5.1 -> 34.5.2
Date: Mon, 14 Apr 2025 14:14:30 +0000
Message-ID: <398574.patch.47b6d617c7d6@nixpkgs.nixlore.dev>
In-Reply-To: <398574@nixpkgs.nixlore.dev>
References: <398574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398574/commits/47b6d617c7d6a5bae6371b2f91b5597f6b1cc764
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.5.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.5.1...v34.5.2
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 558abb648edd..3b5daecdd817 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -23,14 +23,14 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "249f89d35cb6bd74edc07551b141bffc2045847c4cf9e57e21089d5082bdb4b4",
-            "aarch64-linux": "749f692603527e8743c81d05eb2de2e281e2b03b148ec00379f13e8da17ca7a4",
-            "armv7l-linux": "14bcc062457cf31d606451aa7fae1baae720a944dead06231fe2a55f17d39966",
+            "aarch64-darwin": "fe1c9cd744f4c2542750ed96f99aff9cd3b28e6a62a21e2302f67cc7d9925b73",
+            "aarch64-linux": "fdfe6945ed870a8eb96f6d5119ed8f5b1704391fe9acfd8c3fa110ab6f74844d",
+            "armv7l-linux": "f0f567ffdb31f57124ceda3e81545b1525f69ef8b722c3493f55effce7a3266e",
             "headers": "1z70qaping1fxsg9x130zjywcc6pirsnyrk0bg3jiirynpvpp5yq",
-            "x86_64-darwin": "7ff68fd26f225deaa8c6fbcd76dc80a00f9ef73f9118075f3e2ab54dfb0c810e",
-            "x86_64-linux": "57cf85eb9dafe28ccdd8ba4a095cb1fd5b8c71f0743bf532b132bc45e56630ef"
+            "x86_64-darwin": "70d84569431b4cb108b8f0e5bec41160100b853e487d550171213b87b043d449",
+            "x86_64-linux": "18d685523669b6704d5af58515b91a39cd97e04e897806048178901241cc96e5"
         },
-        "version": "34.5.1"
+        "version": "34.5.2"
     },
     "35": {
         "hashes": {
