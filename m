From: "Justin Bassett" <Bassett.JustinT@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jetbrains: 2024.3 -> 2024.3.6
Date: Wed, 12 Mar 2025 12:49:55 +0000
Message-ID: <389208.patch.892ffa0eab2e@nixpkgs.nixlore.dev>
In-Reply-To: <389208@nixpkgs.nixlore.dev>
References: <389208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389208/commits/892ffa0eab2e40081f7fe73269598672b8471cb7
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2024.3.3 -> 2024.3.4
jetbrains.datagrip: 2024.3.4 -> 2024.3.5
jetbrains.dataspell: 2024.3.1.1 -> 2024.3.2
jetbrains.goland: 2024.3.3 -> 2024.3.4
jetbrains.idea-community: 2024.3.3 -> 2024.3.4
jetbrains.idea-ultimate: 2024.3.3 -> 2024.3.4
jetbrains.mps: 2024.3 -> 2024.3.1
jetbrains.phpstorm: 2024.3.3 -> 2024.3.4
jetbrains.pycharm-community: 2024.3.3 -> 2024.3.4
jetbrains.pycharm-professional: 2024.3.3 -> 2024.3.4
jetbrains.rider: 2024.3.5 -> 2024.3.6
jetbrains.ruby-mine: 2024.3.2.1 -> 2024.3.4
jetbrains.rust-rover: 2024.3.4 -> 2024.3.5
jetbrains.webstorm: 2024.3.2.1 -> 2024.3.4

(cherry picked from commit e2246f6d8488f58a1ea7e2ba422b8034451240ed)
---
 .../editors/jetbrains/bin/versions.json       | 448 +++++++++---------
 1 file changed, 224 insertions(+), 224 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index ddd4120931df..c86ae878ba21 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,26 +11,26 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "a221d8c602452775df6ff09adad39f2b057a367f7616b7c739df33204b103a4a",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.3.tar.gz",
-      "build_number": "243.24978.55"
+      "version": "2024.3.4",
+      "sha256": "c23b9aeb1fdd9f88ab977186e9e4558cdb9bdb5e498b7716f4255a845f8880fd",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4.tar.gz",
+      "build_number": "243.25659.42"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "34f20d0aba3b0ecbad39cf2c8fdf326ff8d4abb6202d9cff60a2622cf8b241a2",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4.tar.gz",
-      "build_number": "243.23654.183"
+      "version": "2024.3.5",
+      "sha256": "aafe50930e565e4b94dc6af43140d7bb68b937b8f1dc3d3235d2054071397b0f",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5.tar.gz",
+      "build_number": "243.24978.79"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "37e0985cd3bac79cc74962edba726ccdde61101fc4e8876ed060396584332aa3",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1.1.tar.gz",
-      "build_number": "243.22562.236"
+      "version": "2024.3.2",
+      "sha256": "2a59cb71f21f43ff05b385352e51c3670a13dcf2f287034185d4af101880c68f",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2.tar.gz",
+      "build_number": "243.25659.44"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -43,91 +43,91 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "fb0908ce2b4e43222758cc5c9b7498677f924271ca5d9a790e794e8ade28177d",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.3.tar.gz",
-      "build_number": "243.24978.59"
+      "version": "2024.3.4",
+      "sha256": "f474f1f19fb04f7de73596c51b49f2675b3fc11df6a7aaba325c3ad98477d1df",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.4.tar.gz",
+      "build_number": "243.25659.52"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "ae3c45fe515fef672f52ce5c4701bc40a5f82cb94f21fed2c6e66c22e3dc91db",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3.tar.gz",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "c6cf5f591854d29e4005549188b04a8174ce07a922b4d54150182f813bbaadf5",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.4.tar.gz",
+      "build_number": "243.25659.39"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "9860a8d2a15c1033a8fcac9ffdabd797403318b516b63fdee474fa82ff0d738d",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3.tar.gz",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "3765f4619f7ab8c28a6d523f741a4492d31d7d7d9ac8f5e7d8212dd2a71fdf9c",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.4.tar.gz",
+      "build_number": "243.25659.39"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "449048a9cdb944d4c3addf8156545c363be237ceb2b6f8516d72cb53eb00a37c",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.tar.gz",
-      "build_number": "243.21565.447"
+      "version": "2024.3.1",
+      "sha256": "b0e1f7bbc56ddf706510a420783418bc61e80bc4ea3c23ae60fb09cee846f01b",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1.tar.gz",
+      "build_number": "243.24978.546"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "274001fc0e628ed9b5496f24da11d3e97f07b0fe3f45303235c37d124121a14a",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.3.tar.gz",
-      "build_number": "243.24978.50",
+      "version": "2024.3.4",
+      "sha256": "9344d68dda2c0062d9f6f03e27e959346f2f2bba2bce9f1c108653090d2dfb85",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4.tar.gz",
+      "build_number": "243.25659.45",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "fbcbb8c5a23f5eabb1ab4b8e66ffb3b00988eab39df0b547c41ffbb1fc13968e",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.3.tar.gz",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "c61dd7aa1b5f9c6f7a0943aeec79c56d0aa0f5ed29591b7eb3007169e2545621",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.4.tar.gz",
+      "build_number": "243.25659.43"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "044029b647711a8b9d3e377e97ee4df8502c1894951981719c9ee0a19d81dbdb",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.3.tar.gz",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "793bfdcbe38251678bc2fe07a026a594efa5af459137fb70dd786edb340c6430",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.4.tar.gz",
+      "build_number": "243.25659.43"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "f2a78ee6d23eb580bc73f6005f9a069f2785786e0b39c88108d882ab9c9b925f",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5.tar.gz",
-      "build_number": "243.24978.27"
+      "version": "2024.3.6",
+      "sha256": "1f9db9f3f90c71fe476e3e17ac78be9fcc982e3f017c598f631b5cd600e6da43",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6.tar.gz",
+      "build_number": "243.25659.34"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.3.2.1",
-      "sha256": "94c68e534f420648316867470271d9a3111f3c2afa7fcde6a4e3986058b2cdd2",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2.1.tar.gz",
-      "build_number": "243.23654.167"
+      "version": "2024.3.4",
+      "sha256": "9454aaf0877516b2047bc21517b5459860bdb4cbc797d66612760a336c011ee3",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.4.tar.gz",
+      "build_number": "243.25659.41"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "1e7347b37a26715f5afdf101208342e6088d0d8421c9ee1661f48efb38cac8b4",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.4.tar.gz",
-      "build_number": "243.23654.180"
+      "version": "2024.3.5",
+      "sha256": "2815a48b28387dea4e3a0eb48a4fd3d903c403e0e8c6e938dee75fccf686e59c",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.5.tar.gz",
+      "build_number": "243.24978.86"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.3.2.1",
-      "sha256": "9857bdcd2c05eb215e3974b4df2a5a9b0fc8c1df929d31c9c9dae4c87496de60",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2.1.tar.gz",
-      "build_number": "243.23654.157"
+      "version": "2024.3.4",
+      "sha256": "206a5e6b6fd3e603d62a7bbb26b0bf3b7ff7939b3e0cd136d360cdb80ec455f8",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4.tar.gz",
+      "build_number": "243.25659.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,26 +150,26 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "c30c7d94c65d093d65099ce5a4e99358972710875d266759263e1f6cb39bb80a",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.55"
+      "version": "2024.3.4",
+      "sha256": "336d19b695392e9a7bf426ae2d93b864ade48216e8df8f96ecfc9b2e9b9afa4f",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.42"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "d5ec9d34302baf51efc2450d23efd5ed2384bf9c649900fca56746d89ecf5038",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4-aarch64.tar.gz",
-      "build_number": "243.23654.183"
+      "version": "2024.3.5",
+      "sha256": "20bae6b26f1aa6c88db1779103c8cceacb690caa776d10ef155ef1c17f25f37c",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5-aarch64.tar.gz",
+      "build_number": "243.24978.79"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "31a564e58285a84b226017f18e658684720aa0a615f068447edbe817e6337f76",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1.1-aarch64.tar.gz",
-      "build_number": "243.22562.236"
+      "version": "2024.3.2",
+      "sha256": "708e2037711b6bcb6e155ce24082d4347c07295250feabb9715366c7da4d45ba",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.25659.44"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -182,91 +182,91 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "5235a1dfeb4df21f42baa77c2ba47f9c3e2ef2c744bbb3612baa7bc7a33feee0",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.59"
+      "version": "2024.3.4",
+      "sha256": "9e1a8921c92e3cd396d81f9a8011ed279d303565fe69b8c2322dedf9a6164643",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.52"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "9ce7e15135e97e92601654f456a6211127c165b35f62784886c4ec3b466af8f9",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "b5b7227d785832bff65243fe9e2517e3645e6d67c8e7640b6b012d05dafddbc9",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.39"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "e730c61185146c8afc181d058873932dd1ea7ef528d3dc3eaba2d3c4337b6b3b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "6928108d6481f1c827a6a5c994cd225229b9131b53f0c8dc03854aa585006648",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.39"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "449048a9cdb944d4c3addf8156545c363be237ceb2b6f8516d72cb53eb00a37c",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.tar.gz",
-      "build_number": "243.21565.447"
+      "version": "2024.3.1",
+      "sha256": "b0e1f7bbc56ddf706510a420783418bc61e80bc4ea3c23ae60fb09cee846f01b",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1.tar.gz",
+      "build_number": "243.24978.546"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "933472aab8dbf1f27ad04c32d2f5857f14f252a1bd75a4cbeb9d0a6864ee58e8",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.50",
+      "version": "2024.3.4",
+      "sha256": "061dcd7f2972d4d9efc74cce29950929e1fdd02531e1f6365551649c8a254b1a",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.45",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "8a2c6064ac71769164f896ab4a6a72fffcadd6350875d43dbcf45ff853b6e5ce",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "6cd540a586692f8784e0889ad83ce497eaf3052a3a319b9d53fa9594572409ee",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.43"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "96108ca87d9def71143f88bf72033811cfe32812e0755f5778b4335a47353038",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "d4755118db79ff68be149619a2e0b8d480dd56694de131228a7d5ebbd0f82240",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.43"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "572be78c88f925d35ec4521f1459780774c523c59a6257db2be4a465abb4088e",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.24978.27"
+      "version": "2024.3.6",
+      "sha256": "f8c459c77327e97812507ba4724e6e9911e918425f5a187707cb66efafa47c45",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6-aarch64.tar.gz",
+      "build_number": "243.25659.34"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.3.2.1",
-      "sha256": "eacd0a8b9c8e5445bc52bac7094667b6d9f1973d951ae47878ced4af97c95a0b",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2.1-aarch64.tar.gz",
-      "build_number": "243.23654.167"
+      "version": "2024.3.4",
+      "sha256": "c63ca3230cecd887e9810500f466c51ee9d7430193f4feda315a6fdfc60c0447",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.41"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "a1b3626907930d32f256d14598e1013ce6999fae28a61f71013be2a7e7c52a1d",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.4-aarch64.tar.gz",
-      "build_number": "243.23654.180"
+      "version": "2024.3.5",
+      "sha256": "00b097ca83268d06dbccffec7fdbaee788cdd683c65b4f0b5fd80aa01e22e92d",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.5-aarch64.tar.gz",
+      "build_number": "243.24978.86"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.2.1",
-      "sha256": "82ba3c43848e8a16ce2b9c4df4d8b3e8717e42b46328cebdcf09a51545b6a24e",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2.1-aarch64.tar.gz",
-      "build_number": "243.23654.157"
+      "version": "2024.3.4",
+      "sha256": "498efb5b3e79a0f71dc7f44f54a2155a17b5d53d8b7a71ae6aaef87abc59bfce",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.25659.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,26 +289,26 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "a5c50b3d615e93ee3461a420bb151b1af31a1f21356333522f4211f7c34bdc3e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.3.dmg",
-      "build_number": "243.24978.55"
+      "version": "2024.3.4",
+      "sha256": "e92dc5ba5a2c59d09e3751de60ed31b0af012210f8381ffd1c5c3e254cc11718",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4.dmg",
+      "build_number": "243.25659.42"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2024.3.4",
-      "sha256": "d56e34743ceaa76ee1fb5fa7a9da383dee83789dbab356c6267c912983b57029",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4.dmg",
-      "build_number": "243.23654.183"
+      "version": "2024.3.5",
+      "sha256": "224a58410ef3e067b0c848607d34f5ac180e76ef95ebd1a9f7a34202d36ea278",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5.dmg",
+      "build_number": "243.24978.79"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "eb5fd54f193f2c94de46c91957a4d36eedce8009cd272c5d8e4fc4763d9dafe3",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1.1.dmg",
-      "build_number": "243.22562.236"
+      "version": "2024.3.2",
+      "sha256": "474c8a04a699cd1538b9c1c882d0215a79932ed45baf8f0f3ec3be09e8ec9a1f",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2.dmg",
+      "build_number": "243.25659.44"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -321,91 +321,91 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "a31af21ba0c08465e815e79c37bf90910af085bdf5f362ebc77e8879b5d18e8d",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.3.dmg",
-      "build_number": "243.24978.59"
+      "version": "2024.3.4",
+      "sha256": "d621d2130f2f4b602c69a1d62c68112fcea189405ce1d7f6cbd75c7584ccf96c",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.4.dmg",
+      "build_number": "243.25659.52"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "f5c94cc249e231464e0ad9497e2638d758ed16c6d260bac838cef771d244ea58",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3.dmg",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "bc8944def81cc68b3920fbdfd8a880307c255fb0241b61c8816ec065f3657241",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.4.dmg",
+      "build_number": "243.25659.39"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "c48b52537f23c3fe9647406beee4e2c7af2fcd39008d69beef0627b7d4b63c38",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3.dmg",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "2b4a62df4b4735c3a8d5ea0baba390f89d6a2342b561658d94310a767b17ba8b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.4.dmg",
+      "build_number": "243.25659.39"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
-      "version": "2024.3",
-      "sha256": "a5476c8aa604f3c37c192a5301eebf1c33d2ae733be018f485f3bf48d2a52366",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3-macos.dmg",
-      "build_number": "243.21565.447"
+      "version": "2024.3.1",
+      "sha256": "a36d46d6a29f5f86991b1d1e8272bbc27bf00a2c5e562fe7fb3f95075badc85c",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1-macos.dmg",
+      "build_number": "243.24978.546"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "358f3a161ef31279bd7bc44325266864d57f79a00e5b5139a9cd52caa76e66da",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.3.dmg",
-      "build_number": "243.24978.50",
+      "version": "2024.3.4",
+      "sha256": "32c0e7faaeb6c90c25192688d9f03c888f7bb957c91796713783b41805c65956",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4.dmg",
+      "build_number": "243.25659.45",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "b32d12edbc56c4bfb071bc13a657499db1294d727a020017874b4da60f9b0e9a",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.3.dmg",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "468914b3f03f8df651a9ac48df163b1fdee2b7f33ab64a71bed899da5427feab",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.4.dmg",
+      "build_number": "243.25659.43"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "b31ed5d07c435146df5a48b5c77caf5b635396ebb023c8acd7ebbd76b8901cde",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.3.dmg",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "7441c8878953c6e46177d9a99d09b328f7c2d493b4f1967ea67276f2f8f9f025",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.4.dmg",
+      "build_number": "243.25659.43"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "1ae18866cb007a1133aba937f1c46a98de7e3f881a23da3b6ad736a38e3500f7",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5.dmg",
-      "build_number": "243.24978.27"
+      "version": "2024.3.6",
+      "sha256": "1677f8b1274149407799ba025f6a9316749a7b8d86ba142f77c807b52874f9fa",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6.dmg",
+      "build_number": "243.25659.34"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.3.2.1",
-      "sha256": "93b58637964adbb7b8be9f69f64546cdf66420c3f4b9ef8548a0a3cf6c80b9c7",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2.1.dmg",
-      "build_number": "243.23654.167"
+      "version": "2024.3.4",
+      "sha256": "8cb255a6b66f77c5233cb2dd4c47cd4c8564c48cee3b1bb40128677a93cc39c8",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.4.dmg",
+      "build_number": "243.25659.41"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.3.4",
-      "sha256": "8a883cc59218904bdc21facf08719e4afb5f8d4c160742bf242d6dba1a35ae57",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.4.dmg",
-      "build_number": "243.23654.180"
+      "version": "2024.3.5",
+      "sha256": "eeaf1a2f88ffd5404d699dd0ea1dc9c6037649db797f0b333ea5f2b66875db5b",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.5.dmg",
+      "build_number": "243.24978.86"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.3.2.1",
-      "sha256": "89a4fc730cdba15d09146d15e9f7fededef2f9ef10a748a386aaddaeb56cbe27",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2.1.dmg",
-      "build_number": "243.23654.157"
+      "version": "2024.3.4",
+      "sha256": "337f80f0a5a9179b64ac4552a89ffc93a1e3f1b5c8a1b94a04a9cad9d0d18808",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4.dmg",
+      "build_number": "243.25659.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,26 +428,26 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "6784b68f9c827a5cacd9247376b17229a8ce6514a6142caa96ceb9df2f47fd0d",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.55"
+      "version": "2024.3.4",
+      "sha256": "e9d601aaed26d8efa82137649acb24c24fdc8d555c42afa9226ed08d3a19fe4d",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.42"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2024.3.4",
-      "sha256": "d968a1fcb1f34b59ce06103e05b20a582346e5cc81c3cf3f799dfc8940e7d79b",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4-aarch64.dmg",
-      "build_number": "243.23654.183"
+      "version": "2024.3.5",
+      "sha256": "1ba33de8b5595a7ab3ab683ed21200c6c884c7c9299a9dfe4414ae29b219dc09",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5-aarch64.dmg",
+      "build_number": "243.24978.79"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "cd2d146b54036d657b68343efb9c5f7cf234353f5ffdc9af85e05f63dbf7777c",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1.1-aarch64.dmg",
-      "build_number": "243.22562.236"
+      "version": "2024.3.2",
+      "sha256": "172a8641249784afe4f73359adb1419c2eb8b00bddfa4182bf691e44b3c4baa4",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2-aarch64.dmg",
+      "build_number": "243.25659.44"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -460,91 +460,91 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "a66df6461724bcd1b2d4ada74ae4fafced3cfb6f9e2206554d786655cb067cc3",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.59"
+      "version": "2024.3.4",
+      "sha256": "4c5e5f50b9209f673ed165c4c1fcb1bc88f4fd3ab2f4ad9740bc8855bb6f4e22",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.52"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "02c436d5cbccee9ac9f2aa50f8254d9352b971296322a3b8efbcb990298b98d0",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "bb5b4dc13f4a7ae5fc1416a54ad65ed7e682ea478aee68b1f7c3d3c70426e136",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.39"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "d20b880918218b5dd75812a34817d4016f1109a23977f1de8aaf1fbad89ad06e",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.46"
+      "version": "2024.3.4",
+      "sha256": "2ce20f6414baf15283d745aea06bcd44213e5b3e0940f8485d1b92e446ca9262",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.39"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg",
-      "version": "2024.3",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3-macos-aarch64.dmg",
-      "sha256": "9c7118db757ba4fa7b6725efa5b006f4e6db47ca2b2948a92e43c435329c9c79",
-      "build_number": "243.21565.447"
+      "version": "2024.3.1",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1-macos-aarch64.dmg",
+      "sha256": "d5000f7309d36ce65929bcdc85b36f543cadb2a5cc2f0675b35edb69489bde8e",
+      "build_number": "243.24978.546"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "48bee7b2dd008ab5fe81052336da2030ac45f6a2de9e2650005f3f3edddb0204",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.50",
+      "version": "2024.3.4",
+      "sha256": "9f5586b202165002f8ecbb6b6ffa332d6116c605eb487e49d50ba4d6b68b8785",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.45",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "4737c340527ebe7b434010d21aac57b3e23625739a06130d7b1058773a2306a9",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "b8f585ff95cfa31a97db3ba98ff84843455b0a89790ea4abbcc8da05c6fa6f4d",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.43"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "9ae7ed7aac293c86db6b7210ff8a53099b4a76d017fc76c24a8b5f73109cacbb",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.54"
+      "version": "2024.3.4",
+      "sha256": "243d94467cfaeccbfcb21976d2bcf262beb31a9d52bb2cf8c6ab998987e4e49c",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.43"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "e0b1a2b44c9943b2fa00536ee9f311c5738d711dad60bba6b779dc75fb3d8113",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5-aarch64.dmg",
-      "build_number": "243.24978.27"
+      "version": "2024.3.6",
+      "sha256": "bf3f08040194b1280a857886ac40c6518f83b40f60a6ee990d348a7e14b2c023",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6-aarch64.dmg",
+      "build_number": "243.25659.34"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.3.2.1",
-      "sha256": "68235be97430c0e2e18b7bdc997604b63c092fa9f0e6529f11d488c44167fb51",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2.1-aarch64.dmg",
-      "build_number": "243.23654.167"
+      "version": "2024.3.4",
+      "sha256": "7d93ff5df263a1526c0cb901e6df2abee547f9e9116f355cfc13a93a20b8ea4a",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.41"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.3.4",
-      "sha256": "32687e28d478ec052444578c4625d441265896e3e297c46b5474d2050663ad37",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.4-aarch64.dmg",
-      "build_number": "243.23654.180"
+      "version": "2024.3.5",
+      "sha256": "0f1c0470eaf046daeb1f1a3a1fa23a90dad94b8b3479d377600e38e4bae14e10",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.5-aarch64.dmg",
+      "build_number": "243.24978.86"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.3.2.1",
-      "sha256": "cc69e6ec0ecf8ecfae47afd17240637a89da8a51a3f77698bd08c611b8d1a9e8",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2.1-aarch64.dmg",
-      "build_number": "243.23654.157"
+      "version": "2024.3.4",
+      "sha256": "7e7745429e3541bd6cfaffda84aba4bcfe252db5cf93c7b2e2c75205217af57a",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.4-aarch64.dmg",
+      "build_number": "243.25659.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
