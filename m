From: "zlepper" <hansen13579@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains: 2024.1 EAP -> 2024.1.2
Date: Mon, 13 May 2024 15:26:03 +0000
Message-ID: <311396.patch.11ef23ab89c4@nixpkgs.nixlore.dev>
In-Reply-To: <311396@nixpkgs.nixlore.dev>
References: <311396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311396/commits/11ef23ab89c4513db3fdc6819f9bf913c77372d2
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.rider: 2024.1.1 -> 2024.1.2
jetbrains.rust-rover: 2024.1 EAP -> 2024.1 EAP
---
 .../editors/jetbrains/bin/versions.json       | 56 +++++++++----------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 8fc5468aa588..a31ce5dbd838 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -92,10 +92,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.1.1",
-      "sha256": "390967705d8e13f39754cbf39a9bec2bb33c6d0f8eeffcdb3d68a5c9ced696ea",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.1.tar.gz",
-      "build_number": "241.14494.325"
+      "version": "2024.1.2",
+      "sha256": "befb1d1bc74925b81382189d7dedfd8fadf92a9726da247e8854a249d24101a1",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.2.tar.gz",
+      "build_number": "241.15989.179"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -109,9 +109,9 @@
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
       "version": "2024.1 EAP",
-      "sha256": "10a904c833990c4621f919a36d31744dd1700dce42ff3addbc909937b6f6329d",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.101.tar.gz",
-      "build_number": "241.15989.101"
+      "sha256": "73bec7f1406c953ac154ae7652701681a60fadfa673235b18bbfb9d545f8353f",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.180.tar.gz",
+      "build_number": "241.15989.180"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -223,10 +223,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.1.1",
-      "sha256": "9f079193067cf1e4595a5142bb2341187e8730f3551b4583c940f2822d9c5be2",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.1-aarch64.tar.gz",
-      "build_number": "241.14494.325"
+      "version": "2024.1.2",
+      "sha256": "70271706189f366057935a903d5f5a7b60b7f807affb66657b4b106f714db684",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.2-aarch64.tar.gz",
+      "build_number": "241.15989.179"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -240,9 +240,9 @@
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
       "version": "2024.1 EAP",
-      "sha256": "6ee90aee367cd9ecc8db99020133e17299113c1e016b3344a4762eb8b954317a",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.101-aarch64.tar.gz",
-      "build_number": "241.15989.101"
+      "sha256": "8d4a9cc01465d2c54267b967a928cd814720f08b826a40d9be895cfcfa57c423",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.180-aarch64.tar.gz",
+      "build_number": "241.15989.180"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -354,10 +354,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.1.1",
-      "sha256": "1c6f52b9629f77ca6a2f903fbadaae9dc80237b061dfeb94638d029a43bdf0c5",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.1.dmg",
-      "build_number": "241.14494.325"
+      "version": "2024.1.2",
+      "sha256": "303da9bf04e6fcb5b4f12d6af0033120a6a1fe878c6a20eb9bf0a61c0f8f3ba8",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.2.dmg",
+      "build_number": "241.15989.179"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -371,9 +371,9 @@
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
       "version": "2024.1 EAP",
-      "sha256": "c0b5885e7d85cc89d79110b4a56c3a08784c43b03e42686ec91cd4679bf9f469",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.101.dmg",
-      "build_number": "241.15989.101"
+      "sha256": "86b832fd27e27262aeba5233cdf33178fda39b4968195c868c3d2096907bb1ba",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.180.dmg",
+      "build_number": "241.15989.180"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -485,10 +485,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.1.1",
-      "sha256": "d197249cc5cb8fb3ec30f3ed5468dd6d7782e97adb1e48a0509d2415b48f7a1b",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.1-aarch64.dmg",
-      "build_number": "241.14494.325"
+      "version": "2024.1.2",
+      "sha256": "28f2de34c4417bc044d16f051bf947448d420a1e89762e80c2ee4a3a5937c41b",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.2-aarch64.dmg",
+      "build_number": "241.15989.179"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -502,9 +502,9 @@
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
       "version": "2024.1 EAP",
-      "sha256": "1d63faf3d687508b976989768ee44ac3632017d55fce0557591dff2eae37d6a2",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.101-aarch64.dmg",
-      "build_number": "241.15989.101"
+      "sha256": "05196688c43f9727acd5ffe735e431aa339dbe7e96e705470e50e40c877ebc9d",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-241.15989.180-aarch64.dmg",
+      "build_number": "241.15989.180"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
