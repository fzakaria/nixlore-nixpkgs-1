From: "Tomoyuki Kashiro" <tomoyukikashiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jetbrains: 2024.3.4 -> 2024.3.7
Date: Fri, 14 Mar 2025 06:50:18 +0000
Message-ID: <389747.patch.97f80adea65b@nixpkgs.nixlore.dev>
In-Reply-To: <389747@nixpkgs.nixlore.dev>
References: <389747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389747/commits/97f80adea65b40fedbb580ad6c7fac96878ce1a5
X-GitHub-Login: t-jindai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.goland: 2024.3.4 -> 2024.3.5
jetbrains.phpstorm: 2024.3.4 -> 2024.3.5
jetbrains.rust-rover: 2024.3.6 -> 2024.3.7
jetbrains.webstorm: 2024.3.4 -> 2024.3.5
---
 .../editors/jetbrains/bin/versions.json       | 128 +++++++++---------
 1 file changed, 64 insertions(+), 64 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index fbe4b8cf44c8..8833e04cd761 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -43,10 +43,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "f474f1f19fb04f7de73596c51b49f2675b3fc11df6a7aaba325c3ad98477d1df",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.4.tar.gz",
-      "build_number": "243.25659.52"
+      "version": "2024.3.5",
+      "sha256": "d59f537fb8d9c741a704605ec00c4b4230211301cd0609c73c66d5edb4eb9340",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.5.tar.gz",
+      "build_number": "243.26053.20"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -75,10 +75,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "9344d68dda2c0062d9f6f03e27e959346f2f2bba2bce9f1c108653090d2dfb85",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4.tar.gz",
-      "build_number": "243.25659.45",
+      "version": "2024.3.5",
+      "sha256": "e12efb584eb9b632703d1bee9986d95ac09aceaf76ca40e9188d82b713ff0fc1",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5.tar.gz",
+      "build_number": "243.26053.13",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -116,18 +116,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.3.6",
-      "sha256": "c4373d591eabcfdca4e8e5f635d9007855ac8a32baf4aac26e189d6415f6df9f",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.6.tar.gz",
-      "build_number": "243.25659.54"
+      "version": "2024.3.7",
+      "sha256": "aec79e12c16082d364617dab83ec63980fddbd66c5734573499b000733c508ad",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7.tar.gz",
+      "build_number": "243.26053.17"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "206a5e6b6fd3e603d62a7bbb26b0bf3b7ff7939b3e0cd136d360cdb80ec455f8",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4.tar.gz",
-      "build_number": "243.25659.40"
+      "version": "2024.3.5",
+      "sha256": "da587d7ca3ebb08f067143e4a6b35f1aa133aa10af7fc365496838006fcd1aed",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5.tar.gz",
+      "build_number": "243.26053.12"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -182,10 +182,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "9e1a8921c92e3cd396d81f9a8011ed279d303565fe69b8c2322dedf9a6164643",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.4-aarch64.tar.gz",
-      "build_number": "243.25659.52"
+      "version": "2024.3.5",
+      "sha256": "12236e5b82e99ce27925567afe049e3ce298b083b764b75ffb67b5b7b8072e61",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.5-aarch64.tar.gz",
+      "build_number": "243.26053.20"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -214,10 +214,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "061dcd7f2972d4d9efc74cce29950929e1fdd02531e1f6365551649c8a254b1a",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4-aarch64.tar.gz",
-      "build_number": "243.25659.45",
+      "version": "2024.3.5",
+      "sha256": "a55b112177db464081139f6b9aec2a7c22b0f069dd70fdb1bfe56fa1a7f33aa4",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5-aarch64.tar.gz",
+      "build_number": "243.26053.13",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -255,18 +255,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.3.6",
-      "sha256": "e6ad574015ffc7f6392434634a5f3172e1ce94d96f10e8e94e9012f2ee770933",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.6-aarch64.tar.gz",
-      "build_number": "243.25659.54"
+      "version": "2024.3.7",
+      "sha256": "537cb7c23cf03a467d311ae00c07b9830f8a7e09807366488d75f84c573ac460",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7-aarch64.tar.gz",
+      "build_number": "243.26053.17"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "498efb5b3e79a0f71dc7f44f54a2155a17b5d53d8b7a71ae6aaef87abc59bfce",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4-aarch64.tar.gz",
-      "build_number": "243.25659.40"
+      "version": "2024.3.5",
+      "sha256": "fce5d5c2b8c5aacfabac60ff93b93d7c9a3239adcf8347b3deabd472ac1c1288",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5-aarch64.tar.gz",
+      "build_number": "243.26053.12"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -321,10 +321,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.3.4",
-      "sha256": "d621d2130f2f4b602c69a1d62c68112fcea189405ce1d7f6cbd75c7584ccf96c",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.4.dmg",
-      "build_number": "243.25659.52"
+      "version": "2024.3.5",
+      "sha256": "08739696b428ee2964f314884edbabd6614e5b4ce1ec9021e9d336ee947bb944",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.5.dmg",
+      "build_number": "243.26053.20"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -353,10 +353,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.3.4",
-      "sha256": "32c0e7faaeb6c90c25192688d9f03c888f7bb957c91796713783b41805c65956",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4.dmg",
-      "build_number": "243.25659.45",
+      "version": "2024.3.5",
+      "sha256": "edb7d1ff3aa653f6f73ea2e6f907b026de8613cea3bdc2cb90c79257f387c2a6",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5.dmg",
+      "build_number": "243.26053.13",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -394,18 +394,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.3.6",
-      "sha256": "ebcec89bbb05a3c6d2626bd5692bd1a45732f28108c9a0eaad0a19bbf463acc6",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.6.dmg",
-      "build_number": "243.25659.54"
+      "version": "2024.3.7",
+      "sha256": "1326cfb150170e69c2fe62c4f7ff131d90117da3ee07b5e6134e46d44822fba0",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7.dmg",
+      "build_number": "243.26053.17"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.3.4",
-      "sha256": "337f80f0a5a9179b64ac4552a89ffc93a1e3f1b5c8a1b94a04a9cad9d0d18808",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4.dmg",
-      "build_number": "243.25659.40"
+      "version": "2024.3.5",
+      "sha256": "6d7d3c7883f1344a08d39c4060dcd32c28039d7217549c88d703e65517be7898",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5.dmg",
+      "build_number": "243.26053.12"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -460,10 +460,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.3.4",
-      "sha256": "4c5e5f50b9209f673ed165c4c1fcb1bc88f4fd3ab2f4ad9740bc8855bb6f4e22",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.4-aarch64.dmg",
-      "build_number": "243.25659.52"
+      "version": "2024.3.5",
+      "sha256": "7f3503352d47551c68818b288938fdb01ebd35d56153f6ed560058b19397796c",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.5-aarch64.dmg",
+      "build_number": "243.26053.20"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -492,10 +492,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.3.4",
-      "sha256": "9f5586b202165002f8ecbb6b6ffa332d6116c605eb487e49d50ba4d6b68b8785",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4-aarch64.dmg",
-      "build_number": "243.25659.45",
+      "version": "2024.3.5",
+      "sha256": "439aea4e8f919701b058f619dc545ac5207bd2b340b9f1925281a7fe0747fbd6",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5-aarch64.dmg",
+      "build_number": "243.26053.13",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -533,18 +533,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.3.6",
-      "sha256": "f45da1a104b972697808d93508645269229c52fe7561ef79f2865459c259ebf8",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.6-aarch64.dmg",
-      "build_number": "243.25659.54"
+      "version": "2024.3.7",
+      "sha256": "e7d1f13d54637202dcf7a54a2f273b7d9fdc251ae6573df6316fc23dcc8611f2",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7-aarch64.dmg",
+      "build_number": "243.26053.17"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.3.4",
-      "sha256": "7e7745429e3541bd6cfaffda84aba4bcfe252db5cf93c7b2e2c75205217af57a",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4-aarch64.dmg",
-      "build_number": "243.25659.40"
+      "version": "2024.3.5",
+      "sha256": "67f1898fcf936f22842a669ebe1cc746d8ae9069086dcf66efa2d86d73e78d5c",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5-aarch64.dmg",
+      "build_number": "243.26053.12"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
