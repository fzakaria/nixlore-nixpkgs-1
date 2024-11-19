From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.2.2 -> 2024.3
Date: Tue, 19 Nov 2024 02:33:04 +0000
Message-ID: <357137.patch.d958d4891552@nixpkgs.nixlore.dev>
In-Reply-To: <357137@nixpkgs.nixlore.dev>
References: <357137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357137/commits/d958d4891552378c91d37ead9be9bc9704796032
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.datagrip: 2024.2.2 -> 2024.3
jetbrains.gateway: 2024.2.3 -> 2024.3
jetbrains.goland: 2024.2.3 -> 2024.3
jetbrains.idea-community: 2024.2.4 -> 2024.3
jetbrains.idea-ultimate: 2024.2.4 -> 2024.3
jetbrains.phpstorm: 2024.2.4 -> 2024.3
jetbrains.pycharm-community: 2024.2.4 -> 2024.3
jetbrains.pycharm-professional: 2024.2.4 -> 2024.3
jetbrains.rider: 2024.2.7 -> 2024.3
jetbrains.ruby-mine: 2024.2.4 -> 2024.3

(cherry picked from commit a6e2c9593113e45fab9e348f8987e3685270b503)
---
 .../editors/jetbrains/bin/versions.json       | 320 +++++++++---------
 1 file changed, 160 insertions(+), 160 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 93f89291f61f..475e78de4b2d 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -19,10 +19,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "989599d5f2c900219d3cac75557655927f0b2f95224c9cf3b1ec9ba3167bfc07",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2.tar.gz",
-      "build_number": "242.21829.162"
+      "version": "2024.3",
+      "sha256": "22bce5430534136dc5e63f9e38007f85d2e06b8e96ca42f2403d205dcc171caf",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.tar.gz",
+      "build_number": "243.21565.204"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -35,34 +35,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2024.2.3",
-      "sha256": "bb39d4b4d866600542502e60c722431dbbcc0b295ff2f30ef4a98cd57e1cde92",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.3.tar.gz",
-      "build_number": "242.23339.42"
+      "version": "2024.3",
+      "sha256": "accb6a69d188ec4e9f9a0e850d2e7751cd8aa2cbd4b91d544e5bd2b8342e8b43",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.tar.gz",
+      "build_number": "243.21565.196"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.2.3",
-      "sha256": "e42565be2df79b8765b1c4ec5db737a4ab36bdaed418cd3a9e340e2c2d92a561",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.3.tar.gz",
-      "build_number": "242.23339.24"
+      "version": "2024.3",
+      "sha256": "6d52c50fb665f1d42f1eba8fcfafca0ac4ce101a235ea435558a542ae290a6af",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.tar.gz",
+      "build_number": "243.21565.208"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "0142d03ecd3b65bfa6c0d9944e3ac52438046d51277878362279e6358b1aebfa",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.4.tar.gz",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "16d4f411b62ddc7747fe11e8fff004bf8d144df4052b8111306fd4cbba8f748c",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.tar.gz",
+      "build_number": "243.21565.193"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "8411fda793a20356a4982e4f18f6691839d8a471e2081ab6d8cc78b3f8b02532",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.4.tar.gz",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "c0627c42510bdd25b82127db62997fe6b7b98cc7e30987a83fa0b419692a15c1",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.tar.gz",
+      "build_number": "243.21565.193"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,43 +75,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "1a1809500d05d5e947f148d34b23394fcdd023be26d2b15f7f43a87cf564f8bc",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.4.tar.gz",
-      "build_number": "242.23726.107",
+      "version": "2024.3",
+      "sha256": "60e39a14dad77ffa7b2e36f701dc4d5c5bb281231d06d7c292807483a6879071",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.tar.gz",
+      "build_number": "243.21565.202",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "08fc092c4c7919a43caa64ec04684060ca9f6f0df27a1be68fe088020b705b28",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.4.tar.gz",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "266975b832a4b2ec6cf23adc2c244650c1fb546f1ffa36dc2405866f1c32cb3e",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.tar.gz",
+      "build_number": "243.21565.199"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "18670fd35742aa6a1fef8a2d10248f2a33cb1349e4f4d4603918b212544c86cf",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.4.tar.gz",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "142d7033f0548fd4f3e26bb2f8507f5d16048d9dfbe2f3a3de5246042e269ff7",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.tar.gz",
+      "build_number": "243.21565.199"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.2.7",
-      "sha256": "71dda49ff9b2eeb982c0d9ea8ff70fde3f45ddc98e2be95c260bdc9cfbba7e42",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.7.tar.gz",
-      "build_number": "242.23726.100"
+      "version": "2024.3",
+      "sha256": "ef9b61c18851b6f3ef2bfa3fe147b34ac191622f65a41f2b53b3a609f9bff360",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.tar.gz",
+      "build_number": "243.21565.191"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "20638d9ac06d840b3bbd5782de4230735380a3b42844ca8fc22af6b2f33f3c58",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.4.tar.gz",
-      "build_number": "242.23726.97"
+      "version": "2024.3",
+      "sha256": "391ed7fa3f46d672f9d2a9706f21c33f974472cb81ebb172931c6b16c8aa9836",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.tar.gz",
+      "build_number": "243.21565.197"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -158,10 +158,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "1d915eb7426693fe490cfcd5b484f0e1c9d45c21a4050242101dbe33905a42ee",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.21829.162"
+      "version": "2024.3",
+      "sha256": "0f923e16f78dda2f86a72921ae9c2ae361950208e32b882a76b7aa3cf560ed6e",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.204"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -174,34 +174,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2024.2.3",
-      "sha256": "5baa78931df47548bbcae35f5a55f2fb3882f57e4b662418606eba4082d8e2b0",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.3-aarch64.tar.gz",
-      "build_number": "242.23339.42"
+      "version": "2024.3",
+      "sha256": "deeba887b6f51c57daef97c7db25578b94bccf5ed777c3867d484d034f60bc12",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.196"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.2.3",
-      "sha256": "f2d858aa433b452d2158eb4f2a0f7946b0be2568500f241e7a6b2575c22ba204",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.3-aarch64.tar.gz",
-      "build_number": "242.23339.24"
+      "version": "2024.3",
+      "sha256": "1aeccc1f371bfd07c9b3f09b676af5b63c3032f803aa1aee9b304f6ae07280b3",
+      "url": "https://download.jetbrains.com/go/goland-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.208"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "94e2c0f9c3665c43f93d8853ce8fc6072a2dc098d42e9f840d6523d3d39f4101",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.4-aarch64.tar.gz",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "7f21a648346c38b9e4c8c0d693b62d2383fc59a5d5228bb12f32549f3b80080a",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.193"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "902494f3f7857c92019feff6a97d3001f5615d0c6844920218f5bf2625397a92",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.4-aarch64.tar.gz",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "8b262ad7dc6efd2ef4b953701771ec6cf526b5e628a1b07afb6092d6e70a55a2",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.193"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,43 +214,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "9a01b9f291ab758adb05977dd5a810108a9a9c9e5556be996b95e111d741884b",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.4-aarch64.tar.gz",
-      "build_number": "242.23726.107",
+      "version": "2024.3",
+      "sha256": "693742e6109a2cbe034ff99a5ebc3932c8a3e9d03aab84df1ea76b74fe29991e",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.202",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "ed6a7ccdde45c3d79c6c7ada5f97bdf39bbf9303c318acd86a8ded3d11444d70",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.4-aarch64.tar.gz",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "1198417e8fc7a7bc789a78939ebcab238c93121e64f706b3f2e6ab31c69fd633",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.199"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "72d8a8c6d90f29bc76b57ba4c4bfafb9b6faf6a907a318157e6cfd937c4ee4b2",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.4-aarch64.tar.gz",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "7394972b57d04d3e1f147a9802661ee6600d6b0213576a551eac9b88939ebd6e",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.199"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.2.7",
-      "sha256": "5848b1949a01c11bbd48a0b048470d160dad808dc0cfa14872a3448c8f9fbffa",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.7-aarch64.tar.gz",
-      "build_number": "242.23726.100"
+      "version": "2024.3",
+      "sha256": "d1b9b3925ad79f50239f11c72f9d4f3ed52716251d54a3340e3aaf63f813d79e",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.191"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "2d08c9b203db20f4d0f78ddd2a1c6a861a78659045a38e9868d060588f3c3cd3",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.4-aarch64.tar.gz",
-      "build_number": "242.23726.97"
+      "version": "2024.3",
+      "sha256": "22daedfbc53cb07dd70c504d7e44366c902a17e39cc56bc8121e50db6da28238",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.197"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -297,10 +297,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "bc6247f976dfc216c86f9ff05a8401172af213230464bcff247ee432ce3140f4",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2.dmg",
-      "build_number": "242.21829.162"
+      "version": "2024.3",
+      "sha256": "a0badb24a8cf0d04d7933d3695d5daeaeb296574f1cacaa8fe5ca14329df863f",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.dmg",
+      "build_number": "243.21565.204"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -313,34 +313,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2024.2.3",
-      "sha256": "b3b4439a5ac6ef464fb7c765a0438f09ff578a8922493969793c69d86b1d2de9",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.3.dmg",
-      "build_number": "242.23339.42"
+      "version": "2024.3",
+      "sha256": "ea9c1e37afc2a67357755df9c4c12bfaca0106e1d4a6630a5abab9a40a7e8bab",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3.dmg",
+      "build_number": "243.21565.196"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.2.3",
-      "sha256": "e9cedcee2365db7eeeded75fafab8f25931819dc5ae111195e040354b3cc07f9",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.3.dmg",
-      "build_number": "242.23339.24"
+      "version": "2024.3",
+      "sha256": "610faf6b940c0271f1c57cac1fb4e52b96aa059b20f7c8439caab380fda0e8b0",
+      "url": "https://download.jetbrains.com/go/goland-2024.3.dmg",
+      "build_number": "243.21565.208"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.2.4",
-      "sha256": "8869d81179215f03ae7caa8b9d3510e0b6d2b809bc1efa9487fe758fde1ab09f",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.4.dmg",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "9162a57c3f39c2f54b9ab86f41ae25de839e749c1708e674deef59c40c4f577f",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.dmg",
+      "build_number": "243.21565.193"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.2.4",
-      "sha256": "1f5fe7dabe96fd5bff856f07e3ddae1178fff15761ea16fa59157db997031891",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.4.dmg",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "73df7fca9085afd81a4564acad598e4196ed003988269205edcf222ef954a0b8",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.dmg",
+      "build_number": "243.21565.193"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,43 +353,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.2.4",
-      "sha256": "7cd32005901e31deff4a754108d4282cfa24d43738767c926eb3b837d4915371",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.4.dmg",
-      "build_number": "242.23726.107",
+      "version": "2024.3",
+      "sha256": "1383a1fecafa9b84338fef846f434b6deac2849afb4876de544550b86c0c3c01",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3.dmg",
+      "build_number": "243.21565.202",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.2.4",
-      "sha256": "ec6320f21c96b8816f18d3713b2ff3fa037eb80ea3528ed79fb85cb379233514",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.4.dmg",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "25273a4b91cd04ef317988c56a4bd8af8f1c57d184b987571e82621a1e2c7535",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3.dmg",
+      "build_number": "243.21565.199"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.2.4",
-      "sha256": "cdd0321d3be625564923f1399921dcd7068e2a2d810951359c06db832cd9159d",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.4.dmg",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "1678b71fcbdcd3a3125eb008cdf21281168744599de3093b29f8de3fb0bc6e49",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3.dmg",
+      "build_number": "243.21565.199"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.2.7",
-      "sha256": "5087643d82f31dbd180bbd8a697915d24b15113fc641f885ae858838ee3b2a3a",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.7.dmg",
-      "build_number": "242.23726.100"
+      "version": "2024.3",
+      "sha256": "b8552f7e124b3d7678d6b7dfe3b54b13a70f70c4523f19d36f52172dc276ad3c",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.dmg",
+      "build_number": "243.21565.191"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.2.4",
-      "sha256": "b3eec9db897a46c4becb5e1cd123d47879a2547632d11ec8c04e946182b74ccf",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.4.dmg",
-      "build_number": "242.23726.97"
+      "version": "2024.3",
+      "sha256": "bb6a97f54a1a108f92a88152c1c4af9e6d6b85e66cff4e55038c275b3a061971",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3.dmg",
+      "build_number": "243.21565.197"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -436,10 +436,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "9f92c4ba7d60a9df1e4450278125733ba1fed499d4a27bbd753d8c0d33a57dcb",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.2.2-aarch64.dmg",
-      "build_number": "242.21829.162"
+      "version": "2024.3",
+      "sha256": "94efff741478dbe1d33726238b9d6f04b0269761ed0f787eaa93b50ae40c6704",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3-aarch64.dmg",
+      "build_number": "243.21565.204"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -452,34 +452,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2024.2.3",
-      "sha256": "5874e4969ac9f894f71e1ec6ac9caf3bbb9cd957b7be11a06850bd330ec69f5f",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.2.3-aarch64.dmg",
-      "build_number": "242.23339.42"
+      "version": "2024.3",
+      "sha256": "e2ad82e41258e108fd6844a182148db036f8211dc5f69e13de899f529c0345df",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2024.3-aarch64.dmg",
+      "build_number": "243.21565.196"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.2.3",
-      "sha256": "dd664944c119f01e81e9a864187510813521b1c2afab39ed57332b29cff9da61",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.3-aarch64.dmg",
-      "build_number": "242.23339.24"
+      "version": "2024.3",
+      "sha256": "052f0c50c100b751ece65276ae284952a2470b2769c05b578b99d0dce1dae542",
+      "url": "https://download.jetbrains.com/go/goland-2024.3-aarch64.dmg",
+      "build_number": "243.21565.208"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.2.4",
-      "sha256": "2abc5078944a17fb81fc10c2428ebafe4a5646c4b8cd69511f1595787e0c4718",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.4-aarch64.dmg",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "568e0a3a1d623627411abed770ce20c2a9906331335e4576c72f019a1e992267",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3-aarch64.dmg",
+      "build_number": "243.21565.193"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.2.4",
-      "sha256": "9ec1e103961379b8e2fc82b604595bc5cde854426fa2f53c860a15669b2865df",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.4-aarch64.dmg",
-      "build_number": "242.23726.103"
+      "version": "2024.3",
+      "sha256": "022d1dbbf6798d6e5b6392b7b11ad782b6590a34dfae30ea3564bc131a70e526",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3-aarch64.dmg",
+      "build_number": "243.21565.193"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,43 +492,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.2.4",
-      "sha256": "97e795da863c255089913f7417a8551dda3f4f42183e60a7056b38ac7f7bf495",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.4-aarch64.dmg",
-      "build_number": "242.23726.107",
+      "version": "2024.3",
+      "sha256": "95ed8e4ad4f94a159beec0306135b6bb85e0045d6afe3e4c2364d90901ae39b5",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.3-aarch64.dmg",
+      "build_number": "243.21565.202",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.2.4",
-      "sha256": "31cdaeb09d9fe4c60d30391bdd692b0b4257c55abb871b6165bdf2e7978a343f",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.4-aarch64.dmg",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "eb393d0ad5414a01ab8d2b00538a57f1170e662685d7e3c1e7d25b4ac4de04bd",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.3-aarch64.dmg",
+      "build_number": "243.21565.199"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.2.4",
-      "sha256": "a87493451bb904169461767eddd4d4d72463971feb7911ab29ff72936f0b5631",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.4-aarch64.dmg",
-      "build_number": "242.23726.102"
+      "version": "2024.3",
+      "sha256": "254243b532bcbe60b36fba2900048ab5eb6e5edb0aeb45945a63fade3929ebc8",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.3-aarch64.dmg",
+      "build_number": "243.21565.199"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.2.7",
-      "sha256": "119029585ebc8131330a74345f36e87e6455e4d1d902b11bd0f688d4c99d8514",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.7-aarch64.dmg",
-      "build_number": "242.23726.100"
+      "version": "2024.3",
+      "sha256": "2ca76a1d37bd429c8cfd8792512ecd6a9ff385c152e65c68a4620c8a67441e44",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3-aarch64.dmg",
+      "build_number": "243.21565.191"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.2.4",
-      "sha256": "4ccaff57fe8605962797313b3dcea2b4f373249bbaa9e56f242acacbd88d5635",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.4-aarch64.dmg",
-      "build_number": "242.23726.97"
+      "version": "2024.3",
+      "sha256": "410f621c351b57b6fdc15391f836f45a454f2accee8d49fd60848ced3ddd4c25",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.3-aarch64.dmg",
+      "build_number": "243.21565.197"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
