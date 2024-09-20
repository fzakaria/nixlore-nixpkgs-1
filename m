From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.1 EAP -> 2024.2.2
Date: Fri, 20 Sep 2024 12:53:51 +0000
Message-ID: <343262.patch.ddb153d741b1@nixpkgs.nixlore.dev>
In-Reply-To: <343262@nixpkgs.nixlore.dev>
References: <343262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343262/commits/ddb153d741b14cddf0cadb0415ed43bcdee75c20
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2024.2.1 -> 2024.2.2
jetbrains.dataspell: 2024.2.1 -> 2024.2.2
jetbrains.goland: 2024.2.1.1 -> 2024.2.2
jetbrains.idea-community: 2024.2.1 -> 2024.2.2
jetbrains.idea-ultimate: 2024.2.1 -> 2024.2.2
jetbrains.pycharm-community: 2024.2.1 -> 2024.2.2
jetbrains.pycharm-professional: 2024.2.1 -> 2024.2.2
jetbrains.ruby-mine: 2024.2.1 -> 2024.2.2
jetbrains.rust-rover: 2024.2 -> 2024.2.1
jetbrains.webstorm: 2024.2.1 -> 2024.2.2
jetbrains.writerside: 2024.1 EAP -> 2024.2 EAP
---
 .../editors/jetbrains/bin/versions.json       | 352 +++++++++---------
 1 file changed, 176 insertions(+), 176 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 667cc1ac5e41..5f061d2be205 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,10 +11,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "90c6ad146b55909ff4e09cf7290c51db2d3f94985e972133c81ad30c4654c74e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1.tar.gz",
-      "build_number": "242.21829.173"
+      "version": "2024.2.2",
+      "sha256": "1658fb15d41dfb804ab0ea3ed4781d4ae0f41d25cc9df17c3f536a565423aa5b",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.2.tar.gz",
+      "build_number": "242.22855.75"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -27,10 +27,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "7854a303ad5f3bb9300f515baaed34e4362c59c631b117ea49eaa81f75ef485d",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1.tar.gz",
-      "build_number": "242.21829.112"
+      "version": "2024.2.2",
+      "sha256": "9b3dd8185f805d8d968f5a515dbe74d3672e0cd1b2cb052cf81382bd63ddb3b8",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2.tar.gz",
+      "build_number": "242.22855.78"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -43,26 +43,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.2.1.1",
-      "sha256": "9305eb0c8985cf02a43c45002d7676323a84f5a4a544a0458468a49347e6ed57",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1.tar.gz",
-      "build_number": "242.21829.220"
+      "version": "2024.2.2",
+      "sha256": "63314c4b3114e754b35f765a535dc92d7f66f6b3a767bd77aebd65b844add92c",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.2.tar.gz",
+      "build_number": "242.22855.85"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "781cc03526d5811061c6ffd211942698b3d18ed2f055a04f384956686a7aa0a6",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1.tar.gz",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "b996f6418cd4beb8d77f5f283c0a37108e33b3c822a7d398dfa15b73967595b2",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2.tar.gz",
+      "build_number": "242.22855.74"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "aa817431cfad5b814d356211e4826358c647a8a550938829aef9fb9eec61366d",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1.tar.gz",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "4a8b6cee89e1baf9e252803c2e32e39ce923452d31807adfdedd836df7f96ef4",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2.tar.gz",
+      "build_number": "242.22855.74"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -84,18 +84,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "232ddc3c15b138264534820a40049ea4b0108647ba2972294616bc2a3f22234b",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1.tar.gz",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "4f30b1f877a5909dcd181e95305ec43d17c36743583d7dcf0180e700d44a3407",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2.tar.gz",
+      "build_number": "242.22855.92"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "01802b2e4892a81c197cc1be08e036ea2c1dd84307a71337531b6cb2213e248a",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1.tar.gz",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "06b2da14816eff2d3c090f6177ee300e5149ff537f2f0f5ff12b3f762aa191cf",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2.tar.gz",
+      "build_number": "242.22855.92"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -108,34 +108,34 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "246640c171b9e89c135360ae52b6720f1d18e591f9c16023b14b6597131833be",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1.tar.gz",
-      "build_number": "242.21829.150"
+      "version": "2024.2.2",
+      "sha256": "649031bb8d51576a9bf082db466025e59871c7f87c001eefea520db3a875ba67",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2.tar.gz",
+      "build_number": "242.22855.77"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "53c076815e257e917a5a3dba53a5990e079a83b69195d57a2c0c72fb61ae76e8",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.tar.gz",
-      "build_number": "242.21829.198"
+      "version": "2024.2.1",
+      "sha256": "0ddc51d8585a4a64fc882043b8367caaabc86c688cf6e0880002de0892905f47",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1.tar.gz",
+      "build_number": "242.21829.233"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "a598c2686a6c8e4d6b19e1a0a54c78c2c77a772c35ef041244fece64940d8b93",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1.tar.gz",
-      "build_number": "242.21829.149"
+      "version": "2024.2.2",
+      "sha256": "c7bb12ff65a27dc76b81293e0e61b846b2ce9328bfeb8d75fe50ccf564e81078",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2.tar.gz",
+      "build_number": "242.22855.79"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.tar.gz",
-      "version": "2024.1 EAP",
-      "sha256": "7da1531fc7f1f3995957729b412bf43e5757b0029ffcdf858270e64ae30ee462",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101.tar.gz",
-      "build_number": "241.18775.101"
+      "version": "2024.2 EAP",
+      "sha256": "89d1f4bda404bb81c315600f6b673f89e2798066f68b661a904c9e30db45b4e8",
+      "url": "https://download.jetbrains.com/writerside/writerside-242.21870.138.tar.gz",
+      "build_number": "242.21870.138"
     }
   },
   "aarch64-linux": {
@@ -150,10 +150,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "2570ecc174498cd137d0df877ddc174a8dab51297851170a8438338361b1674c",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.173"
+      "version": "2024.2.2",
+      "sha256": "35e089b8d8bf5f32c80022f394fe525b8aa37540d26c27e861db0df9e34716a4",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.75"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -166,10 +166,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "2d6e0ed778d9697f80ed38c2cb2976df179e5b24144dc42558fd3ca3ba7e54c9",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.112"
+      "version": "2024.2.2",
+      "sha256": "e529c27d3c5eeabec02c7ff2e3c0a682d60b962923054cb9dca2e46bf1ec9104",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.78"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -182,26 +182,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.2.1.1",
-      "sha256": "92382b20b570621811bff7e92fe9ab4adae26e4656e60912810bbe1b073f8bb1",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1-aarch64.tar.gz",
-      "build_number": "242.21829.220"
+      "version": "2024.2.2",
+      "sha256": "e8057ccf02fa369daa40e2ee7053cd8eb39f2bfd9405e7efdb0b5712b8c80cc4",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.85"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "de1b3e5af326131a4131dde5cfa219a98c7d1e9397083e99a1613b935b351247",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "53bc06be660138e2192d94383badd3cee743576970afe3b87402c453fa71ac35",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.74"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "12757b81db19b31311f356921961e3cbd34d1aec98d03865402a0053c6129228",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "3e5c44a444ec397298d6eeb8a7b6401c630999b636aecbaee1134f3f05aed06a",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.74"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -223,18 +223,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "1f4ba170363bfce4d434d2b39aa0ef645c2841ece58b0225243dc9136a37e378",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "4d5d7b9e075c92b12c570a16c933f10455c666bc2f9b05dfdcd5b1a0df6b8f61",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.92"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "76dd1747a5072d736129311c596ed6d5f4a628ebbbce136a5810b9ecee091953",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "288ae2742286c6235c6db4c6b1e17df629b1135428b07ee4de152877427657fb",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.92"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -247,34 +247,34 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "c45cead59007fc00b68e450724618534d4c8f649d72da8c1afadcc0aa6014ad0",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.150"
+      "version": "2024.2.2",
+      "sha256": "6ca2c822bdcad8e039d59f1a0e376e4bba6b8d6a5c1caf73068c25c439bf420d",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.77"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "6af71fbb8f8e1eb7ab2ddab7ecaf6ecca89eedf37d24ebbf1607c158328b7c96",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2-aarch64.tar.gz",
-      "build_number": "242.21829.198"
+      "version": "2024.2.1",
+      "sha256": "a83845ff6a2ca43d0d7a2d386f6a5b1359a021bd05055334bcef804afc1a0ea8",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.233"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "7ad8a2a81f1d0cf3f4cc17eb988189133f9d3f250fe62aa31bff2d8a10e29ce1",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.149"
+      "version": "2024.2.2",
+      "sha256": "6a515ada0410bf94ffed892863b0156acb41c170f78041a12bdd891cad9ea782",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.79"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.tar.gz",
-      "version": "2024.1 EAP",
-      "sha256": "2f8d90582f19eee4c1b83d9c61846baa7ec3f4e75dde10ba069712e9677b2a60",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101-aarch64.tar.gz",
-      "build_number": "241.18775.101"
+      "version": "2024.2 EAP",
+      "sha256": "28a7504a29ba573632e300fbe845d3b2fe3f2c689a853abf83e32ae161e476da",
+      "url": "https://download.jetbrains.com/writerside/writerside-242.21870.138-aarch64.tar.gz",
+      "build_number": "242.21870.138"
     }
   },
   "x86_64-darwin": {
@@ -289,10 +289,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "b5eeedf09b62bba538e630e19f93d339639ec2a646da32b027d4bd66b7d54b7d",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1.dmg",
-      "build_number": "242.21829.173"
+      "version": "2024.2.2",
+      "sha256": "35e1a0348353bc8c741c2dea429d0554c7d2a201e9c69b3bfc11c67accab2c52",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.2.dmg",
+      "build_number": "242.22855.75"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -305,10 +305,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "fe47cf2258d935316f5c47fb68dbe68ea612a5b14668d4755c1580d3a32bda5c",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1.dmg",
-      "build_number": "242.21829.112"
+      "version": "2024.2.2",
+      "sha256": "2afdedae414e62077580c88c76093ea608b49aa3e4c9c9f1ec8aef7d467a7285",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2.dmg",
+      "build_number": "242.22855.78"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -321,26 +321,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.2.1.1",
-      "sha256": "44c84b628665b4778ae4981419b796f0eed3942d43a99b2f7692706452aef493",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1.dmg",
-      "build_number": "242.21829.220"
+      "version": "2024.2.2",
+      "sha256": "d788731f83254780e612234265976cbdcbf7bb334aa2bd7c610795d7fb843948",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.2.dmg",
+      "build_number": "242.22855.85"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "3b6884d12979977530b642a473d4337e724340e0a8448b218e98d733fc35a166",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1.dmg",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "993676b837c7c08069120210d64d1bf32f260b40698014f4a4d1bffa763dd830",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2.dmg",
+      "build_number": "242.22855.74"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "f6c1b20855bd49764c7b039407ae8bb8b029a59cd7f280cccdea19309538910f",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1.dmg",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "f2528d8f6f983cbfe16e51221a71009ac3a46e8971259bfeb67471253c0d93f0",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2.dmg",
+      "build_number": "242.22855.74"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -362,18 +362,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "bfc1f6d282ef67b62385f48cc119743de15e2776ec8cbe0cfe938a51b89e54b4",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1.dmg",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "a547dc4beddf883c834eef9fe6594c0a3afe55b58ac3901cd8c3b2fa75663392",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2.dmg",
+      "build_number": "242.22855.92"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "d20348dfa6393719fc193c6f1fae96be3e52cd795f65eda021501267027e6c1d",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1.dmg",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "7389b18bdc27939d5802f79c3acf72e06ac5ca99caed3232fad88191e54fa3db",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2.dmg",
+      "build_number": "242.22855.92"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -386,34 +386,34 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "3bc2e6e43fae8f799c4a5d42a4c33d9ae13039b40e7c28bd010a77c5cb8e421f",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1.dmg",
-      "build_number": "242.21829.150"
+      "version": "2024.2.2",
+      "sha256": "91cd4a4d0f262096992a2e021249d49851fbdc3537c8e5daa323b0ff4c1eb3b3",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2.dmg",
+      "build_number": "242.22855.77"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "80f995b53bf59dce729b8a6b13dff105c205b5f32b7e266135450975ac96ee7c",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.dmg",
-      "build_number": "242.21829.198"
+      "version": "2024.2.1",
+      "sha256": "3bf77bbf2aa459d939567fa34291e30ae91ac9759eb40a229d3bc3ea326b7c5b",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1.dmg",
+      "build_number": "242.21829.233"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "b2fd1750c80d3568906f9f4ab098584be836092bafb97eee3c79acc9a36d626f",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1.dmg",
-      "build_number": "242.21829.149"
+      "version": "2024.2.2",
+      "sha256": "0ed0beb4e4b29f6fcd265b6f9cafa193908b66cd5b38cc1c5d1231ef0894c253",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2.dmg",
+      "build_number": "242.22855.79"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.dmg",
-      "version": "2024.1 EAP",
-      "sha256": "fad7fbf6fec147556b53b75adb02f22df038822f4cb0662dd4748dcc1ffd0969",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101.dmg",
-      "build_number": "241.18775.101"
+      "version": "2024.2 EAP",
+      "sha256": "bcf989440a220fff70600d38333bc99feef0453779e60caae0d05d1168cfffb0",
+      "url": "https://download.jetbrains.com/writerside/writerside-242.21870.138.dmg",
+      "build_number": "242.21870.138"
     }
   },
   "aarch64-darwin": {
@@ -428,10 +428,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "40564665e759ef179dbf542abe8af57bb15f16c8d05d9c18c700ae81755e6516",
-      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.173"
+      "version": "2024.2.2",
+      "sha256": "428d557d4b5eb7687c7c8142b61591ef4fe7825891d91616019292280696180e",
+      "url": "https://download.jetbrains.com/cpp/CLion-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.75"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -444,10 +444,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "d64d0a1c53f06aecc16f24c3203c662576ad89dc5939e5bc94417a2991b23c63",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.112"
+      "version": "2024.2.2",
+      "sha256": "3d153a2813dd5b1527a0e5c429a390cdcb7d921774c369818283a6706bb47375",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.78"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -460,26 +460,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.2.1.1",
-      "sha256": "0ba62dbed71550a9c1e1535f6a1d6dbfe826d0bf1f7da84e40d9dee9b8e358b8",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.1.1-aarch64.dmg",
-      "build_number": "242.21829.220"
+      "version": "2024.2.2",
+      "sha256": "a1adfa54a4055fbd833e6b161c848c64ff1ae13b72356eb8febd1c22ea6a5c45",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.85"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "b898426542106785d79fc1412191895f2096118b61633258b381426f5dbcec11",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "cb71c104ac76d0cba1e44cac61f1d463bb9d62fe139477966407e21bc30d8ea0",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.74"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "2546d5b396aaa2d80626175327b2d6f6f1d4494ececbd115b236b40bbb4aec45",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.142"
+      "version": "2024.2.2",
+      "sha256": "27b777df1b2ba531d68ef30ebaaf11460a8ab055da8afcfb4886fce3d04d0227",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.74"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -501,18 +501,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "479cfd05514df177bca56cf3406a944ef6bbdbdffb78adddec024e7209a7452f",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "b8b65a88ea58106c60e69aed12b675dfc99db62069fa632ad0a63baa33580e7a",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.92"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "0f50296747f198383154747da4dae6f2a6cd6cc51dba077ee5dbceac062e197b",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.153"
+      "version": "2024.2.2",
+      "sha256": "8ac248d41defa9aef0726d42130b66e237758a3f8e4030f2e3b48904b6e903c8",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.92"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -525,34 +525,34 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "feca00900fc89e03c92a12d2643e927daa47eb026db2bf635b058c5e292a45a4",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.150"
+      "version": "2024.2.2",
+      "sha256": "38aabad86bb7357592fdc378e0ee1ff96651dffef09b3f9b29ccf42d183b04ec",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.77"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "1f8e9a3d53eed9a7b292db588d1f75822c363172117c6e69a30fd369907c2bf9",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2-aarch64.dmg",
-      "build_number": "242.21829.198"
+      "version": "2024.2.1",
+      "sha256": "9d3cac1b51163deda1367fee69d9449aa7c2ff3ca8634bb0590fb33f8c9878d6",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.233"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "744e7c654c3c0bafbea85b2fc48a581cd2ad44e2384f481e3183eb835262150a",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.149"
+      "version": "2024.2.2",
+      "sha256": "3aeebdd0832092fbadd0706eb9576cc3df13c1fee2af97971a7f35d28c88b8d7",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.79"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.dmg",
-      "version": "2024.1 EAP",
-      "sha256": "dc1d01915ff31d14828b668b71cfc92529d389af122adca06d785f7cc3a9d784",
-      "url": "https://download.jetbrains.com/writerside/writerside-241.18775.101-aarch64.dmg",
-      "build_number": "241.18775.101"
+      "version": "2024.2 EAP",
+      "sha256": "cb815cfe2fa9fd69675a31cb870ccf5037ac429a954cb950141074668f250014",
+      "url": "https://download.jetbrains.com/writerside/writerside-242.21870.138-aarch64.dmg",
+      "build_number": "242.21870.138"
     }
   }
 }
