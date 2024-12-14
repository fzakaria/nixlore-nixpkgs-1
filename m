From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jetbrains: 2024.2.1 -> 2024.3.2
Date: Sat, 14 Dec 2024 11:14:02 +0000
Message-ID: <365162.patch.7185da613699@nixpkgs.nixlore.dev>
In-Reply-To: <365162@nixpkgs.nixlore.dev>
References: <365162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365162/commits/7185da613699de1cba8b13631819b17323ed1d69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.aqua: 2024.2.1 -> 2024.3
jetbrains.clion: 2024.3 -> 2024.3.1
jetbrains.dataspell: 2024.3 -> 2024.3.1
jetbrains.gateway: 2024.3 -> 2024.3.1
jetbrains.goland: 2024.3 -> 2024.3.1
jetbrains.phpstorm: 2024.3 -> 2024.3.1
jetbrains.pycharm-community: 2024.3 -> 2024.3.1
jetbrains.pycharm-professional: 2024.3 -> 2024.3.1
jetbrains.rider: 2024.3 -> 2024.3.2
jetbrains.ruby-mine: 2024.3 -> 2024.3.1
jetbrains.rust-rover: 2024.3 -> 2024.3.1
jetbrains.writerside: 2024.3 EAP -> 2024.3 EAP

(cherry picked from commit 1ff1c20352cea55ddf1919ec98b6d427cfec3ae3)
---
 .../editors/jetbrains/bin/versions.json       | 376 +++++++++---------
 1 file changed, 188 insertions(+), 188 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 64987f61e329..3c761bd94aba 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -3,18 +3,18 @@
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "847b7658843dd06b9d6f2689fa4030e54473b6e5e234f23b6e17a6c646fad07c",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1.tar.gz",
-      "build_number": "242.22855.128"
+      "version": "2024.3",
+      "sha256": "b408823bd819077961064f2a82b1556f112171da5eccb11748fab79fc0c33840",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.3.tar.gz",
+      "build_number": "243.22562.117"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "e66ee52c365552fe40d035f5b205ab8c28a9a02ed4af5f787b78a0048bcf7f81",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.tar.gz",
-      "build_number": "243.21565.238"
+      "version": "2024.3.1",
+      "sha256": "5320b7a6b3bc49b8c798c6f06f1b108a8b1b3c37ab12763efc23907b2639be65",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1.tar.gz",
+      "build_number": "243.22562.155"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -27,26 +27,26 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "d3487f1f62076860ebc5df42efcf7ae928d6e6865ea3c6f1c312a2787ef33ed0",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.tar.gz",
-      "build_number": "243.21565.247"
+      "version": "2024.3.1",
+      "sha256": "3407a15cf9a90f45567c5994eea4755d5462fa3dc59c41ce98ed4b00aa1ff4cf",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1.tar.gz",
+      "build_number": "243.22562.185"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "accb6a69d188ec4e9f9a0e850d2e7751cd8aa2cbd4b91d544e5bd2b8342e8b43",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.tar.gz",
-      "build_number": "243.21565.196"
+      "version": "2024.3.1",
+      "sha256": "d672a5552e7cf0387e1fb93a6cadf3a4ca1d5d942de1c3d1adc0af3f092d1780",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.1.tar.gz",
+      "build_number": "243.22562.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "6d52c50fb665f1d42f1eba8fcfafca0ac4ce101a235ea435558a542ae290a6af",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.tar.gz",
-      "build_number": "243.21565.208"
+      "version": "2024.3.1",
+      "sha256": "028cb0c004c1f0d6e46ce897784ea37291900a85ea49df47678c86aaea1ea681",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.1.tar.gz",
+      "build_number": "243.22562.186"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -75,51 +75,51 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "60e39a14dad77ffa7b2e36f701dc4d5c5bb281231d06d7c292807483a6879071",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.tar.gz",
-      "build_number": "243.21565.202",
+      "version": "2024.3.1",
+      "sha256": "acbd2adda79817cbe508e89b8a431bd0ec390c4ab19a78e04e1ef101843dddf1",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1.tar.gz",
+      "build_number": "243.22562.164",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "266975b832a4b2ec6cf23adc2c244650c1fb546f1ffa36dc2405866f1c32cb3e",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.tar.gz",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "b262750532c2655482bee77dbb2dea7e4d0604ab7413cc622f32fdc24458a58c",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.1.tar.gz",
+      "build_number": "243.22562.180"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "142d7033f0548fd4f3e26bb2f8507f5d16048d9dfbe2f3a3de5246042e269ff7",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.tar.gz",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "7bd9ea5c4eae1d1fc71cd538b1443c809c77c05fb8c793f3ebb5b1abd898a70f",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.1.tar.gz",
+      "build_number": "243.22562.180"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "ef9b61c18851b6f3ef2bfa3fe147b34ac191622f65a41f2b53b3a609f9bff360",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.tar.gz",
-      "build_number": "243.21565.191"
+      "version": "2024.3.2",
+      "sha256": "7c716bad550067960222bf1d97c5ac7c40d0ceba6cafd754065038f4d23b2a9e",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.2.tar.gz",
+      "build_number": "243.22562.171"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "391ed7fa3f46d672f9d2a9706f21c33f974472cb81ebb172931c6b16c8aa9836",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.tar.gz",
-      "build_number": "243.21565.197"
+      "version": "2024.3.1",
+      "sha256": "d288557a95b8f28b2bec32a749bf104ae33d2b0e899c164772856b82c1a51380",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1.tar.gz",
+      "build_number": "243.22562.151"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "4c20e06fd22559f25d43df9bdb91bb904bd6c09486c605496ff710f26228d96a",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.tar.gz",
-      "build_number": "243.21565.245"
+      "version": "2024.3.1",
+      "sha256": "0d20cffc2ab1e698c515e5a1f9753245db373ed721fa3d4f9dab715fc28e910b",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.1.tar.gz",
+      "build_number": "243.22562.187"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -133,27 +133,27 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.tar.gz",
       "version": "2024.3 EAP",
-      "sha256": "651491afd8a42431045b8d6af13954c001aa45f59f905481b1b3b821f140b60b",
-      "url": "https://download.jetbrains.com/writerside/writerside-243.21565.432.tar.gz",
-      "build_number": "243.21565.432"
+      "sha256": "90cf02ed5803040a0aefaa3c8e8a938e6e462c1bcc7ce48902b2933f79ca92bb",
+      "url": "https://download.jetbrains.com/writerside/writerside-243.22562.163.tar.gz",
+      "build_number": "243.22562.163"
     }
   },
   "aarch64-linux": {
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "8136b8a13edc9d7cf35eb0bbac685e74a76b52b0f15541f0289ed0968b316c2c",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.22855.128"
+      "version": "2024.3",
+      "sha256": "81227e4863b8d00fa368db052d5b4ddb9c3fc817e19965f81493495aedfc59e3",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.3-aarch64.tar.gz",
+      "build_number": "243.22562.117"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "526147203ce3f9ec25e264f33fca042fda59a728237a165983c47c0c06356f6e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.238"
+      "version": "2024.3.1",
+      "sha256": "da6e06b379f823a744e368935d84848c69b54cd8936153bba3cc8b51a4473920",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.155"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -166,26 +166,26 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "b35c33e82aac239532d4b50fbff0848d72abd16597b36b211103509049319323",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.247"
+      "version": "2024.3.1",
+      "sha256": "61c830a307fe5e4191da88596c63483d64fd12a5ea248128921ca99c5d7c39b5",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.185"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "deeba887b6f51c57daef97c7db25578b94bccf5ed777c3867d484d034f60bc12",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.196"
+      "version": "2024.3.1",
+      "sha256": "75b49b6f95e7c136ec6a27dc6c3b84f41e8d5149a6776c1a7e35c21e8363027d",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "1aeccc1f371bfd07c9b3f09b676af5b63c3032f803aa1aee9b304f6ae07280b3",
-      "url": "https://download.jetbrains.com/go/goland-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.208"
+      "version": "2024.3.1",
+      "sha256": "9292d1502e3fada094469c590a59465d105fb6c81988f5414dac792ef3ae9dc5",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.186"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -214,51 +214,51 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "693742e6109a2cbe034ff99a5ebc3932c8a3e9d03aab84df1ea76b74fe29991e",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.202",
+      "version": "2024.3.1",
+      "sha256": "c9def2cfb2193bbe9f70d1831af1f2d69bd886b68f3094edbceda73afe49027b",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.164",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "1198417e8fc7a7bc789a78939ebcab238c93121e64f706b3f2e6ab31c69fd633",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "fe90ad8fa15e4a5ce3ed1d7d6e95c3578bdb10e5f0cd94b2fa9c8d51cc13e9db",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.180"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "7394972b57d04d3e1f147a9802661ee6600d6b0213576a551eac9b88939ebd6e",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "2483768c690f6caa9c1c3e3ef948fbd88e2b1ebb6f77ebd3f6c80e12e406e6c9",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.180"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "d1b9b3925ad79f50239f11c72f9d4f3ed52716251d54a3340e3aaf63f813d79e",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.191"
+      "version": "2024.3.2",
+      "sha256": "f1eff56a298f58bd25fcce7f7d572b2ba9e3bd1b51ff6457ab5f6dfe7f789b4a",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.22562.171"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "22daedfbc53cb07dd70c504d7e44366c902a17e39cc56bc8121e50db6da28238",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.197"
+      "version": "2024.3.1",
+      "sha256": "6c714429a73afce55ec1dff15ac78c31b0e3f719496dfa33d966f53f47076992",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.151"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "46af654c72421f2f4231b8751d2932a9f2df82a639c41f6b73dabcdca5c38b02",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.245"
+      "version": "2024.3.1",
+      "sha256": "53f1ba0ccb661e1405878587f81a869675e7e3196719e590ccf8f7d35a514305",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.187"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -272,27 +272,27 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.tar.gz",
       "version": "2024.3 EAP",
-      "sha256": "c745b284f057bd150b19f773fdfbb4f54922040faaa01293538f51ede9802e35",
-      "url": "https://download.jetbrains.com/writerside/writerside-243.21565.432-aarch64.tar.gz",
-      "build_number": "243.21565.432"
+      "sha256": "b6e04707d2774e064d8fa793b78da0bd64245d9c468095d07d0eb23ea54ae9d8",
+      "url": "https://download.jetbrains.com/writerside/writerside-243.22562.163-aarch64.tar.gz",
+      "build_number": "243.22562.163"
     }
   },
   "x86_64-darwin": {
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "e65135897e988eb01e2f78e18a92953f592ac0de07c6626780fab544affcd64e",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1.dmg",
-      "build_number": "242.22855.128"
+      "version": "2024.3",
+      "sha256": "65c4c3b38443a3b7b9e2d44619be090d0a594d7d63331044cec998860278cfea",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.3.dmg",
+      "build_number": "243.22562.117"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "e3d82ad3303cb4f373efce378f7f289afd3b35d3315d03ac53dc27302c87aa6f",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.dmg",
-      "build_number": "243.21565.238"
+      "version": "2024.3.1",
+      "sha256": "dedf67707acb6183aadf9607d16f926f3233616ca610f85a294405536c2f2eee",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1.dmg",
+      "build_number": "243.22562.155"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -305,26 +305,26 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "ca55c7f57cfb907c44e67ebb7e7be304910e202ff57eb5d494a7b69d194e0bb1",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3.dmg",
-      "build_number": "243.21565.247"
+      "version": "2024.3.1",
+      "sha256": "a64eabb192181f81700f0c46c65ba7e6951f249f2f2055986c9e39b3dda911c0",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1.dmg",
+      "build_number": "243.22562.185"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "ea9c1e37afc2a67357755df9c4c12bfaca0106e1d4a6630a5abab9a40a7e8bab",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.dmg",
-      "build_number": "243.21565.196"
+      "version": "2024.3.1",
+      "sha256": "709bd2cc759eb29d88726a0c24db2f11eb2fc87ee1975d8e101a03226b919ebf",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.1.dmg",
+      "build_number": "243.22562.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "610faf6b940c0271f1c57cac1fb4e52b96aa059b20f7c8439caab380fda0e8b0",
-      "url": "https://download.jetbrains.com/go/goland-2024.3.dmg",
-      "build_number": "243.21565.208"
+      "version": "2024.3.1",
+      "sha256": "ec442f7a42cd95a7956d0ff4eb039f856e99451685a537dda9d67fbcd5b729e6",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.1.dmg",
+      "build_number": "243.22562.186"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -353,51 +353,51 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "1383a1fecafa9b84338fef846f434b6deac2849afb4876de544550b86c0c3c01",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.dmg",
-      "build_number": "243.21565.202",
+      "version": "2024.3.1",
+      "sha256": "18d45cdde46fdd3fd55685ad9c76d5ad8117d7bb335ee24ed70d881e68fa85db",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1.dmg",
+      "build_number": "243.22562.164",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "25273a4b91cd04ef317988c56a4bd8af8f1c57d184b987571e82621a1e2c7535",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.dmg",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "2b00641155946efe3b8b32e6eb08664ad316d90aa2d7cf9c0360b3c9d7849cc4",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.1.dmg",
+      "build_number": "243.22562.180"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "1678b71fcbdcd3a3125eb008cdf21281168744599de3093b29f8de3fb0bc6e49",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.dmg",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "3edc97c7137fe744715a9073388334b3a8eef84ae9af756a11ebf1a2906a3751",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.1.dmg",
+      "build_number": "243.22562.180"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "b8552f7e124b3d7678d6b7dfe3b54b13a70f70c4523f19d36f52172dc276ad3c",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.dmg",
-      "build_number": "243.21565.191"
+      "version": "2024.3.2",
+      "sha256": "8ad665e16509e7e3ed32265a2b6c8843bcbd2588f7768eb102c735f2b28b1584",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.2.dmg",
+      "build_number": "243.22562.171"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "bb6a97f54a1a108f92a88152c1c4af9e6d6b85e66cff4e55038c275b3a061971",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.dmg",
-      "build_number": "243.21565.197"
+      "version": "2024.3.1",
+      "sha256": "13d48b50c8f614496045a93ef168f4b2895447b328095934e7a2a32af0510364",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1.dmg",
+      "build_number": "243.22562.151"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "5862e6de705450c8cd7984799b3353eafc69d0c7b1fd1b4440df6c676f85b6ea",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.dmg",
-      "build_number": "243.21565.245"
+      "version": "2024.3.1",
+      "sha256": "9ef8ae40734c7d817154a0bb8f418027bdca23c3e9db05d54f698d6027bc4589",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.1.dmg",
+      "build_number": "243.22562.187"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -411,27 +411,27 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.dmg",
       "version": "2024.3 EAP",
-      "sha256": "5a44fc83964514916c52b9cd49fa13e3f16757474a84dca85af7c6d97c2ede4b",
-      "url": "https://download.jetbrains.com/writerside/writerside-243.21565.432.dmg",
-      "build_number": "243.21565.432"
+      "sha256": "5ab49b342f940f931cbd55feeafaf7b0d3cae64e2ca66f0906c00a57089e5083",
+      "url": "https://download.jetbrains.com/writerside/writerside-243.22562.163.dmg",
+      "build_number": "243.22562.163"
     }
   },
   "aarch64-darwin": {
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "f91c189a05b98e0e0ad0ddc9d08345e80b5cd6b784689b8e75bcbc74cc61d1ff",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1-aarch64.dmg",
-      "build_number": "242.22855.128"
+      "version": "2024.3",
+      "sha256": "67c96db5b29bc355d7d695a78d4bf29d83191aa08008d155050f8d0949a28ef8",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.3-aarch64.dmg",
+      "build_number": "243.22562.117"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "2f4ad6ea4ffb0862f85780cd960b46925ea6c9e5f97e9fa290f3007652103825",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.3-aarch64.dmg",
-      "build_number": "243.21565.238"
+      "version": "2024.3.1",
+      "sha256": "a10b9ab9bcffb691d0a3f91c4ffd008ccbda7b628abbdff50f43136cb0689fd5",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.155"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -444,26 +444,26 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "2f680c2294959c3d477bc8b34e2e2ecd3e6ead395b74527c5b465b920e5488e4",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.3-aarch64.dmg",
-      "build_number": "243.21565.247"
+      "version": "2024.3.1",
+      "sha256": "2c98c572e2eea113448758e70df5ceaba99291af66f28e10e8bf84d08a2526e2",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.185"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "e2ad82e41258e108fd6844a182148db036f8211dc5f69e13de899f529c0345df",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3-aarch64.dmg",
-      "build_number": "243.21565.196"
+      "version": "2024.3.1",
+      "sha256": "0463fe8a955c61df0120c4b2b78f82c092f4b8da011d7d439b3862ee53441c91",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "052f0c50c100b751ece65276ae284952a2470b2769c05b578b99d0dce1dae542",
-      "url": "https://download.jetbrains.com/go/goland-2024.3-aarch64.dmg",
-      "build_number": "243.21565.208"
+      "version": "2024.3.1",
+      "sha256": "4805e527a7d0cb66c278fcdba70468e14854defc3619edad439763d355303eba",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.186"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -492,51 +492,51 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "95ed8e4ad4f94a159beec0306135b6bb85e0045d6afe3e4c2364d90901ae39b5",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3-aarch64.dmg",
-      "build_number": "243.21565.202",
+      "version": "2024.3.1",
+      "sha256": "424b8a2efa1ca76ba0608c00bc1b1e4cfbaab1ef94073a6e3248259cbcdaa46c",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.164",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "eb393d0ad5414a01ab8d2b00538a57f1170e662685d7e3c1e7d25b4ac4de04bd",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3-aarch64.dmg",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "16376ceb0f6cc0be1bbb2705513d9cd1449d150f97b2926e9fb34d51616d0a6e",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.180"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "254243b532bcbe60b36fba2900048ab5eb6e5edb0aeb45945a63fade3929ebc8",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3-aarch64.dmg",
-      "build_number": "243.21565.199"
+      "version": "2024.3.1",
+      "sha256": "43cb744fa5308715f31c83add100fbc4a32b8d5c6fa54992f7984e775e13931b",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.180"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "2ca76a1d37bd429c8cfd8792512ecd6a9ff385c152e65c68a4620c8a67441e44",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3-aarch64.dmg",
-      "build_number": "243.21565.191"
+      "version": "2024.3.2",
+      "sha256": "8134c06510bdee910620bbf013d3a5bb3f230ddddf4b7340a1a2920c70b346e4",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.2-aarch64.dmg",
+      "build_number": "243.22562.171"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "410f621c351b57b6fdc15391f836f45a454f2accee8d49fd60848ced3ddd4c25",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3-aarch64.dmg",
-      "build_number": "243.21565.197"
+      "version": "2024.3.1",
+      "sha256": "e9642a76c2c174833442de0a8f4249e15045ee9a4d4153aa291bfc262539918e",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.151"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "7d6fc36fbd5ebd36de02d48bbf45a85e8bc57e3976a42ba28f7884c0657730fd",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3-aarch64.dmg",
-      "build_number": "243.21565.245"
+      "version": "2024.3.1",
+      "sha256": "3e45cbfe48f42aac6be5808c42160dc5d711e258e020824259961cf08db92fb4",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.187"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
@@ -550,9 +550,9 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.dmg",
       "version": "2024.3 EAP",
-      "sha256": "04996f17dfb4a840c74270266efc4dad9b78fa498fb9016109d1b58b498791b5",
-      "url": "https://download.jetbrains.com/writerside/writerside-243.21565.432-aarch64.dmg",
-      "build_number": "243.21565.432"
+      "sha256": "29f78599e6896080ca714ad65fd3713afd69a90ecd8d848ddad1c0b42a32aed9",
+      "url": "https://download.jetbrains.com/writerside/writerside-243.22562.163-aarch64.dmg",
+      "build_number": "243.22562.163"
     }
   }
 }
