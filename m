From: "Aryeh Hillman" <aryeh@aryeh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] x86_64-darwin 2024.1.4 for jetbrains.rust-rover
Date: Thu, 11 Jul 2024 20:08:37 +0000
Message-ID: <326375.patch.001b373197b4@nixpkgs.nixlore.dev>
In-Reply-To: <326375@nixpkgs.nixlore.dev>
References: <326375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326375/commits/001b373197b49b8839b4eedac92a4efe0bd6c51e
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/versions.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 0e21f55ac398..188bc26cde4a 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -370,10 +370,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.1.2",
-      "sha256": "d937f1f8eb6a7d0ce35218a616d6e7e237b86c7fdb9562b2ff3213ad3c3730de",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.2.dmg",
-      "build_number": "241.17011.169"
+      "version": "2024.1.4",
+      "sha256": "5f34dcec04a3719209afdaaf605512b2c7943c5ab8d7587b7a6e507da0b8d17f",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.4.dmg",
+      "build_number": "241.17890.34"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
