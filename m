From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.1.8 -> 2024.2.4
Date: Thu, 12 Sep 2024 04:47:22 +0000
Message-ID: <341296.patch.aff3f795644c@nixpkgs.nixlore.dev>
In-Reply-To: <341296@nixpkgs.nixlore.dev>
References: <341296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341296/commits/aff3f795644c3e23f08ad5d6168742bafa88e8fd
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2024.2.0.1 -> 2024.2.1
jetbrains.datagrip: 2024.2.1 -> 2024.2.2
jetbrains.gateway: 2024.2 -> 2024.2.1
jetbrains.goland: 2024.2.0.1 -> 2024.2.1.1
jetbrains.phpstorm: 2024.2.0.1 -> 2024.2.1
jetbrains.rider: 2024.2.2 -> 2024.2.4
jetbrains.ruby-mine: 2024.2.0.1 -> 2024.2.1
jetbrains.rust-rover: 2024.1.8 -> 2024.2
---
 .../editors/jetbrains/bin/versions.json       | 256 +++++++++---------
 1 file changed, 128 insertions(+), 128 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 64ac4c678559..667cc1ac5e41 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,18 +11,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "1363dcf718597aefacf2beca887e71a19c9b733cc044b24ff8b8db1253b643cd",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.413"
+      "version": "2024.2.1",
+      "sha256": "90c6ad146b55909ff4e09cf7290c51db2d3f94985e972133c81ad30c4654c74e",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1.tar.gz",
+      "build_number": "242.21829.173"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "dc6bae6c5ca4daa6d3eefd131d48f20810540f75ac635ed56eea7d00de9c0ee1",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.1.tar.gz",
-      "build_number": "242.20224.385"
+      "version": "2024.2.2",
+      "sha256": "989599d5f2c900219d3cac75557655927f0b2f95224c9cf3b1ec9ba3167bfc07",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2.tar.gz",
+      "build_number": "242.21829.162"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -35,18 +35,18 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "a397ec10b27ed309ddc7287d43c89f6cddb55f129ea5bd5c298483dd2c33bffb",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.tar.gz",
-      "build_number": "242.20224.368"
+      "version": "2024.2.1",
+      "sha256": "bc4027c3322004d041571ede49f1dc3656d7abcecf6bdeb9caab191264e60fcb",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.1.tar.gz",
+      "build_number": "242.21829.203"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "d55c87c1bd1b886841e807098d4c3c2575ad21f838f6920c86f84c647915f62e",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1.1",
+      "sha256": "9305eb0c8985cf02a43c45002d7676323a84f5a4a544a0458468a49347e6ed57",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1.tar.gz",
+      "build_number": "242.21829.220"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -75,10 +75,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "182392496510eed42c7b1f4616e6c9e5b546348ea8c235cc74da131bcbd56d29",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "a9df519875815cd05b65324b4f0343584bd88f72df88d82a8dd87fc501b2c001",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1.tar.gz",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -100,26 +100,26 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "69eb9b7078d192d8f353e24fc88845d912f0056c165b1b0f01faf036889b48a1",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2.tar.gz",
-      "build_number": "242.20224.431"
+      "version": "2024.2.4",
+      "sha256": "b6462b294e23b46cc946f46c01759c709ca7a41c367fa87206f7992d45142602",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4.tar.gz",
+      "build_number": "242.21829.210"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "9e3ca43d2cd0c22b254033c9fea4c54707310a39a2b4b1ff270a480b53fd3518",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.425"
+      "version": "2024.2.1",
+      "sha256": "246640c171b9e89c135360ae52b6720f1d18e591f9c16023b14b6597131833be",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1.tar.gz",
+      "build_number": "242.21829.150"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.1.8",
-      "sha256": "c4b6a3f1eb23a17c4a09344073f4039d0cd51c5a6991fe7bdfd761edc422b703",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8.tar.gz",
-      "build_number": "241.18968.39"
+      "version": "2024.2",
+      "sha256": "53c076815e257e917a5a3dba53a5990e079a83b69195d57a2c0c72fb61ae76e8",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.tar.gz",
+      "build_number": "242.21829.198"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -150,18 +150,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "9a8d26655b264cfbbf25fe4a20d9fdf36e1f091420407f9e367983165dec0068",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.413"
+      "version": "2024.2.1",
+      "sha256": "2570ecc174498cd137d0df877ddc174a8dab51297851170a8438338361b1674c",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.173"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "6ca837be2f61e1db0d1a84b6c2a98d963d3625aa70fbdf6dfa9f73a9eb0c0b4d",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.20224.385"
+      "version": "2024.2.2",
+      "sha256": "1d915eb7426693fe490cfcd5b484f0e1c9d45c21a4050242101dbe33905a42ee",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.21829.162"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -174,18 +174,18 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "b184c5f06755fcd849071da93f2046fec20f8183691663cbac817f52ae418e76",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.368"
+      "version": "2024.2.1",
+      "sha256": "9dfe0228b651421e0972915472ea34a80940bf4b13a922b405d88207c4140c47",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.203"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "52756190f5c26d82a2ed17168483aaddc11ae052c12bae5055faeac6b2230e5a",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1.1",
+      "sha256": "92382b20b570621811bff7e92fe9ab4adae26e4656e60912810bbe1b073f8bb1",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1-aarch64.tar.gz",
+      "build_number": "242.21829.220"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -214,10 +214,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "727e654db648da159e9f2ff013fc612cb2b2034dc8090af6b12b22ddc39e53f4",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "c360347841f3631e09b91a99e73433525508ef2b9ebac10ae6f0a518335a815e",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -239,26 +239,26 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "ad60928941054d4e7171fc90b93bc63d007dbc200cef4896518b9aac0815629f",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.20224.431"
+      "version": "2024.2.4",
+      "sha256": "7f48d11f6ce272d703d2fecd4b3122bc2538603757485017c0ac7f4014843f38",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4-aarch64.tar.gz",
+      "build_number": "242.21829.210"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "41f71e86c944ad6d5111402afdd4567387ce6099a3c8000739919dc58199f259",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.425"
+      "version": "2024.2.1",
+      "sha256": "c45cead59007fc00b68e450724618534d4c8f649d72da8c1afadcc0aa6014ad0",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.150"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.1.8",
-      "sha256": "1dc44db7d7f83c1e41dfd7739ac58743e0201d0a348e601248fe6ec59e4a9834",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8-aarch64.tar.gz",
-      "build_number": "241.18968.39"
+      "version": "2024.2",
+      "sha256": "6af71fbb8f8e1eb7ab2ddab7ecaf6ecca89eedf37d24ebbf1607c158328b7c96",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2-aarch64.tar.gz",
+      "build_number": "242.21829.198"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -289,18 +289,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "3f5c90de4ed523bc090ec6ab7bb199c5609f9dc58146c7c164fc716a4aeca20c",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1.dmg",
-      "build_number": "242.20224.413"
+      "version": "2024.2.1",
+      "sha256": "b5eeedf09b62bba538e630e19f93d339639ec2a646da32b027d4bd66b7d54b7d",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1.dmg",
+      "build_number": "242.21829.173"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "2053c1305fbabee20cf8a26aee2b939ff8965b2f7402639c09652798ebd37da6",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.1.dmg",
-      "build_number": "242.20224.385"
+      "version": "2024.2.2",
+      "sha256": "bc6247f976dfc216c86f9ff05a8401172af213230464bcff247ee432ce3140f4",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2.dmg",
+      "build_number": "242.21829.162"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -313,18 +313,18 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "630ee3bfb6537c5da26aa7907027788f287d4e42fe24ba1f6eca037eb6afea42",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.dmg",
-      "build_number": "242.20224.368"
+      "version": "2024.2.1",
+      "sha256": "4fabb5e9ea13fc1380779502915f0d6741ee75742a535ced679f68d72d40a41c",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.1.dmg",
+      "build_number": "242.21829.203"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "5454717fe28e3b8377b4d58844e039717c1fd3a5b9eaa430c30185dce5280c19",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1.dmg",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1.1",
+      "sha256": "44c84b628665b4778ae4981419b796f0eed3942d43a99b2f7692706452aef493",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1.dmg",
+      "build_number": "242.21829.220"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -353,10 +353,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "4913211a8e2b52407b003f5fab5b268b7211d57df96cc17ae64f87293184698e",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1.dmg",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "19c03065045eb8acfd1a2aad24de23a057f630e75761edf71927a31c0c942873",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1.dmg",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -378,26 +378,26 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "dbaf051c31fb04ddca31c38b1bf76b9f4332db67dd414dca56369a63203a42a2",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2.dmg",
-      "build_number": "242.20224.431"
+      "version": "2024.2.4",
+      "sha256": "cb15c63682da744c78d65584c74817487c9b6d0e20311715392460263ff51f8b",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4.dmg",
+      "build_number": "242.21829.210"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "bb51be85686deef7cf665a5bf8a461a846e2b69d64817d43c9c47a184ad98a24",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1.dmg",
-      "build_number": "242.20224.425"
+      "version": "2024.2.1",
+      "sha256": "3bc2e6e43fae8f799c4a5d42a4c33d9ae13039b40e7c28bd010a77c5cb8e421f",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1.dmg",
+      "build_number": "242.21829.150"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.1.8",
-      "sha256": "1bfada79e7ec2166c43a6dcc65bf2387f70422e35b6511623e48ed66bbbdcdb1",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8.dmg",
-      "build_number": "241.18968.39"
+      "version": "2024.2",
+      "sha256": "80f995b53bf59dce729b8a6b13dff105c205b5f32b7e266135450975ac96ee7c",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.dmg",
+      "build_number": "242.21829.198"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -428,18 +428,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "92f17a4cad5f027f940e59146fe626c421ad5be585e1f37c0e9879b49e99834e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.413"
+      "version": "2024.2.1",
+      "sha256": "40564665e759ef179dbf542abe8af57bb15f16c8d05d9c18c700ae81755e6516",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.173"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "6b8505ef67de19f312ce78bdbc067093aa95f78407a863b6baa16c7df98a6a98",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.1-aarch64.dmg",
-      "build_number": "242.20224.385"
+      "version": "2024.2.2",
+      "sha256": "9f92c4ba7d60a9df1e4450278125733ba1fed499d4a27bbd753d8c0d33a57dcb",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2-aarch64.dmg",
+      "build_number": "242.21829.162"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -452,18 +452,18 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "a66f93350e9251ba34a1d3cf6061fc9ad5c5351b328a15be906a8706b8be2ded",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2-aarch64.dmg",
-      "build_number": "242.20224.368"
+      "version": "2024.2.1",
+      "sha256": "8a8242c53ddc85304922552fdf424fbe31b729f549feda30b8e6a982c5447f4d",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.203"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "100cbfc7ac2955869f933ff61c73001d6255b69dc3f8cd36d2018a9ba939b367",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1.1",
+      "sha256": "0ba62dbed71550a9c1e1535f6a1d6dbfe826d0bf1f7da84e40d9dee9b8e358b8",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1-aarch64.dmg",
+      "build_number": "242.21829.220"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -492,10 +492,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "fa6e248516f3936abca873d9c99783d7fc826e36995bd9c0b57b407bf7144463",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "84ce46f11f5748dac2fe2a209d3b97984546e38cc39799838eeab681301306cc",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -517,26 +517,26 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "ccc84f707e576b836e188dbe4d816d0643a685f81f433f795b0e3d5125963b16",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2-aarch64.dmg",
-      "build_number": "242.20224.431"
+      "version": "2024.2.4",
+      "sha256": "d240c6e018c63f154e7575ca759ce338995068696bfb20d70b46860acbb8edab",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4-aarch64.dmg",
+      "build_number": "242.21829.210"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "982773ca00ef81795b71137db98fce476fd554e13ef226ed86eb4d5abfc47f3c",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.425"
+      "version": "2024.2.1",
+      "sha256": "feca00900fc89e03c92a12d2643e927daa47eb026db2bf635b058c5e292a45a4",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.150"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.1.8",
-      "sha256": "533bb27ab515989b946bd5c72d0fa36417b248a8d2ec9f16a6ca32cc98e56048",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8-aarch64.dmg",
-      "build_number": "241.18968.39"
+      "version": "2024.2",
+      "sha256": "1f8e9a3d53eed9a7b292db588d1f75822c363172117c6e69a30fd369907c2bf9",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2-aarch64.dmg",
+      "build_number": "242.21829.198"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
