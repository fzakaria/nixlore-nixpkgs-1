From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.3.1 -> 2024.3.3
Date: Thu, 30 Jan 2025 08:42:45 +0000
Message-ID: <377922.patch.af4888070b05@nixpkgs.nixlore.dev>
In-Reply-To: <377922@nixpkgs.nixlore.dev>
References: <377922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377922/commits/af4888070b055f068cdf6ed0ab6e330e64476374
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2024.3.1.1 -> 2024.3.2
jetbrains.goland: 2024.3.1 -> 2024.3.2
jetbrains.idea-community: 2024.3.1.1 -> 2024.3.2
jetbrains.idea-ultimate: 2024.3.1.1 -> 2024.3.2
jetbrains.phpstorm: 2024.3.1.1 -> 2024.3.2
jetbrains.ruby-mine: 2024.3.1.1 -> 2024.3.2
jetbrains.rust-rover: 2024.3.2 -> 2024.3.3
jetbrains.webstorm: 2024.3.1.1 -> 2024.3.2

(cherry picked from commit b90638c68d93a23a06f0f0ad76f612c7be15c450)
---
 .../editors/jetbrains/bin/versions.json       | 256 +++++++++---------
 1 file changed, 128 insertions(+), 128 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index a5a884fcb2d4..6ac306823db8 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,10 +11,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "054eff2dcdb7779b97d940b5425ae7c56bfafd657367e3a749275ef6a0a40368",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1.1.tar.gz",
-      "build_number": "243.22562.225"
+      "version": "2024.3.2",
+      "sha256": "f21d72269bc0f3ce618f925ded44b5da440bcf1ec4ef3d83335acd90d020b6fa",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.2.tar.gz",
+      "build_number": "243.23654.114"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -43,26 +43,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.3.1",
-      "sha256": "028cb0c004c1f0d6e46ce897784ea37291900a85ea49df47678c86aaea1ea681",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.1.tar.gz",
-      "build_number": "243.22562.186"
+      "version": "2024.3.2",
+      "sha256": "6700ec71240cbde6002e9b28680b02f3a4b9ee0a7bd7a4d3bf5a13f67b8d53af",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.2.tar.gz",
+      "build_number": "243.23654.119"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "b183b126de2cd457475eea184874b5da2fa33ba5ae2ff874bdc8c1d534156428",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1.1.tar.gz",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "ad9d587b704806d9a21dfebe5c51415df94699bba958d7133763cfd56934ced8",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2.tar.gz",
+      "build_number": "243.23654.117"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "d80684aa73fe9dee14ea405058d54a34340266cf675bfbaf4c760da6eb2d3fe9",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1.1.tar.gz",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "05f30fff53c1b73f9c261e812c236134e203bf7d847424a27d9409fd6b0b6fcb",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2.tar.gz",
+      "build_number": "243.23654.117"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,10 +75,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "8bb909b6322f296d4e44265223cffca2649e4344d1233b670f751c5b2d7ae698",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1.1.tar.gz",
-      "build_number": "243.22562.233",
+      "version": "2024.3.2",
+      "sha256": "922f11f877b66d1815d5440b4891421269d2d235112e2fa6270b61096db36c2f",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.2.tar.gz",
+      "build_number": "243.23654.115",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -108,26 +108,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "fe849fd90725f12c6dabb20973f1d5eb6fc9baddd692961197527326639d7def",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1.1.tar.gz",
-      "build_number": "243.22562.213"
+      "version": "2024.3.2",
+      "sha256": "8c064b6119062ae568df795c45054cbdf608951e9c59957d95879fed7c30714e",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2.tar.gz",
+      "build_number": "243.23654.112"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.3.2",
-      "sha256": "c6549572baa913c9842b0227257f7477531269393d5989622a3d0b802b999bf8",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.2.tar.gz",
-      "build_number": "243.22562.230"
+      "version": "2024.3.3",
+      "sha256": "abb5738327c0530c05be26b65abaead342e6aedb409b481dd537274d3dfd33f0",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.3.tar.gz",
+      "build_number": "243.23654.116"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "275999ca069658257d6f06875f283abf9c0b102bdf812cf7eefe86a1dda90c1b",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1.1.tar.gz",
-      "build_number": "243.22562.222"
+      "version": "2024.3.2",
+      "sha256": "2e9054ae506e578cf89e4cea017d953c416281470a4a5728b157e43ac4888d4e",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2.tar.gz",
+      "build_number": "243.23654.120"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,10 +150,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "dacd54a45145ed65b2c40520706432449e4bc3ff2bb23be6cb1fb4c73d9db223",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1.1-aarch64.tar.gz",
-      "build_number": "243.22562.225"
+      "version": "2024.3.2",
+      "sha256": "95c19bbc97ebac6e61db214548a547dd3892e0e3520682a443006b4a682451df",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.23654.114"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -182,26 +182,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.3.1",
-      "sha256": "9292d1502e3fada094469c590a59465d105fb6c81988f5414dac792ef3ae9dc5",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.1-aarch64.tar.gz",
-      "build_number": "243.22562.186"
+      "version": "2024.3.2",
+      "sha256": "46a83f45cbc7193483d19cacd79ab310adb7b88af859903c2dc7713835d53f6c",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.23654.119"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "8e82e9c1ff8bc561df88d9c6ef3b83498aecdac6f980b9df0cb183bc6dca0c90",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1.1-aarch64.tar.gz",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "0135027b97fcabd8f9e31d34cd2444323c63c894ef3f8c6eaf734fbecb8694ef",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.23654.117"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "b3487662edf0904de4bfcd069231068350f7d8e964c0718b88ecbc18a83e5f47",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1.1-aarch64.tar.gz",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "d41082d25ec1639d399a5cbbabf29afa8082d6eddff8b24e56107f159dbe85b4",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.23654.117"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,10 +214,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "d6f0cb476f3a83636b14e7b678d2e0a7f47e060c63bf31a5d645ee7e18adb0fa",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1.1-aarch64.tar.gz",
-      "build_number": "243.22562.233",
+      "version": "2024.3.2",
+      "sha256": "b01643f20e9db333baa5204f8e0cf7da2eb952ca9e5a526290daf8cb4b14b74f",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.23654.115",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -247,26 +247,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "af3cf7b5e8ac4306a4f5f03bcfc3425aa7ed3aa71f61213d85fd4f5a3d425b75",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1.1-aarch64.tar.gz",
-      "build_number": "243.22562.213"
+      "version": "2024.3.2",
+      "sha256": "8d6981e056bfded160b2a14d81aaa3ca45d1b102a9f58c11578389988c8c6441",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.23654.112"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.3.2",
-      "sha256": "d5187d7d449d1b1ec6ff2699c0ccdb3c3280841360d3f43c0318a41b865064c8",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.2-aarch64.tar.gz",
-      "build_number": "243.22562.230"
+      "version": "2024.3.3",
+      "sha256": "7e002489c7167f39744d746127dc7a3f06d5cfbf9d63aa6a2835b0a80a261155",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.3-aarch64.tar.gz",
+      "build_number": "243.23654.116"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.1.1",
-      "sha256": "b136ec6696a47511a7396eb5416ff055964a040d72ed29eb6c362e1b37ce0ab5",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1.1-aarch64.tar.gz",
-      "build_number": "243.22562.222"
+      "version": "2024.3.2",
+      "sha256": "9914fe6e6b5f0a7e87c9628fdf70b5083b68ec14b8873ad6847e4ea8e8c80a96",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.23654.120"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,10 +289,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "276ae335421b6eddd1d7fbdc27fc826bf7ffa68e32a23f9335ff8be88d89b747",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1.1.dmg",
-      "build_number": "243.22562.225"
+      "version": "2024.3.2",
+      "sha256": "ecfb07f2ed3985a82faa940df4bbf195c421ba9a32c2c85dd56f057f40b9af38",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.2.dmg",
+      "build_number": "243.23654.114"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -321,26 +321,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.3.1",
-      "sha256": "ec442f7a42cd95a7956d0ff4eb039f856e99451685a537dda9d67fbcd5b729e6",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.1.dmg",
-      "build_number": "243.22562.186"
+      "version": "2024.3.2",
+      "sha256": "a8a0567d571f5bb94fe48cba6035db054f07db87c353765c823c90cb2f9783a1",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.2.dmg",
+      "build_number": "243.23654.119"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "505d978a27d0691a7ad8070c005e74bb13862fbb880b75ae924aa4f4558047a0",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1.1.dmg",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "d60b7148d6d0da8d3bf1d43282d282d41ea8d7b3443d8173d4dd1e692c44ce9a",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2.dmg",
+      "build_number": "243.23654.117"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "eca0be9cd1d35df6453075dd447c8945d97134b90d1de4313e9b98069d3a39a3",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1.1.dmg",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "eaa4fc6f6aecdf023965d76f391fa5d438193d1f2fe42d6a8c2cffab7599c22b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2.dmg",
+      "build_number": "243.23654.117"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,10 +353,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "30a6f0cffa15034578bd026a80d3faf4469c2123d319a805cc31bfc59f2097a8",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1.1.dmg",
-      "build_number": "243.22562.233",
+      "version": "2024.3.2",
+      "sha256": "df4b63e60d22a63d75f1780dc1354b570982eca6d4462ced232c2492a158d520",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.2.dmg",
+      "build_number": "243.23654.115",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -386,26 +386,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "6762f4987be03eb4d6adccc8b9e093598a86c77d341695792c985d9a35b84703",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1.1.dmg",
-      "build_number": "243.22562.213"
+      "version": "2024.3.2",
+      "sha256": "a70feb35207706d25d5da7357f4e3ac0d8af63c43e6bbe0d350681745586dd2e",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2.dmg",
+      "build_number": "243.23654.112"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.3.2",
-      "sha256": "85ba87fc294d957c3e8efe51633589fd252bc9e6608eb2dbe4b8e5492ef75788",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.2.dmg",
-      "build_number": "243.22562.230"
+      "version": "2024.3.3",
+      "sha256": "b33400542422d7b3a0206014347de2e7a299c76b49ebf8aa8c8728f2a995309c",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.3.dmg",
+      "build_number": "243.23654.116"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "cff8b644670fc36aea9f37cd26dbfc1418177b835dd455beb99b8fa483d68063",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1.1.dmg",
-      "build_number": "243.22562.222"
+      "version": "2024.3.2",
+      "sha256": "c95225ad78b1109feccf539c9005aa3ddf1388459a3af0fa49571f5643591dbd",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2.dmg",
+      "build_number": "243.23654.120"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,10 +428,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "57d7040f197dc1859ab16636bbb7006acc542eb15d1892692e78dc205bae2502",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1.1-aarch64.dmg",
-      "build_number": "243.22562.225"
+      "version": "2024.3.2",
+      "sha256": "fd9fdca6467ddc6baf24f85afb1b5f07b907521102523a8379ea35acd58492ee",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.2-aarch64.dmg",
+      "build_number": "243.23654.114"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -460,26 +460,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.3.1",
-      "sha256": "4805e527a7d0cb66c278fcdba70468e14854defc3619edad439763d355303eba",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.1-aarch64.dmg",
-      "build_number": "243.22562.186"
+      "version": "2024.3.2",
+      "sha256": "75579b5b6815d3f365c72b18d0455eb8402ae0a53d714e2776a75716383d402e",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.2-aarch64.dmg",
+      "build_number": "243.23654.119"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "ea8c050308c46e276055193d882daa6d965f33256a447c05d5ad9f22b54e5d14",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1.1-aarch64.dmg",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "1cc440d163460d345aa31ccb9ca9309218f4f887ceddcd8eddf96d09b0218250",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2-aarch64.dmg",
+      "build_number": "243.23654.117"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "308773c0f5d15754fbdf1bbaf2155e34b8808880afdee55e5ac8bad8d477162d",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1.1-aarch64.dmg",
-      "build_number": "243.22562.218"
+      "version": "2024.3.2",
+      "sha256": "60c96ca67507f811d66ac1fa42a2a93d3310c4457f32689a6e10d0a04e6bc34a",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2-aarch64.dmg",
+      "build_number": "243.23654.117"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,10 +492,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "8d9a3251fea4611c8b90d010571965993836ff1738bc55c2c3692f37f6169eed",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1.1-aarch64.dmg",
-      "build_number": "243.22562.233",
+      "version": "2024.3.2",
+      "sha256": "0fcec802f70143b926db9ce7700331dadf85063ea310cbb0360bc7428ec385bf",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.2-aarch64.dmg",
+      "build_number": "243.23654.115",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -525,26 +525,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "1e96dcbaf0b6d6821de44f394a671780b21e88fbb05a3cf67d90fcfb9dcbc559",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1.1-aarch64.dmg",
-      "build_number": "243.22562.213"
+      "version": "2024.3.2",
+      "sha256": "c2285b17539f77667897dc2534182f0d9f1e8f8cd48c970f1ea9fa37b38704ce",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.2-aarch64.dmg",
+      "build_number": "243.23654.112"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.3.2",
-      "sha256": "2d715c9a4137815a45abcd208121ef5d66f2b89d3f041d5e905e45c487834985",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.2-aarch64.dmg",
-      "build_number": "243.22562.230"
+      "version": "2024.3.3",
+      "sha256": "0777399d545ff01a4c65fde3eaa7917556b60d1cc474a29dc68bb20fcf717575",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.3-aarch64.dmg",
+      "build_number": "243.23654.116"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.3.1.1",
-      "sha256": "afa44c3603ecdf093ab701b19e6bfc5379a45f27c0df54a507d48c20b7941bb8",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1.1-aarch64.dmg",
-      "build_number": "243.22562.222"
+      "version": "2024.3.2",
+      "sha256": "de4ac18cf6002b7540a9fe3ec5c774cd4cf4021bf57893164e38971ec1efc2b4",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.2-aarch64.dmg",
+      "build_number": "243.23654.120"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
