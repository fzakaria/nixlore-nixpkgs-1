From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.1 EAP -> 2024.1.5
Date: Wed, 07 Aug 2024 06:09:45 +0000
Message-ID: <332911.patch.0af2a31997b7@nixpkgs.nixlore.dev>
In-Reply-To: <332911@nixpkgs.nixlore.dev>
References: <332911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332911/commits/0af2a31997b70e9b84f6d4999b8127c4ebc01285
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.aqua: 2024.1 Public Preview -> 2023.3 Public Preview
jetbrains.goland: 2024.1.4 -> 2024.1.5
jetbrains.idea-community: 2024.1.4 -> 2024.1.5
jetbrains.idea-ultimate: 2024.1.4 -> 2024.1.5
jetbrains.phpstorm: 2024.1.4 -> 2024.1.5
jetbrains.pycharm-community: 2024.1.4 -> 2024.1.5
jetbrains.pycharm-professional: 2024.1.4 -> 2024.1.5
jetbrains.rider: 2024.1.4 -> 2024.1.5
jetbrains.ruby-mine: 2024.1.4 -> 2024.1.5
jetbrains.writerside: 2024.1 EAP -> 2024.1 EAP
---
 .../editors/jetbrains/bin/versions.json       | 312 +++++++++---------
 1 file changed, 156 insertions(+), 156 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index abaeba3d63b1..74741b488d99 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -3,10 +3,10 @@
     "aqua": {
       "update-channel": "Aqua EAP licensing:EAP",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.tar.gz",
-      "version": "2024.1 Public Preview",
-      "sha256": "027cac4bfab747ef97f055b63eff8a69cefc32751fcca9510c3eccaf7c36b2be",
-      "url": "https://download.jetbrains.com/aqua/aqua-241.15989.28.tar.gz",
-      "build_number": "241.15989.28"
+      "version": "2023.3 Public Preview",
+      "sha256": "7fbc5565208acd0f4428c10823778c0d2bfd192e4cfce74ee2788477dacad5e0",
+      "url": "https://download.jetbrains.com/aqua/aqua-233.14475.33.tar.gz",
+      "build_number": "233.14475.33"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -43,26 +43,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "f982476c9d870f1f354ab15135094cbde5c25c851ec21f424d0cd24149a12be6",
-      "url": "https://download.jetbrains.com/go/goland-2024.1.4.tar.gz",
-      "build_number": "241.18034.61"
+      "version": "2024.1.5",
+      "sha256": "4db383d0a5ff0f543f1c100666c0d4cc2d7d6dc5547b4af179dd6c66aea91bff",
+      "url": "https://download.jetbrains.com/go/goland-2024.1.5.tar.gz",
+      "build_number": "241.18968.32"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "7d5e4cdb5a7cb1c376ca66957481350571561edadc3f45e6fce422e14af0fc16",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.4.tar.gz",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "dd0f35088e0607896c407dc5d45c454f11fa2263204ac5624a598c59ff8694bd",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.5.tar.gz",
+      "build_number": "241.18968.26"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "cda20bbbc052c2b8e87ea8607235ee0f7b5775728e8648c0a603889a3efa685f",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.4.tar.gz",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "1094fc122a2cb6296dc2f8268b79b9b53078533d4be522eee751a13e99da2032",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.5.tar.gz",
+      "build_number": "241.18968.26"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,43 +75,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "c6a9b57ecd8f588af512a1cba389738bd461531cab4f984ed9758abfdada822d",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.4.tar.gz",
-      "build_number": "241.18034.69",
+      "version": "2024.1.5",
+      "sha256": "9bbc296f1f4b7b81855ce0bf0a6ca7e79413815ee6310c55ace3f26a898a80c0",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.5.tar.gz",
+      "build_number": "241.18968.24",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "043c33371cb5fb31fdeab6deccc809189efdc6d404f771c541d4dd779adcd2fa",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.4.tar.gz",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "510060654a0ea9657f872d3ed0971af18ce66009791786858dce45e9b8267c07",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.5.tar.gz",
+      "build_number": "241.18968.29"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "3a12ada098a839ba3c32820071ecc04cb71e8e1066d0753397399c2e52941de9",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.4.tar.gz",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "d69292da8f9edc8be8afa58f852258df11a59040f83a47bcb799101f8236f35b",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.5.tar.gz",
+      "build_number": "241.18968.29"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "e277c2636383c023f00bd7833be86ffe1f8f67cf98cb719bbb4293aa42ba8ad0",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.4.tar.gz",
-      "build_number": "241.18034.76"
+      "version": "2024.1.5",
+      "sha256": "22347912b46be29c3e585e47774fedaae9a8b4ef5cdab9f9794ff0cc98b30793",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.5.tar.gz",
+      "build_number": "241.18968.19"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "84b96e1f6cdbb5497fcce1a036044e5c51002006ac8926be72d37ec48b1ceb52",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.4.tar.gz",
-      "build_number": "241.18034.63"
+      "version": "2024.1.5",
+      "sha256": "7c40509b90afe8a5dd8513f7d7bb894d50400ab40d6fcb8bc1e38cef096f5fbe",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.5.tar.gz",
+      "build_number": "241.18968.11"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -133,19 +133,19 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.tar.gz",
       "version": "2024.1 EAP",
-      "sha256": "47b3323fc18e6f8c9edc71ed309b95f09385123d9b9c9492b55ad6a77b2925ee",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.98.tar.gz",
-      "build_number": "241.18775.98"
+      "sha256": "7da1531fc7f1f3995957729b412bf43e5757b0029ffcdf858270e64ae30ee462",
+      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101.tar.gz",
+      "build_number": "241.18775.101"
     }
   },
   "aarch64-linux": {
     "aqua": {
       "update-channel": "Aqua EAP licensing:EAP",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.tar.gz",
-      "version": "2024.1 Public Preview",
-      "sha256": "ec59ff6e259ce0f03441e30a9d8bce8334d11c3ae858705d2f17375565adb80c",
-      "url": "https://download.jetbrains.com/aqua/aqua-241.15989.28-aarch64.tar.gz",
-      "build_number": "241.15989.28"
+      "version": "2023.3 Public Preview",
+      "sha256": "ec54c362cfc0d0f803a48baa761f894d844639cfb438d0f2e0d2b394fdb0bb00",
+      "url": "https://download.jetbrains.com/aqua/aqua-233.14475.33-aarch64.tar.gz",
+      "build_number": "233.14475.33"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -182,26 +182,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "b5b9efc087c71369c85080b9159e268bcf16a493e69e359b67108f71a474dd61",
-      "url": "https://download.jetbrains.com/go/goland-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.61"
+      "version": "2024.1.5",
+      "sha256": "d0eb33825b4707a5c62c6bfec17eba8be04922e578048c094ba1b5473933047d",
+      "url": "https://download.jetbrains.com/go/goland-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.32"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "d4991c6041bfbe9958b55e876a45672d90ddcaf7aae18ac1c9134747a102eddf",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "bc250c81035962e096c02d9cb751db47ea5b288331a7f8f3125f05e4eacf9a12",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.26"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "35057b24047c719102f08a22754bba1c66098f0d410b21ab178d7b6b9a8f7882",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "a0750337d81f02142d15a7d757df265795b14cb70adf367dc6e57e402da4c0c1",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.26"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,43 +214,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "45a11309799d23b1638a87ee4580bd5e8d4f50ea07d5467e99e416ae45a23b06",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.69",
+      "version": "2024.1.5",
+      "sha256": "c8a42ab14c7e2fd442aa963845c7781c462a8dc09900acd45c9276509b38518d",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.24",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "40dc15c31f44afd8ea5b42de54863253036b0d0f41b20612d0abd937e36af267",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "9378c259a08a933643b8d224450cc85084c1b0c94450d0b3f4c62da306e85f95",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.29"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "a90c657a333e1825c934d524cb426115c85d19d7aebfa4a149fda5062be29fab",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "39daf8836b92b9abd592035780d5b860065df9fed760dde6815de75363a4c1e2",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.29"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "e0f8ac64b87c093c7f97ea6ee340c7f518d14d4c68c17d0a2b7a9f079d2fcd62",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.76"
+      "version": "2024.1.5",
+      "sha256": "b8949fd72d5b320efdd42abb0f27e487850b9f16b0eda1b9720a330df10689be",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.19"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.1.4",
-      "sha256": "b4d51afd0cf8ef19e6eae5a401836a89164215cf532a08a33824895229dba321",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.4-aarch64.tar.gz",
-      "build_number": "241.18034.63"
+      "version": "2024.1.5",
+      "sha256": "a9a72ccba668d86d86fc8632efbfd6077eaad062fb5f2e9dbbd47846d5d9e81d",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.5-aarch64.tar.gz",
+      "build_number": "241.18968.11"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -272,19 +272,19 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.tar.gz",
       "version": "2024.1 EAP",
-      "sha256": "937c30cdfd1431bcdde10bf47f1236ea57c10eca8cd1210a04629a64b383c054",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.98-aarch64.tar.gz",
-      "build_number": "241.18775.98"
+      "sha256": "2f8d90582f19eee4c1b83d9c61846baa7ec3f4e75dde10ba069712e9677b2a60",
+      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101-aarch64.tar.gz",
+      "build_number": "241.18775.101"
     }
   },
   "x86_64-darwin": {
     "aqua": {
       "update-channel": "Aqua EAP licensing:EAP",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.dmg",
-      "version": "2024.1 Public Preview",
-      "sha256": "e90b3cc44efcabd3f31025bae506ec87da138f0a06f5cd4eaf7f96bb57db123a",
-      "url": "https://download.jetbrains.com/aqua/aqua-241.15989.28.dmg",
-      "build_number": "241.15989.28"
+      "version": "2023.3 Public Preview",
+      "sha256": "a3edf2990be14b7baefb747b0c1c6c092054183ca1acf492933a59f96a9553a7",
+      "url": "https://download.jetbrains.com/aqua/aqua-233.14475.33.dmg",
+      "build_number": "233.14475.33"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -321,26 +321,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "e2b2ae8d52700335d539b28179410b2567c78f6c8121a742e4df208180b55884",
-      "url": "https://download.jetbrains.com/go/goland-2024.1.4.dmg",
-      "build_number": "241.18034.61"
+      "version": "2024.1.5",
+      "sha256": "240c84565197e1eaf7afb152ff0cf1dec53663e66bd3a59ace6f1c236942a86a",
+      "url": "https://download.jetbrains.com/go/goland-2024.1.5.dmg",
+      "build_number": "241.18968.32"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "2420493df5796e47836d3dfd579006f25aa88f1252db4fd6999591529022e925",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.4.dmg",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "55e24178e55094f5a5f01a28591acf10f915f567e5b73c0295a080f93b4ae4aa",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.5.dmg",
+      "build_number": "241.18968.26"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "30396377e163ba7f8d5c4ef112e9c8abb064897dd337f059357feecaa6c53b6e",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.4.dmg",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "283629ff605996316c7513f9991cf1369d7814e987852e0d5d322fe2321310f3",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.5.dmg",
+      "build_number": "241.18968.26"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,43 +353,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "ce844a947a96d819a59b35705fd1007c5193a444c3bb5d237179bfb3ceb2ed8b",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.4.dmg",
-      "build_number": "241.18034.69",
+      "version": "2024.1.5",
+      "sha256": "25314e9b6b84ab1c3f7bbcd004a80746c14c2005dcd2298f703479080339b97c",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.5.dmg",
+      "build_number": "241.18968.24",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "22558efc74b2d10fcde02650765cc3b500841d71796dba48d018fc8f794cfd5f",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.4.dmg",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "ca83b70f06dffa6207893d391dda2d99616bd9a0380ce15f6e9561aea36ad15f",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.5.dmg",
+      "build_number": "241.18968.29"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "99f22cba7855dbe8acaa0ec222dfaa75cea2ebe5975f1adca6c7b52c7fa763a5",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.4.dmg",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "68cfbebb5f1fbd949a66d86240ec2153b2d84119464a7fb80fd719a693b03f4e",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.5.dmg",
+      "build_number": "241.18968.29"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "2fc9e3063278e510b28eea0b2823b0c2309d08728d53261b48cbac093255cbfe",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.4.dmg",
-      "build_number": "241.18034.76"
+      "version": "2024.1.5",
+      "sha256": "6128515596e2431538f6b87083853d2572b1ddb6b25e074d104e42386b5bf8d4",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.5.dmg",
+      "build_number": "241.18968.19"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.1.4",
-      "sha256": "a4619da76349319b45a7bacbc49c3c53b8bd0769692e30f84f78a5c61ccd552b",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.4.dmg",
-      "build_number": "241.18034.63"
+      "version": "2024.1.5",
+      "sha256": "90d88ff45b00080b4eee834b30f55cb1e339b2485f6397e58801957bd6751ccb",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.5.dmg",
+      "build_number": "241.18968.11"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -411,19 +411,19 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.dmg",
       "version": "2024.1 EAP",
-      "sha256": "0e97d9a2ef53f18930b63a48d7303783aca7422c5d6818543f4805c01991ba41",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.98.dmg",
-      "build_number": "241.18775.98"
+      "sha256": "fad7fbf6fec147556b53b75adb02f22df038822f4cb0662dd4748dcc1ffd0969",
+      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101.dmg",
+      "build_number": "241.18775.101"
     }
   },
   "aarch64-darwin": {
     "aqua": {
       "update-channel": "Aqua EAP licensing:EAP",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.dmg",
-      "version": "2024.1 Public Preview",
-      "sha256": "29b975e6845b62ed466d26920fec4c9e5e74588b5ff5cf384d672b98bb602549",
-      "url": "https://download.jetbrains.com/aqua/aqua-241.15989.28-aarch64.dmg",
-      "build_number": "241.15989.28"
+      "version": "2023.3 Public Preview",
+      "sha256": "231b5f90de71c0e43c6cc87a1a1fb3b739ecff65f2bc5cb9505218b536f4d0ce",
+      "url": "https://download.jetbrains.com/aqua/aqua-233.14475.33-aarch64.dmg",
+      "build_number": "233.14475.33"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -460,26 +460,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "6dd71b3993b005e3557ad6ddb4d9ed87068be5225df19422e4b0e3fdd0fbbd10",
-      "url": "https://download.jetbrains.com/go/goland-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.61"
+      "version": "2024.1.5",
+      "sha256": "ff568681e9e4506157ecd6e66e1709466a53051f46c02f59f8bc524c67d2cf1d",
+      "url": "https://download.jetbrains.com/go/goland-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.32"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "0c2e9a534d8f84acf8a17412d73e3f161864268acefee5130259489e2575d246",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "9a35a7e90ffcdd35c27098b585590901c63d66c9deb079c1958309f5cedfa855",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.26"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "0d6dd0ebc97a61920721fb6c9663a905df1edea976f62b32bdf8ff879c02c7d0",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.62"
+      "version": "2024.1.5",
+      "sha256": "e45e1e4c284bac343b01f0cd6817b370efbae49f919ddf085ab448c469b21967",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.26"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,43 +492,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "8e5bffb20b1606195afe6818429e99b31c56f2e8f390c81cd6d92ff3de80de68",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.69",
+      "version": "2024.1.5",
+      "sha256": "80d618b4518b48459c05f0470f8721439bf4bcb4e88f221ed1ffa2319bc02627",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.24",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "63c0a14bbad81ab0c1c733802eaf86328e46ebc2de4e7bc0e240f76aefbdf54e",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "11d61aad3069414ed43e005423350dbf1909ea010fc5d9b6793c980e635832d0",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.29"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "ecfd340566f8c9ed6afcd42331568db5d91fa3a036c511ae8427f573199c3a44",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.82"
+      "version": "2024.1.5",
+      "sha256": "7bec1964f65d0768ff631023e38ea781e3ec82f02a45b8a0b41c085d770751c0",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.29"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "0682ca85bb61534e39426d9f397eeb3c383dfd0a2e9dc4e8052d9e6408741fdb",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.76"
+      "version": "2024.1.5",
+      "sha256": "a0f25ca07947adcab2c01abb52fb2bd07a055a209379357bae2beecf6cf4442a",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.19"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.1.4",
-      "sha256": "ad3ebd40266f40f5aadb152fc5e845bda1eb8de75923cf598072458dc92b8194",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.4-aarch64.dmg",
-      "build_number": "241.18034.63"
+      "version": "2024.1.5",
+      "sha256": "e6db8451ba5b24de3743fc1cdb6fe9cf520f45bddd8ccbc3e31d0a1de361b258",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.1.5-aarch64.dmg",
+      "build_number": "241.18968.11"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -550,9 +550,9 @@
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.dmg",
       "version": "2024.1 EAP",
-      "sha256": "956fc3d39a2aa34648c272780843729356a20c0a4a1ceb20e69a9f86a562278c",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.98-aarch64.dmg",
-      "build_number": "241.18775.98"
+      "sha256": "dc1d01915ff31d14828b668b71cfc92529d389af122adca06d785f7cc3a9d784",
+      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101-aarch64.dmg",
+      "build_number": "241.18775.101"
     }
   }
 }
