From: "Aryeh Hillman" <aryeh.hillman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Update jetbrains.rust-rover to 2024.1.4
Date: Thu, 11 Jul 2024 20:08:33 +0000
Message-ID: <326375.patch.e091a3032f67@nixpkgs.nixlore.dev>
In-Reply-To: <326375@nixpkgs.nixlore.dev>
References: <326375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326375/commits/e091a3032f67b2311a8f2f3966eedb0a82d30281
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/versions.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index fb09af6272df..15fb781d3491 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -108,10 +108,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.1.2",
-      "sha256": "68a94f4d57ca937629f825be9c1375328b4fbf50c4bf0561d1b9b8db04102a62",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.2.tar.gz",
-      "build_number": "241.17011.169"
+      "version": "2024.1.4",
+      "sha256": "ad5af1dbd43d45afa98cbefce1fe095b14c5177286ab90e41f8fa10898fc0105",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.4.tar.gz",
+      "build_number": "241.17890.34"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
