From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] jetbrains: 2024.1.7 -> 2024.2.1
Date: Thu, 15 Aug 2024 05:09:04 +0000
Message-ID: <334777.patch.2620b98e02ba@nixpkgs.nixlore.dev>
In-Reply-To: <334777@nixpkgs.nixlore.dev>
References: <334777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334777/commits/2620b98e02ba839f168d0d4f5dc53df007b225f5
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2024.2 -> 2024.2.0.1
jetbrains.idea-community: 2024.2.0.1 -> 2024.2.0.2
jetbrains.idea-ultimate: 2024.2.0.1 -> 2024.2.0.2
jetbrains.rider: 2024.2 -> 2024.2.1
jetbrains.rust-rover: 2024.1.7 -> 2024.1.8
---
 .../editors/jetbrains/bin/versions.json       | 160 +++++++++---------
 1 file changed, 80 insertions(+), 80 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index a87e4bcffde8..cae5ac6e1753 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,10 +11,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "68400842afee57c35d73fdcf3161146d6679f37111bd7d9eff9cad8ce360e079",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.tar.gz",
-      "build_number": "242.20224.384"
+      "version": "2024.2.0.1",
+      "sha256": "1363dcf718597aefacf2beca887e71a19c9b733cc044b24ff8b8db1253b643cd",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1.tar.gz",
+      "build_number": "242.20224.413"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -51,18 +51,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "f6a6a1e5d1603a13a3f9a6d3921a16bed3e54fbe803fbf851630104216e2b674",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "acca1c3dde049895a11069f1c3245f69cfe64fdfc520ab0a0ea8b684b53b50cd",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2.tar.gz",
+      "build_number": "242.20224.419"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "293fa50d4cbae4da55526b72c19650eca26efc8ef3a7107fed2371b70b812d6f",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "cf2159b9ea61ea910d27ad0e661cdd93575f65cdb443f99bd15600f5960b7f4b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2.tar.gz",
+      "build_number": "242.20224.419"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -100,10 +100,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "b68cc7f109347cedb93817cc35a6e1f0089b205e6ae5ae8ce400fbb2ff613c0a",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.tar.gz",
-      "build_number": "242.20224.401"
+      "version": "2024.2.1",
+      "sha256": "2d14917d527120a98c1d71b94ba430fe9bb7f2358290710d74fd121426cffa4e",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1.tar.gz",
+      "build_number": "242.20224.418"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -116,10 +116,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.1.7",
-      "sha256": "6c0b955d261ab222dc5cbddeac5d790bcced4d25b465571e38bfe916bf80fa77",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.7.tar.gz",
-      "build_number": "241.18034.106"
+      "version": "2024.1.8",
+      "sha256": "c4b6a3f1eb23a17c4a09344073f4039d0cd51c5a6991fe7bdfd761edc422b703",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8.tar.gz",
+      "build_number": "241.18968.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -150,10 +150,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "1ef84615b71f0b5866d7db515855322cd9bbeaf8d4925cf58ad646f372caad44",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.384"
+      "version": "2024.2.0.1",
+      "sha256": "9a8d26655b264cfbbf25fe4a20d9fdf36e1f091420407f9e367983165dec0068",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1-aarch64.tar.gz",
+      "build_number": "242.20224.413"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -190,18 +190,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "7406fc8ea5b8cf6716c84d5bc208d29bdc22c42e3c83d101f6314453bacfe7fc",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "1f8bc10d63e0878fcc95aa787f7859e106f144fae2334bc71b2514a5189f7b45",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2-aarch64.tar.gz",
+      "build_number": "242.20224.419"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "c2a5071e10f69f80889c8c310b6534a578fd90a7f11208f988caf070a3e650ec",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "0da7909451157394d190b5041aaa61475ab30afd7af16a77651b40b90b78ef0e",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2-aarch64.tar.gz",
+      "build_number": "242.20224.419"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -239,10 +239,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "27248613777239d43d8377261b860f6b748859045196dcc57327afd126dcb9c5",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.401"
+      "version": "2024.2.1",
+      "sha256": "cd969fc84eaa87dfa1de2587b3ba974e6d8961895541732e9c1617c260ce8450",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.20224.418"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -255,10 +255,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.1.7",
-      "sha256": "a3dcfc565b74be5ce85399b4868cc07b4e498db29c4b34fe78a23455fe62318e",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.7-aarch64.tar.gz",
-      "build_number": "241.18034.106"
+      "version": "2024.1.8",
+      "sha256": "1dc44db7d7f83c1e41dfd7739ac58743e0201d0a348e601248fe6ec59e4a9834",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8-aarch64.tar.gz",
+      "build_number": "241.18968.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -289,10 +289,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "faf9d8451105a12a19d32a4774bda8c803b5dd1e7a87bbbe85f9c1966f3eeb73",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.dmg",
-      "build_number": "242.20224.384"
+      "version": "2024.2.0.1",
+      "sha256": "3f5c90de4ed523bc090ec6ab7bb199c5609f9dc58146c7c164fc716a4aeca20c",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1.dmg",
+      "build_number": "242.20224.413"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -329,18 +329,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "1a3c20c2ab9f1aadee441d46f90c39b6c04bf49862a73d1ab360ba1ecbed2eb2",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.1.dmg",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "3b5d0f9de135e681cbbe06fc3e1ed00a798102174a7baba6edf7061582ea8d7b",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2.dmg",
+      "build_number": "242.20224.419"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "e8b6969cc09fe9864eacb630b392a77b62c0a3c71283d358ad2e41520249e1c3",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.1.dmg",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "fde5ffcba501bd94139115266b71dff76ec199ea35ff0673e7b7afea73aeb80b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2.dmg",
+      "build_number": "242.20224.419"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -378,10 +378,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "3baff717a1725ee7bb6864114d9340c50f2853ad0337179c716be38971fef03b",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.dmg",
-      "build_number": "242.20224.401"
+      "version": "2024.2.1",
+      "sha256": "5631e697ed41713df06c1fe71d6d5e0b39360afb2a1babd103b876f83dff7aa1",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1.dmg",
+      "build_number": "242.20224.418"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -394,10 +394,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.1.7",
-      "sha256": "683b559ac0d9f00885ba22e706d3d89ff6a9aa5187d8d295fea0b8bfa57f3e6f",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.7.dmg",
-      "build_number": "241.18034.106"
+      "version": "2024.1.8",
+      "sha256": "1bfada79e7ec2166c43a6dcc65bf2387f70422e35b6511623e48ed66bbbdcdb1",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8.dmg",
+      "build_number": "241.18968.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -428,10 +428,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "6ea85edca683630cd83c9b1bf8cc25dc0bb45c24b49bcccf29090ac472f1e210",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2-aarch64.dmg",
-      "build_number": "242.20224.384"
+      "version": "2024.2.0.1",
+      "sha256": "92f17a4cad5f027f940e59146fe626c421ad5be585e1f37c0e9879b49e99834e",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.0.1-aarch64.dmg",
+      "build_number": "242.20224.413"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -468,18 +468,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "a6252e95a925bb8b66ef2e96c93ccad121160b7cfc32469247b7f8f28e63a3dd",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "fbf6e1f8dd19d5a467426c1ca174b21cb71deaaf1f4dd5a3cfdf6cf2a54ba5ce",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2-aarch64.dmg",
+      "build_number": "242.20224.419"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "9f36246932f2f837d45bb9a6801c5291bb22968df091c6c9d4532acfdbe5eae1",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.387"
+      "version": "2024.2.0.2",
+      "sha256": "03866cf637bc0698e6764fe18d2af98a7065c9c9ca0b847953df0ccc42d65b3d",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2-aarch64.dmg",
+      "build_number": "242.20224.419"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -517,10 +517,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "7fb70db8a485f6b1014f28d6bec090a331a18b0ccc749406ade757bee1ab75ad",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2-aarch64.dmg",
-      "build_number": "242.20224.401"
+      "version": "2024.2.1",
+      "sha256": "2e6307f1d4f5456ce8660331f16127111b819d41c907f9cd1134180828edc4a4",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1-aarch64.dmg",
+      "build_number": "242.20224.418"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -533,10 +533,10 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.1.7",
-      "sha256": "4d21eafc858e45e1085058609497ac389298da5e1b6b1de6a87e734c45e0a8a1",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.7-aarch64.dmg",
-      "build_number": "241.18034.106"
+      "version": "2024.1.8",
+      "sha256": "533bb27ab515989b946bd5c72d0fa36417b248a8d2ec9f16a6ca32cc98e56048",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.1.8-aarch64.dmg",
+      "build_number": "241.18968.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
