From: "Aryeh Hillman" <aryeh@aryeh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] update jetbrains.rust-rover for darwin-aarch64
Date: Thu, 11 Jul 2024 20:08:35 +0000
Message-ID: <326375.patch.1787ee2c9cb6@nixpkgs.nixlore.dev>
In-Reply-To: <326375@nixpkgs.nixlore.dev>
References: <326375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326375/commits/1787ee2c9cb65295a1359e3ef452684a7d88d76e
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/versions.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 15fb781d3491..3d8039016f1b 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -501,10 +501,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.1.2",
-      "sha256": "af973b73e5ced9982703d7f5d163e3bd8bee8b095aac16b2151ec2c7f1d4d870",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.2-aarch64.dmg",
-      "build_number": "241.17011.169"
+      "version": "2024.1.4",
+      "sha256": "50f7b06e6797a935ce932834f115a13f4867d3a1c833041f61e5eb9e5cbff8c0",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.4-aarch64.dmg",
+      "build_number": "241.17890.34"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
