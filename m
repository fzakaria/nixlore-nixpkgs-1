From: "Daniel S. Lee" <dan@danslee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] jetbrains: 2023.2.3 -> 2023.3 EAP
Date: Sun, 05 Nov 2023 02:26:12 +0000
Message-ID: <265558.patch.897087ecc2b7@nixpkgs.nixlore.dev>
In-Reply-To: <265558@nixpkgs.nixlore.dev>
References: <265558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265558/commits/897087ecc2b74171f8f697020c188e2c882f4dbd
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.dataspell: 2023.2.4 -> 2023.2.5
jetbrains.goland: 2023.2.4 -> 2023.2.5
jetbrains.idea-community: 2023.2.4 -> 2023.2.5
jetbrains.idea-ultimate: 2023.2.4 -> 2023.2.5
jetbrains.pycharm-community: 2023.2.3 -> 2023.2.5
jetbrains.pycharm-professional: 2023.2.3 -> 2023.2.5
jetbrains.ruby-mine: 2023.2.4 -> 2023.2.5
jetbrains.rust-rover: 2023.3 EAP -> 2023.3 EAP
jetbrains.webstorm: 2023.2.4 -> 2023.2.5
---
 .../editors/jetbrains/bin/versions.json       | 280 +++++++++---------
 1 file changed, 140 insertions(+), 140 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 2293a7f27148..cec6d00a220f 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -19,10 +19,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "5a4e5f9851791438d5d29baa267a0c4b71aac4910c2c6d9676790b279725180f",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.2.4.tar.gz",
-      "build_number": "232.10203.19"
+      "version": "2023.2.5",
+      "sha256": "7d66671293031668741727d585e6e9fb6dd1e787d1ea1c1ccfd09361f8c34983",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.2.5.tar.gz",
+      "build_number": "232.10227.10"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -35,26 +35,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "364b12fa2e68c3156874511010065da46082d9dd1c1767a05960e29129dc8ba0",
-      "url": "https://download.jetbrains.com/go/goland-2023.2.4.tar.gz",
-      "build_number": "232.10203.20"
+      "version": "2023.2.5",
+      "sha256": "71e683c71503ba232c7c2e60cb969b86e105b164d6af954acaace854b2a08607",
+      "url": "https://download.jetbrains.com/go/goland-2023.2.5.tar.gz",
+      "build_number": "232.10227.11"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "6c05b527a5c762e7247e302541f712d005e1f8bd9ca8b03d52475dc9aef6afe2",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.4.tar.gz",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "4fc5817f8bfd86bdb3af924d3ca32e349517710ac5f986ae20f765f79285e00b",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.5.tar.gz",
+      "build_number": "232.10227.8"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "26fea1a8597e8124dcc24e8ed1dd6f5268e0cd1ba736bbe0e22df3f635ad280b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.4.tar.gz",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "1fcffaa924f60d2d74a2494ee3a69e904ae0e91b491ad373639fab61f2568624",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.5.tar.gz",
+      "build_number": "232.10227.8"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -76,18 +76,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2023.2.3",
-      "sha256": "d59dd88c1eb51cdd756433d415588c573ca944ebf6f08844b8ac8cd2e3d9937b",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.3.tar.gz",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "3a35e0b2245e6ecad5dc05b0fc81cf36cb4f5fe0bc987c8559e04c808de9d072",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.5.tar.gz",
+      "build_number": "232.10227.11"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2023.2.3",
-      "sha256": "e625fea80b72c9e12f986a8eb918425c6ef1d3f7b31117b40d122e3ce76046b1",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.3.tar.gz",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "4e2904c57744f2623168575552051e9ba03fffe4da5149ba6ae8333d5073b750",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.5.tar.gz",
+      "build_number": "232.10227.11"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -100,26 +100,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "c03bb85558b57e10e018525ecf7afcbb1079aea8f406d187d6646c85de6d20be",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.4.tar.gz",
-      "build_number": "232.10203.15"
+      "version": "2023.2.5",
+      "sha256": "121c18c56935d6b442d0dd8e0d609cacde2f0efd8e1079612ce6e87d515d9203",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.5.tar.gz",
+      "build_number": "232.10227.6"
     },
     "rust-rover": {
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
       "version": "2023.3 EAP",
-      "sha256": "5150fc3385aaa518bc2fb9737f9073da460b76d13d4c09d6b4c4d912bf38139b",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-233.8264.32.tar.gz",
-      "build_number": "233.8264.32"
+      "sha256": "f01efe48cefe70e863a97b235baa0b63a77f1ad1de274c9ee5bfa038da10b49c",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-233.10527.39.tar.gz",
+      "build_number": "233.10527.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "0594d7279232eaa162a4091c16a74987f6d6b78e6d630f6be76acae881c9d083",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.4.tar.gz",
-      "build_number": "232.10203.14"
+      "version": "2023.2.5",
+      "sha256": "1ca1dbaac68b053752bf43479e522ae1c22be2ec28deb8903fc05ca915416f15",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.5.tar.gz",
+      "build_number": "232.10227.9"
     }
   },
   "aarch64-linux": {
@@ -142,10 +142,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "67c2291cdf75e00a76cf155b31df384ab2e8dab1655f0ca85b644d20078eb529",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.2.4-aarch64.tar.gz",
-      "build_number": "232.10203.19"
+      "version": "2023.2.5",
+      "sha256": "bdcc7474443dcfe04cac1844640833c5c92f04398d9b47dc508db5cbdc91d3be",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.10"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -158,26 +158,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "c3185ae84e6d26037ffc5e41a4e6d22f06640c531b36d8897f598c5b9a8674db",
-      "url": "https://download.jetbrains.com/go/goland-2023.2.4-aarch64.tar.gz",
-      "build_number": "232.10203.20"
+      "version": "2023.2.5",
+      "sha256": "e9cedba652a2ced6bf775b1addce24d9e61abeba296002c997e54a5fb3f964e9",
+      "url": "https://download.jetbrains.com/go/goland-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.11"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "1decd8c7ff54948ba887d16119fcdb724f358b8b736bba27500cfedfb6f1dc6d",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.4-aarch64.tar.gz",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "c5a114d66e213a4eb82a4bba0ee7c7d6f3ff25caa9860ce581ff8eff96254624",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.8"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "fe03ad13ff4fc6a53ce33ddec88242445654f103912032e6fe0ebc85aed5ab8b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.4-aarch64.tar.gz",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "54c366a9720419828a661f8af48c2ee5ed6d37fddb9ebd209e15de82857a48a3",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.8"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -199,18 +199,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2023.2.3",
-      "sha256": "6fdc5238ffa4767834b11b52b650107f1c64d6a53d0e2bbc23581b6c90b67ab5",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.3-aarch64.tar.gz",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "fe7958f5f1d3abff87fd47de4fbd21483272f9191c45511a186f3dbe9f365d0f",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.11"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2023.2.3",
-      "sha256": "578ecbd059ccb010682cf602e959454b296ec2e741202f236fbdb38897b296dd",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.3-aarch64.tar.gz",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "6b3d58c1fb6ea867f3e6809eb7eca3f4073362fbc03fac076bfc35391eca7291",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.11"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -223,26 +223,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "aff9fa3370f601f8e72db90a79973d078636a1717cc979248760206ff6a0363c",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.4-aarch64.tar.gz",
-      "build_number": "232.10203.15"
+      "version": "2023.2.5",
+      "sha256": "043144719de05c25384042938817793be364cde2054f2bead942ac3aaeeae26c",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.6"
     },
     "rust-rover": {
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
       "version": "2023.3 EAP",
-      "sha256": "b60b27e8bebbf7d08108232d8a015cb0472a3393b8959043932b75193f39d545",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-233.8264.32-aarch64.tar.gz",
-      "build_number": "233.8264.32"
+      "sha256": "a6d00dda5fd27628d60d479cb5933e06cfa92fe351d5d37510966ccd24a74be3",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-233.10527.39-aarch64.tar.gz",
+      "build_number": "233.10527.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2023.2.4",
-      "sha256": "6f561f9520a928f8852a0c3b0ed526621c8ec42d4f144c9944472658956ac8ff",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.4-aarch64.tar.gz",
-      "build_number": "232.10203.14"
+      "version": "2023.2.5",
+      "sha256": "27a2178e0b6bbec1d7795c1ba721e00bac190b6039d5368af57b4f2c39abfac8",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.5-aarch64.tar.gz",
+      "build_number": "232.10227.9"
     }
   },
   "x86_64-darwin": {
@@ -265,10 +265,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2023.2.4",
-      "sha256": "38b03fb99d28da734bd3eddcda8d3af718785ca90a8aa3bab706069e61ee93f4",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.2.4.dmg",
-      "build_number": "232.10203.19"
+      "version": "2023.2.5",
+      "sha256": "4f741a222010fb8aafbe07b396a2f1173da0926c110080eee62d8d28b14260fd",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.2.5.dmg",
+      "build_number": "232.10227.10"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -281,26 +281,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2023.2.4",
-      "sha256": "7b5c114d4d370bd586d1d5af0c191fac473ca90f4bea1a3335775dbd63644072",
-      "url": "https://download.jetbrains.com/go/goland-2023.2.4.dmg",
-      "build_number": "232.10203.20"
+      "version": "2023.2.5",
+      "sha256": "c65401f721fa59284d14501b669bab52ad8ceca574820bef61602993901e675f",
+      "url": "https://download.jetbrains.com/go/goland-2023.2.5.dmg",
+      "build_number": "232.10227.11"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2023.2.4",
-      "sha256": "4cb88c6447d05369c4d8cf2f577ad6f92bcb4f35f68e6af291202a3ccb9e1d9a",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.4.dmg",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "8c19b92826ffb5fb4c64a565b178f7d0c46a00a42cc522b9c62a9ce96f0c4632",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.5.dmg",
+      "build_number": "232.10227.8"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2023.2.4",
-      "sha256": "c7f319a6bac023e0443ba465e429102d0b0dec1efdb0e7beda5bb117a0b0d5a2",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.4.dmg",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "810e8988be32c7c82b7bf0517aa34f029fc86111bb5e9353f5b4494ee2d1815b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.5.dmg",
+      "build_number": "232.10227.8"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -322,18 +322,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2023.2.3",
-      "sha256": "b914bd3c0018f951bef5da9c04907355a88546ce983dcf4115bbf11556015ec7",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.3.dmg",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "f07980cba10f72ef93ef123ac6af78171822ae485a2f3618f5000d610d9b68ce",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.5.dmg",
+      "build_number": "232.10227.11"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2023.2.3",
-      "sha256": "b33bbd30222363cdc3091aee923ed1c309edba799616a3a681cd9a1ca94e822a",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.3.dmg",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "a8fbd5fda39cf94ccf86918fe170bcd74595e0d59491b79c329033d0e517ae2d",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.5.dmg",
+      "build_number": "232.10227.11"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -346,26 +346,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2023.2.4",
-      "sha256": "06ef99c3fbd32e7a1ce28921a91fe217125f847609d8b85e17dd8c1d180bfbf7",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.4.dmg",
-      "build_number": "232.10203.15"
+      "version": "2023.2.5",
+      "sha256": "fffb76d5eb545ccf95146d2435deaaab978dec4e564e099058116df5decc232b",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.5.dmg",
+      "build_number": "232.10227.6"
     },
     "rust-rover": {
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
       "version": "2023.3 EAP",
-      "sha256": "a2251203fa0a576781af51088dd9030f9e5ebaaa76301ea6e4989e8fc3ec1e08",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-233.8264.32.dmg",
-      "build_number": "233.8264.32"
+      "sha256": "0e0c3eb72061c882fe9f0206f22c9afaec56a84555ed47577e7c478ebc465b7c",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-233.10527.39.dmg",
+      "build_number": "233.10527.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2023.2.4",
-      "sha256": "70f751c7f5fd9c3d3af7a3f4ef9a55f08bf895c8a43f776aebc10255a3a130e0",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.4.dmg",
-      "build_number": "232.10203.14"
+      "version": "2023.2.5",
+      "sha256": "d22523f30776b357098c62e296c8b6a5a3bdbcf86a62246f510792c4cd090189",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.5.dmg",
+      "build_number": "232.10227.9"
     }
   },
   "aarch64-darwin": {
@@ -388,10 +388,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2023.2.4",
-      "sha256": "a3e30935531da4cc320cea2ad6896f3e317755ac04fb0877568d5ef656723be8",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.2.4-aarch64.dmg",
-      "build_number": "232.10203.19"
+      "version": "2023.2.5",
+      "sha256": "03072c497da55fb3d92dcab7a01bc32924dd89908cf8f2107748793e14f3ae40",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.10"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -404,26 +404,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2023.2.4",
-      "sha256": "5344745ef71002a9396964dd590adc1e50bdf07ec7ecf8ce9bd810a3e297a2aa",
-      "url": "https://download.jetbrains.com/go/goland-2023.2.4-aarch64.dmg",
-      "build_number": "232.10203.20"
+      "version": "2023.2.5",
+      "sha256": "d2890f587271cff140aab2ea1b8d09b4a02b82f2bacde7716435ec92d18cf37c",
+      "url": "https://download.jetbrains.com/go/goland-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.11"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2023.2.4",
-      "sha256": "d9721f3638d8f0aa85283ebbc9cb6437e866effd83440e7b340591f4b01a9a87",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.4-aarch64.dmg",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "e630499b2fa52ff0011539cd49954018d7f251ba87279c1976186f1211ed7dad",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.8"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2023.2.4",
-      "sha256": "5dc0dc9558500d62b41b9053ba2e4899bcef6e1df6d0eb5c3836bce4719e7e6f",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.4-aarch64.dmg",
-      "build_number": "232.10203.10"
+      "version": "2023.2.5",
+      "sha256": "a86a687f42b04904db5229616568655890fa8f175da76f6eaaa70ee3875f6b06",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.8"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -445,18 +445,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2023.2.3",
-      "sha256": "08c45adbb0dca219955f511993ca8150dcca235bdba3ac24c67ae035c68ba992",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.3-aarch64.dmg",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "597f2f614a04938db3f1b348a3c1c1ab70c6cae12d2026f4b763e3aa298a21c5",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.11"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2023.2.3",
-      "sha256": "63d68b20963575f76937ca0ce18a8150639c47b8cf8f3d6e96fa3306191cd076",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.3-aarch64.dmg",
-      "build_number": "232.10072.31"
+      "version": "2023.2.5",
+      "sha256": "ee1e255047a5cf452c6f4e7b981f27edcf8bd7efa3be51e7d75d2defe63c5105",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.11"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -469,26 +469,26 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2023.2.4",
-      "sha256": "ea8891e75910975cd6bd8387d596d896cf43411f1e349fb3f936c4a0458a6607",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.4-aarch64.dmg",
-      "build_number": "232.10203.15"
+      "version": "2023.2.5",
+      "sha256": "6ea322efc386ddfc5c55f0edb13a4ddf9c7b6179f1d61050e5d29005437d6c2b",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.6"
     },
     "rust-rover": {
       "update-channel": "RustRover EAP",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
       "version": "2023.3 EAP",
-      "sha256": "aeac92d59490df5453b4a8532e19ad8a3f5eda13f67b94b671bd3d11be1875de",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-233.8264.32-aarch64.dmg",
-      "build_number": "233.8264.32"
+      "sha256": "620e0419350ee040ddc3679ca788e2986b9d7244ead618fbe4c9742a273822f1",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-233.10527.39-aarch64.dmg",
+      "build_number": "233.10527.39"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2023.2.4",
-      "sha256": "4fae9ae2fbd319ae3597e6da3da0e7973b82bad95afddce7264632b067f23e54",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.4-aarch64.dmg",
-      "build_number": "232.10203.14"
+      "version": "2023.2.5",
+      "sha256": "00dc50805e6685ae63f4fe54dcc0289f94ccfa81daead374f8fec1b1303b746a",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.5-aarch64.dmg",
+      "build_number": "232.10227.9"
     }
   }
 }
