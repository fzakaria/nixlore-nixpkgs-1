From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jetbrains: 2024.2.2 -> 2024.3.2
Date: Sat, 14 Dec 2024 11:14:00 +0000
Message-ID: <365162.patch.770aaca9e2c6@nixpkgs.nixlore.dev>
In-Reply-To: <365162@nixpkgs.nixlore.dev>
References: <365162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365162/commits/770aaca9e2c6c7ca387d2fa13c62c1560bc499a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.datagrip: 2024.3 -> 2024.3.2
jetbrains.dataspell: 2024.2.2 -> 2024.3
jetbrains.idea-community: 2024.3 -> 2024.3.1
jetbrains.idea-ultimate: 2024.3 -> 2024.3.1
jetbrains.rust-rover: 2024.2.5 -> 2024.3
jetbrains.webstorm: 2024.3 -> 2024.3.1

(cherry picked from commit 17d42f81c5fe5e4635188a1aa33e201633be49fa)
---
 .../editors/jetbrains/bin/versions.json       | 192 +++++++++---------
 1 file changed, 96 insertions(+), 96 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 65bc2fdd4d20..64987f61e329 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -19,18 +19,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "22bce5430534136dc5e63f9e38007f85d2e06b8e96ca42f2403d205dcc171caf",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.tar.gz",
-      "build_number": "243.21565.204"
+      "version": "2024.3.2",
+      "sha256": "8375752c0b24a363b982862af91d65b573aebabc36b55b16fbeff2c208176f61",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.2.tar.gz",
+      "build_number": "243.22562.115"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "9b3dd8185f805d8d968f5a515dbe74d3672e0cd1b2cb052cf81382bd63ddb3b8",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2.tar.gz",
-      "build_number": "242.22855.78"
+      "version": "2024.3",
+      "sha256": "d3487f1f62076860ebc5df42efcf7ae928d6e6865ea3c6f1c312a2787ef33ed0",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.tar.gz",
+      "build_number": "243.21565.247"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -51,18 +51,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "16d4f411b62ddc7747fe11e8fff004bf8d144df4052b8111306fd4cbba8f748c",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.tar.gz",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "b3fbdba793ba9e7800ac1ee4ceedf4726f86d5320c7c0d4e155b5bd10a296777",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1.tar.gz",
+      "build_number": "243.22562.145"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "c0627c42510bdd25b82127db62997fe6b7b98cc7e30987a83fa0b419692a15c1",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.tar.gz",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "f427f4eea252d574f6135c020113f02c6d880e428265b943be26ee6110876610",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1.tar.gz",
+      "build_number": "243.22562.145"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -116,18 +116,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.2.5",
-      "sha256": "b3ce4f354d4fdbee8dff5d8120db098502f7393fbebe25891f8bd76e51736b69",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.5.tar.gz",
-      "build_number": "242.23726.162"
+      "version": "2024.3",
+      "sha256": "4c20e06fd22559f25d43df9bdb91bb904bd6c09486c605496ff710f26228d96a",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.tar.gz",
+      "build_number": "243.21565.245"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.3",
-      "sha256": "23858c20f84a10f3be6ac05cdb03a47e6862fabbf4a748ecef7902f882a9e935",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.tar.gz",
-      "build_number": "243.21565.180"
+      "version": "2024.3.1",
+      "sha256": "f9122a02312bee9d06c77774cad37b32ac0dcbc460af4ac8b8059a1780d16018",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1.tar.gz",
+      "build_number": "243.22562.112"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -158,18 +158,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "0f923e16f78dda2f86a72921ae9c2ae361950208e32b882a76b7aa3cf560ed6e",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.204"
+      "version": "2024.3.2",
+      "sha256": "f7ce542c197030b8390cbb21fb86394dc0158924815e3ed94a754d35ddede3b6",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.2-aarch64.tar.gz",
+      "build_number": "243.22562.115"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "e529c27d3c5eeabec02c7ff2e3c0a682d60b962923054cb9dca2e46bf1ec9104",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.78"
+      "version": "2024.3",
+      "sha256": "b35c33e82aac239532d4b50fbff0848d72abd16597b36b211103509049319323",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.247"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -190,18 +190,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "7f21a648346c38b9e4c8c0d693b62d2383fc59a5d5228bb12f32549f3b80080a",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "dc3427884cc1b98cd79d152b9d808a72b99f751dc627063148dce862853819d4",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.145"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "8b262ad7dc6efd2ef4b953701771ec6cf526b5e628a1b07afb6092d6e70a55a2",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "f6f328b4a088f1254a1cbac76149c8afa07ff86ed921663392172af070117bce",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.145"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -255,18 +255,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.2.5",
-      "sha256": "b208af1d63ccdf6411916c087a08830b947fd6d63d86c2b6ceee7394f5538383",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.5-aarch64.tar.gz",
-      "build_number": "242.23726.162"
+      "version": "2024.3",
+      "sha256": "46af654c72421f2f4231b8751d2932a9f2df82a639c41f6b73dabcdca5c38b02",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3-aarch64.tar.gz",
+      "build_number": "243.21565.245"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.3",
-      "sha256": "85541c9e8209d7b99422ea2bd1c3b3c14b680f7c5a92cd37f9476c41bfb3c0eb",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3-aarch64.tar.gz",
-      "build_number": "243.21565.180"
+      "version": "2024.3.1",
+      "sha256": "e1b34cf2456233f6a7aa079e7c2af23bc88d4b29bbddcf6d7a5b4e0432e38db3",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1-aarch64.tar.gz",
+      "build_number": "243.22562.112"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -297,18 +297,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "a0badb24a8cf0d04d7933d3695d5daeaeb296574f1cacaa8fe5ca14329df863f",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.dmg",
-      "build_number": "243.21565.204"
+      "version": "2024.3.2",
+      "sha256": "2098f0056478c8ce86294bef246ba204fd6ea0332c0ca4fd96bd09b2f1bdf1a6",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.2.dmg",
+      "build_number": "243.22562.115"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "2afdedae414e62077580c88c76093ea608b49aa3e4c9c9f1ec8aef7d467a7285",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2.dmg",
-      "build_number": "242.22855.78"
+      "version": "2024.3",
+      "sha256": "ca55c7f57cfb907c44e67ebb7e7be304910e202ff57eb5d494a7b69d194e0bb1",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3.dmg",
+      "build_number": "243.21565.247"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -329,18 +329,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "9162a57c3f39c2f54b9ab86f41ae25de839e749c1708e674deef59c40c4f577f",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.dmg",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "0429e493747063ba65d2700f546a1ff08c537169499b9cb957f3c71c580fe7da",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1.dmg",
+      "build_number": "243.22562.145"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "73df7fca9085afd81a4564acad598e4196ed003988269205edcf222ef954a0b8",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.dmg",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "5a5f12b802a70f9cad196a2089176b7e428cd6c06183b48b87625df12b7b90d0",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1.dmg",
+      "build_number": "243.22562.145"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -394,18 +394,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.2.5",
-      "sha256": "906bc85ada746fd8e783c4fa524458f6cedde7c77499728da8ccae050201a400",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.5.dmg",
-      "build_number": "242.23726.162"
+      "version": "2024.3",
+      "sha256": "5862e6de705450c8cd7984799b3353eafc69d0c7b1fd1b4440df6c676f85b6ea",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3.dmg",
+      "build_number": "243.21565.245"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.3",
-      "sha256": "fccac67e93d69ad98a36b0b8c092913fbc8bfc06b1cb7ee3932bad4394f78c78",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.dmg",
-      "build_number": "243.21565.180"
+      "version": "2024.3.1",
+      "sha256": "92ef1b0682de2c0aca51bd613fe45dbf4fa6178c33d63f30eda33b68d6a5be93",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1.dmg",
+      "build_number": "243.22562.112"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -436,18 +436,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "94efff741478dbe1d33726238b9d6f04b0269761ed0f787eaa93b50ae40c6704",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3-aarch64.dmg",
-      "build_number": "243.21565.204"
+      "version": "2024.3.2",
+      "sha256": "aa7776cf0a7c39e1968b28ea3977f381fa63c83854b9e647ac0ec93eb9c10e4b",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.2-aarch64.dmg",
+      "build_number": "243.22562.115"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "3d153a2813dd5b1527a0e5c429a390cdcb7d921774c369818283a6706bb47375",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.78"
+      "version": "2024.3",
+      "sha256": "2f680c2294959c3d477bc8b34e2e2ecd3e6ead395b74527c5b465b920e5488e4",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.3-aarch64.dmg",
+      "build_number": "243.21565.247"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -468,18 +468,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "568e0a3a1d623627411abed770ce20c2a9906331335e4576c72f019a1e992267",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3-aarch64.dmg",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "ef06b0b1eaf3a4c22dbdfda8d1a2a14a534f7f8d6c48b6fcb26bf2087062266b",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.145"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "022d1dbbf6798d6e5b6392b7b11ad782b6590a34dfae30ea3564bc131a70e526",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3-aarch64.dmg",
-      "build_number": "243.21565.193"
+      "version": "2024.3.1",
+      "sha256": "7c4062bfb48e167eca585dfbce9334749f4f83079f068fb26bd5968d78ec87e3",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.145"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -533,18 +533,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.2.5",
-      "sha256": "f0ccd53e5cd8a0a143db956fbc6d118d3771bc42c62b846e9d396a620bea79d1",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.5-aarch64.dmg",
-      "build_number": "242.23726.162"
+      "version": "2024.3",
+      "sha256": "7d6fc36fbd5ebd36de02d48bbf45a85e8bc57e3976a42ba28f7884c0657730fd",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.3-aarch64.dmg",
+      "build_number": "243.21565.245"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.3",
-      "sha256": "b3fed87c00746694419b0da71baf71ebb10a8c3803c5a1502c689ff9ce7831f4",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3-aarch64.dmg",
-      "build_number": "243.21565.180"
+      "version": "2024.3.1",
+      "sha256": "1e17aea814f6168d0c0a7c519dada50486c0c09cb8f9b5c58fe3bf8f051a8a14",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.3.1-aarch64.dmg",
+      "build_number": "243.22562.112"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
