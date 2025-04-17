From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.3.1 -> 2025.1
Date: Thu, 17 Apr 2025 02:51:12 +0000
Message-ID: <399364.patch.3692aa1fabce@nixpkgs.nixlore.dev>
In-Reply-To: <399364@nixpkgs.nixlore.dev>
References: <399364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399364/commits/3692aa1fabce7f8f35aa9d5b0b0b16f1ab0144a7
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2024.3.4 -> 2025.1
jetbrains.datagrip: 2024.3.5 -> 2025.1
jetbrains.dataspell: 2024.3.2 -> 2025.1
jetbrains.gateway: 2024.3.3 -> 2025.1
jetbrains.goland: 2024.3.5 -> 2025.1
jetbrains.idea-community: 2024.3.5 -> 2025.1
jetbrains.mps: 2024.3.1 -> 2024.3.2
jetbrains.phpstorm: 2024.3.5 -> 2025.1
jetbrains.pycharm-community: 2024.3.5 -> 2025.1
jetbrains.pycharm-professional: 2024.3.5 -> 2025.1
jetbrains.rider: 2024.3.6 -> 2025.1
jetbrains.ruby-mine: 2024.3.5 -> 2025.1
jetbrains.rust-rover: 2024.3.7 -> 2025.1
jetbrains.webstorm: 2024.3.5 -> 2025.1
jetbrains.idea-ultimate: 2024.3.5 -> 2025.1
---
 .../editors/jetbrains/bin/versions.json       | 472 +++++++++---------
 1 file changed, 236 insertions(+), 236 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index dfb9764cd741..53bed7b727e0 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,50 +11,50 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "c23b9aeb1fdd9f88ab977186e9e4558cdb9bdb5e498b7716f4255a845f8880fd",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4.tar.gz",
-      "build_number": "243.25659.42"
+      "version": "2025.1",
+      "sha256": "2d1e8d1b8639c29045161567bc3fc8cdfbd9c8fe549d2da92d25e9d9a75c408d",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.tar.gz",
+      "build_number": "251.23774.442"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "aafe50930e565e4b94dc6af43140d7bb68b937b8f1dc3d3235d2054071397b0f",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5.tar.gz",
-      "build_number": "243.24978.79"
+      "version": "2025.1",
+      "sha256": "d64bb300274f2509dde9a3c73eb66f45d18158bf46c9e61d3dfc602de8f83b5d",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1.tar.gz",
+      "build_number": "251.23774.426"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2024.3.2",
-      "sha256": "2a59cb71f21f43ff05b385352e51c3670a13dcf2f287034185d4af101880c68f",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2.tar.gz",
-      "build_number": "243.25659.44"
+      "version": "2025.1",
+      "sha256": "d0078ceae9f7ae8cc6b57223874e3a818383aedf10fa8b73b2d34a522c52e53d",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.1.tar.gz",
+      "build_number": "251.23774.439"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "4266bc5bceba9c053d5a3b7b74591bf5bc52f11a4deb4bbe4bab03fc97c5b36c",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.3.tar.gz",
-      "build_number": "243.24978.56"
+      "version": "2025.1",
+      "sha256": "d00276adceee00ea5555013778d3ed25254b60383d43e6d4b7f892b10681c673",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1.tar.gz",
+      "build_number": "251.23774.441"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "d59f537fb8d9c741a704605ec00c4b4230211301cd0609c73c66d5edb4eb9340",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.5.tar.gz",
-      "build_number": "243.26053.20"
+      "version": "2025.1",
+      "sha256": "cc22617f9be233a13644d653f20cba29b05295bcb5bb77ac9621ee5447ae349a",
+      "url": "https://download.jetbrains.com/go/goland-2025.1.tar.gz",
+      "build_number": "251.23774.430"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "8a287528d830e6cdec2ded13c974c39a35b7555243c22d8b83113c96c26630aa",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.5.tar.gz",
-      "build_number": "243.26053.27"
+      "version": "2025.1",
+      "sha256": "d73a0182c9e9660789a6998a5f5743a6c2263e49aabd8ada1108efd575d9ec1e",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.tar.gz",
+      "build_number": "251.23774.435"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -67,67 +67,67 @@
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2024.3.1",
-      "sha256": "b0e1f7bbc56ddf706510a420783418bc61e80bc4ea3c23ae60fb09cee846f01b",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1.tar.gz",
-      "build_number": "243.24978.546"
+      "version": "2024.3.2",
+      "sha256": "54896e4c0a22c2ca27815da40be80f70b40b0d45e86d9bce957e47316f2ad342",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.2.tar.gz",
+      "build_number": "243.24978.603"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "e12efb584eb9b632703d1bee9986d95ac09aceaf76ca40e9188d82b713ff0fc1",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5.tar.gz",
-      "build_number": "243.26053.13",
+      "version": "2025.1",
+      "sha256": "2ead794b5bc6d31be4ad886788110e9d8e5c708e2e542b20d17a2407b9e58998",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.1.tar.gz",
+      "build_number": "251.23774.436",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "e8d5aa2a05d35e3cb3cd186d446242c191d03b3d0556b160b6875a830c91cc2b",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.5.tar.gz",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "b0dc6661f2b415677bd61c09fa9197483aa412701ecc527c9237a213e3876247",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.tar.gz",
+      "build_number": "251.23774.444"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "dbfbdbd2627bcf5de85673151f3d3b79b12fa373d8c0d7942f40bba3aa397ea3",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.5.tar.gz",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "1282907f134a726e17bb7fe8cb7088e406aa4fbf9d910def03633572f3a62f8c",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.tar.gz",
+      "build_number": "251.23774.444"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.3.6",
-      "sha256": "1f9db9f3f90c71fe476e3e17ac78be9fcc982e3f017c598f631b5cd600e6da43",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6.tar.gz",
-      "build_number": "243.25659.34"
+      "version": "2025.1",
+      "sha256": "bd00eb4d43db2386c6219415b098b0fad5abca5796b813d44beeb76c23408260",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.tar.gz",
+      "build_number": "251.23774.437"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "e5fb7daa24307927cfd329340956b4cae1e0f3bb011841834519c4342428d38b",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.5.tar.gz",
-      "build_number": "243.26053.19"
+      "version": "2025.1",
+      "sha256": "6ad3960cf6a0fa88f3cfb6c166c1080ad7c3fb0f72f50379f9cafbe523813437",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.tar.gz",
+      "build_number": "251.23774.429"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.3.7",
-      "sha256": "aec79e12c16082d364617dab83ec63980fddbd66c5734573499b000733c508ad",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7.tar.gz",
-      "build_number": "243.26053.17"
+      "version": "2025.1",
+      "sha256": "6c3e5c2cc45bfbfe631f6f34f87d45fbc3e3f97d12a8ca9e6de77beab230a210",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.1.tar.gz",
+      "build_number": "251.23774.445"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "da587d7ca3ebb08f067143e4a6b35f1aa133aa10af7fc365496838006fcd1aed",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5.tar.gz",
-      "build_number": "243.26053.12"
+      "version": "2025.1",
+      "sha256": "f181eb1348c04a60f860fd9ea9616261c6c012a7916e76380652d129e87503ea",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.tar.gz",
+      "build_number": "251.23774.424"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,123 +150,123 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "336d19b695392e9a7bf426ae2d93b864ade48216e8df8f96ecfc9b2e9b9afa4f",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4-aarch64.tar.gz",
-      "build_number": "243.25659.42"
+      "version": "2025.1",
+      "sha256": "f5bfa7dc9fdcc69558695d0b58fe39e86c75d1b72985845649429c98ba761ff9",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.442"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "20bae6b26f1aa6c88db1779103c8cceacb690caa776d10ef155ef1c17f25f37c",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.24978.79"
+      "version": "2025.1",
+      "sha256": "c8bdb2a1d79801889b50ce6de4e859c66a324fb8d3d9211130a7c7803b9f2696",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.426"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2024.3.2",
-      "sha256": "708e2037711b6bcb6e155ce24082d4347c07295250feabb9715366c7da4d45ba",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2-aarch64.tar.gz",
-      "build_number": "243.25659.44"
+      "version": "2025.1",
+      "sha256": "e55cfc4e3327aff6bd3447e2980cd1e5cbd9223c8e0330688d65031b1e95d0fd",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.439"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "e7050cfb1b603c6f0bd0dbb90f32a49b3fe9155fb696f12dd261afc000043b81",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.24978.56"
+      "version": "2025.1",
+      "sha256": "d2a6f62d639716fd718542e416e4129e03f44768d1495b6399731cbe44f037ea",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.441"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "12236e5b82e99ce27925567afe049e3ce298b083b764b75ffb67b5b7b8072e61",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.20"
+      "version": "2025.1",
+      "sha256": "f6b7f36efc9de54c83e49392882075868ba85b418a99cde47031795a79a30426",
+      "url": "https://download.jetbrains.com/go/goland-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.430"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "43b3ac68c07b611baa12bd70adc188b7be81d79b0b3a232aad582df2ffeb2598",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.27"
+      "version": "2025.1",
+      "sha256": "168e2cb680db2ad34633ccea3539151d6fb74989a4b585250814ba65e56dabaa",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.435"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "0f072350137540672fd4de19768175164a2497290098321dfefaaaff0097f524",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.27"
+      "version": "2025.1",
+      "sha256": "b269898937bb0c3309eeae34ca039cff9532867eb7ee787b577b11bb49c87bda",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.435"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2024.3.1",
-      "sha256": "b0e1f7bbc56ddf706510a420783418bc61e80bc4ea3c23ae60fb09cee846f01b",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1.tar.gz",
-      "build_number": "243.24978.546"
+      "version": "2024.3.2",
+      "sha256": "54896e4c0a22c2ca27815da40be80f70b40b0d45e86d9bce957e47316f2ad342",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.2.tar.gz",
+      "build_number": "243.24978.603"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "a55b112177db464081139f6b9aec2a7c22b0f069dd70fdb1bfe56fa1a7f33aa4",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.13",
+      "version": "2025.1",
+      "sha256": "a55cbef6886a645e5dfcbead427d1d2b6997eca6b86c9f4e2eed828980bd822b",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.436",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "08fbe137d0153b92a639351e866c2218744517b6cfcf412abedfe1d6c9ad1bc4",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "49a4738e18129af75f90cd47744f9a46922a74d905f8e4060a531753a0496d6b",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.444"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "53ce650a41fefb260a13cb96462857fc5abd98d7a02adf794cde7248e3cefbbb",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "4879e9b70aef547fe4a7c846345f496dd1aeaf93be9a62455529409efff97f68",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.444"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.3.6",
-      "sha256": "f8c459c77327e97812507ba4724e6e9911e918425f5a187707cb66efafa47c45",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6-aarch64.tar.gz",
-      "build_number": "243.25659.34"
+      "version": "2025.1",
+      "sha256": "9d44cdaf7c344be547908e0a5073b49db7bf66d743b5d19dd2ad01ef7f25a0ed",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.437"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "72a331a3c04a3d9f8bf30ad0b5009d4634f0fdcf5becd6a9a5cd00a5728cd9d1",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.19"
+      "version": "2025.1",
+      "sha256": "8cf468eae2788a2076be630b1bfc8ac92efc60701617702acbf765346d6ac293",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.429"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.3.7",
-      "sha256": "537cb7c23cf03a467d311ae00c07b9830f8a7e09807366488d75f84c573ac460",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7-aarch64.tar.gz",
-      "build_number": "243.26053.17"
+      "version": "2025.1",
+      "sha256": "e645f8929095be8ea83da911b55999ff3199daa6ba68ed32cabb1f3824ce301f",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.445"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3.5",
-      "sha256": "fce5d5c2b8c5aacfabac60ff93b93d7c9a3239adcf8347b3deabd472ac1c1288",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5-aarch64.tar.gz",
-      "build_number": "243.26053.12"
+      "version": "2025.1",
+      "sha256": "51fd7420fb49ff8851d3b4b1079f8d7afebe9631a76e7d1d4fd3e66d42332c6c",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1-aarch64.tar.gz",
+      "build_number": "251.23774.424"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,123 +289,123 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2024.3.4",
-      "sha256": "e92dc5ba5a2c59d09e3751de60ed31b0af012210f8381ffd1c5c3e254cc11718",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4.dmg",
-      "build_number": "243.25659.42"
+      "version": "2025.1",
+      "sha256": "856658b830523f451b511d1c9d098287522fe4d31096093742286340411157e4",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.dmg",
+      "build_number": "251.23774.442"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "224a58410ef3e067b0c848607d34f5ac180e76ef95ebd1a9f7a34202d36ea278",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5.dmg",
-      "build_number": "243.24978.79"
+      "version": "2025.1",
+      "sha256": "15d893fe7dfc8a14bc8ce250b9113fad5c1752cdcad9c4e22cb013fc03a28dda",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1.dmg",
+      "build_number": "251.23774.426"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2024.3.2",
-      "sha256": "474c8a04a699cd1538b9c1c882d0215a79932ed45baf8f0f3ec3be09e8ec9a1f",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2.dmg",
-      "build_number": "243.25659.44"
+      "version": "2025.1",
+      "sha256": "dd856c72855b0309ea98774a3b4c38cf899b6e307dbd3ced316cd8cc721faa38",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.1.dmg",
+      "build_number": "251.23774.439"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "75cc932a4d7bd2f28f641e21cfc0667ce645dd38109b37cbe3621321f1eb3a2d",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.3.dmg",
-      "build_number": "243.24978.56"
+      "version": "2025.1",
+      "sha256": "3201f442143a52f2ad10d6b4cdbd0bb9d67dd7270b3e396919d8c0140196494c",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1.dmg",
+      "build_number": "251.23774.441"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "08739696b428ee2964f314884edbabd6614e5b4ce1ec9021e9d336ee947bb944",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.5.dmg",
-      "build_number": "243.26053.20"
+      "version": "2025.1",
+      "sha256": "587e7a7e56672405b31252567d47eccbc39a5623ec2b8f4f8bf424b038396b86",
+      "url": "https://download.jetbrains.com/go/goland-2025.1.dmg",
+      "build_number": "251.23774.430"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "94640287fb84238d766a52681083807a087ef28b5c9b66d31f4a7ae06f2bcb8a",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.5.dmg",
-      "build_number": "243.26053.27"
+      "version": "2025.1",
+      "sha256": "9b1fecf56c9d2263f87bced7bb9164669c4e811e958c827480a7144b491e4a52",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.dmg",
+      "build_number": "251.23774.435"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "8b50dd9783c6f8dde229606a4e2d1d0e4ce95f0db33502053ed957fd532bcc35",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.5.dmg",
-      "build_number": "243.26053.27"
+      "version": "2025.1",
+      "sha256": "86c568d302a2a25185fd912d82c6e99e423767ea1442c716f0ee34292736c35d",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.dmg",
+      "build_number": "251.23774.435"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
-      "version": "2024.3.1",
-      "sha256": "a36d46d6a29f5f86991b1d1e8272bbc27bf00a2c5e562fe7fb3f95075badc85c",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1-macos.dmg",
-      "build_number": "243.24978.546"
+      "version": "2024.3.2",
+      "sha256": "09b69187d9feb5e17865fcdec88ce8a95c4933a8176e37a224c251b60d5aed01",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.2-macos.dmg",
+      "build_number": "243.24978.603"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "edb7d1ff3aa653f6f73ea2e6f907b026de8613cea3bdc2cb90c79257f387c2a6",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5.dmg",
-      "build_number": "243.26053.13",
+      "version": "2025.1",
+      "sha256": "9c3bcba68beb364f57fa674fc1c33c4ac7fc86d3835de7b33aed8cfd2dbbda33",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.1.dmg",
+      "build_number": "251.23774.436",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "25d01d39d7e5f1d658548dadee4cd4972f25d60a8c10da3cb482a99c8e3181d3",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.5.dmg",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "75e447b1a0e047fe1666bcd840b05ea7a03a0abcab0c1a7775c304d2cdb70c60",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.dmg",
+      "build_number": "251.23774.444"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "d98e90eccec085c467a547a7ee31ab6611479ea991fe7b99e41e81f491cfeeff",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.5.dmg",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "3ee1462eb7fa52593c67a50374a9af9d0ab4d081aa3c7ed72305bcbb1285a16e",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.dmg",
+      "build_number": "251.23774.444"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.3.6",
-      "sha256": "1677f8b1274149407799ba025f6a9316749a7b8d86ba142f77c807b52874f9fa",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6.dmg",
-      "build_number": "243.25659.34"
+      "version": "2025.1",
+      "sha256": "e7d2dab3620e597a5f8a96f0611e97a489d7edecc8475f1be3109d3f0ab11327",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.dmg",
+      "build_number": "251.23774.437"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "fb9f10ef6c0e5741bcd35abf148133002d92865899e4a98a276be64ff88b9688",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.5.dmg",
-      "build_number": "243.26053.19"
+      "version": "2025.1",
+      "sha256": "3908c735f5c8293afa9166e48b6d90d717d5e472a3810f5f721026df51e4b07b",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.dmg",
+      "build_number": "251.23774.429"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.3.7",
-      "sha256": "1326cfb150170e69c2fe62c4f7ff131d90117da3ee07b5e6134e46d44822fba0",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7.dmg",
-      "build_number": "243.26053.17"
+      "version": "2025.1",
+      "sha256": "b0b41fbcb264aec50022800fb2930e3686d2f9dad07acc49621c85dfc3d4a193",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.1.dmg",
+      "build_number": "251.23774.445"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.3.5",
-      "sha256": "6d7d3c7883f1344a08d39c4060dcd32c28039d7217549c88d703e65517be7898",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5.dmg",
-      "build_number": "243.26053.12"
+      "version": "2025.1",
+      "sha256": "6acb3058c55c400d7a8dffd56edfdedf85cd6cf68735728ff02f123eb6804ac5",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.dmg",
+      "build_number": "251.23774.424"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,123 +428,123 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2024.3.4",
-      "sha256": "e9d601aaed26d8efa82137649acb24c24fdc8d555c42afa9226ed08d3a19fe4d",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.4-aarch64.dmg",
-      "build_number": "243.25659.42"
+      "version": "2025.1",
+      "sha256": "fdc89423f33affb7740ea6785977912e6030e9bccd06361e7b1a00b598e84f7e",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1-aarch64.dmg",
+      "build_number": "251.23774.442"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "1ba33de8b5595a7ab3ab683ed21200c6c884c7c9299a9dfe4414ae29b219dc09",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.5-aarch64.dmg",
-      "build_number": "243.24978.79"
+      "version": "2025.1",
+      "sha256": "ae95080c1a8696bb4811dc4e18f195aa8f0c49d546ee7e4dbeaed1fe56d4d2ef",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1-aarch64.dmg",
+      "build_number": "251.23774.426"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2024.3.2",
-      "sha256": "172a8641249784afe4f73359adb1419c2eb8b00bddfa4182bf691e44b3c4baa4",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.2-aarch64.dmg",
-      "build_number": "243.25659.44"
+      "version": "2025.1",
+      "sha256": "f6dd63c5458ea2adeb76a9042ab3316b124fd9cbdcccd4d4b08c2d90e17b49b8",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.1-aarch64.dmg",
+      "build_number": "251.23774.439"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "846eb50e707231e34bc9ad467a5237a43a865061b10a1be6b4abe4a0cc08161b",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.3-aarch64.dmg",
-      "build_number": "243.24978.56"
+      "version": "2025.1",
+      "sha256": "51b25a295182bd916d0b3b2881cf3ebd1ed30577dd7c63253231c80a080df947",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1-aarch64.dmg",
+      "build_number": "251.23774.441"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "7f3503352d47551c68818b288938fdb01ebd35d56153f6ed560058b19397796c",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.20"
+      "version": "2025.1",
+      "sha256": "6c478fc82467dc3f9970bc03b8c035210a0eb73cef9e32b27d6cd0dac9e166b6",
+      "url": "https://download.jetbrains.com/go/goland-2025.1-aarch64.dmg",
+      "build_number": "251.23774.430"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "b96b9fa3de829f0d5e98aa73766b3da4909186a464e3f8e7b8b3c975f1b0978b",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.27"
+      "version": "2025.1",
+      "sha256": "051f322384f41dae627f0a2487f47a72e2c696ef38b5c256f4348aad0d47dffb",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1-aarch64.dmg",
+      "build_number": "251.23774.435"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "8cf632fbb89e6dfbd2a536643450e6ae6671001348461260fe0132ed14ef3d0c",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.27"
+      "version": "2025.1",
+      "sha256": "2877c9ec5cfef9afa09c489083aa4c93f400d35556953ee757a4ee599432c601",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1-aarch64.dmg",
+      "build_number": "251.23774.435"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg",
-      "version": "2024.3.1",
-      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.1-macos-aarch64.dmg",
-      "sha256": "d5000f7309d36ce65929bcdc85b36f543cadb2a5cc2f0675b35edb69489bde8e",
-      "build_number": "243.24978.546"
+      "version": "2024.3.2",
+      "url": "https://download.jetbrains.com/mps/2024.3/MPS-2024.3.2-macos-aarch64.dmg",
+      "sha256": "9e6b8fb53418cef55bdbc690cc1c817f39b12b81cc3985522c24ee7f6fa5c364",
+      "build_number": "243.24978.603"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "439aea4e8f919701b058f619dc545ac5207bd2b340b9f1925281a7fe0747fbd6",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.13",
+      "version": "2025.1",
+      "sha256": "f963bacc18282e83da5adb85d55d8a6db74b8636c5c88777031fe1f222cb6a07",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.1-aarch64.dmg",
+      "build_number": "251.23774.436",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "444edd06334a6b35964995b9af8ba998514eb1355f6035b905ec57e1a0ff7320",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "16f53e8200e3c17f1ea99cae469b94110cbc159e2063be0c0ce5e8b2f0214190",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1-aarch64.dmg",
+      "build_number": "251.23774.444"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "d92332e6b120669f7f9aded84b82b6c7a64c2512537faf623122e7f2505bbab1",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.29"
+      "version": "2025.1",
+      "sha256": "8a0f796981c3df2cf19cdaa5aa75b2c3f45adf2e7b779c40d7043d6d8dbcebe3",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1-aarch64.dmg",
+      "build_number": "251.23774.444"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.3.6",
-      "sha256": "bf3f08040194b1280a857886ac40c6518f83b40f60a6ee990d348a7e14b2c023",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.6-aarch64.dmg",
-      "build_number": "243.25659.34"
+      "version": "2025.1",
+      "sha256": "8a3b452dd35ed1be8eca579de47f27febdc68271123a0557354ded179f53bce2",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1-aarch64.dmg",
+      "build_number": "251.23774.437"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "e7f12eeb72b3421108b8aafb03c4603b74e6ac8922dc192f2a2d5bb5811d4d48",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.19"
+      "version": "2025.1",
+      "sha256": "fe19db995e43fbd2b76a90ef31ef61ae15c2ba5a479d40a539d1f768245683f3",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1-aarch64.dmg",
+      "build_number": "251.23774.429"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.3.7",
-      "sha256": "e7d1f13d54637202dcf7a54a2f273b7d9fdc251ae6573df6316fc23dcc8611f2",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.7-aarch64.dmg",
-      "build_number": "243.26053.17"
+      "version": "2025.1",
+      "sha256": "4ee23c7ec5a85e8e42d9d74fb86e03ce9cac8e1d0c827df42360375fd912e81b",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.1-aarch64.dmg",
+      "build_number": "251.23774.445"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.3.5",
-      "sha256": "67f1898fcf936f22842a669ebe1cc746d8ae9069086dcf66efa2d86d73e78d5c",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.5-aarch64.dmg",
-      "build_number": "243.26053.12"
+      "version": "2025.1",
+      "sha256": "a2de4c845644d51501d7045b33ecb4f88c045cf6aeceb316d95ed115d4945cb6",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1-aarch64.dmg",
+      "build_number": "251.23774.424"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
