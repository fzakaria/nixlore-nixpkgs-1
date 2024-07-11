From: "Aryeh Hillman" <aryeh@aryeh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] aarch64-linux 2024.1.4 for jetbrains.rust-rover
Date: Thu, 11 Jul 2024 20:08:36 +0000
Message-ID: <326375.patch.40abc14f08bd@nixpkgs.nixlore.dev>
In-Reply-To: <326375@nixpkgs.nixlore.dev>
References: <326375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326375/commits/40abc14f08bd64e98d61cc506a59c7cff647d16e
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/versions.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 3d8039016f1b..0e21f55ac398 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -239,10 +239,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.1.2",
-      "sha256": "a6abde77ef84f10d342b57c3f6bff84d0b973d8265c2baeb2490fc36dbcca13f",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.2-aarch64.tar.gz",
-      "build_number": "241.17011.169"
+      "version": "2024.1.4",
+      "sha256": "3eaf2880e019bbcbc7250c4d4c3ef4bf14822f592d4b5db11dd93cb229fefb0b",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.4-aarch64.tar.gz",
+      "build_number": "241.17890.34"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
