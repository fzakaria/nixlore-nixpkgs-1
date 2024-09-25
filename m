From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.2.2 -> 2024.2.3
Date: Wed, 25 Sep 2024 10:06:03 +0000
Message-ID: <344405.patch.445a9ca1cf64@nixpkgs.nixlore.dev>
In-Reply-To: <344405@nixpkgs.nixlore.dev>
References: <344405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344405/commits/445a9ca1cf64989b8724eb3640083b50301d0a17
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.aqua: 2024.2 -> 2024.2.1
jetbrains.goland: 2024.2.2 -> 2024.2.3
jetbrains.idea-community: 2024.2.2 -> 2024.2.3
jetbrains.idea-ultimate: 2024.2.2 -> 2024.2.3
jetbrains.phpstorm: 2024.2.1 -> 2024.2.3
jetbrains.pycharm-community: 2024.2.2 -> 2024.2.3
jetbrains.pycharm-professional: 2024.2.2 -> 2024.2.3
jetbrains.rider: 2024.2.4 -> 2024.2.5
jetbrains.ruby-mine: 2024.2.2 -> 2024.2.3
jetbrains.rust-rover: 2024.2.1 -> 2024.2.2
jetbrains.webstorm: 2024.2.2 -> 2024.2.3
---
 .../editors/jetbrains/bin/versions.json       | 352 +++++++++---------
 1 file changed, 176 insertions(+), 176 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 5f061d2be205..4c89a63a41fa 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -3,10 +3,10 @@
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "63a6357cef1bb3772939abd8d13c05e265b5492643b080dd235d170584e0b636",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.tar.gz",
-      "build_number": "242.20224.331"
+      "version": "2024.2.1",
+      "sha256": "847b7658843dd06b9d6f2689fa4030e54473b6e5e234f23b6e17a6c646fad07c",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1.tar.gz",
+      "build_number": "242.22855.128"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -43,26 +43,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "63314c4b3114e754b35f765a535dc92d7f66f6b3a767bd77aebd65b844add92c",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.2.tar.gz",
-      "build_number": "242.22855.85"
+      "version": "2024.2.3",
+      "sha256": "e42565be2df79b8765b1c4ec5db737a4ab36bdaed418cd3a9e340e2c2d92a561",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.3.tar.gz",
+      "build_number": "242.23339.24"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "b996f6418cd4beb8d77f5f283c0a37108e33b3c822a7d398dfa15b73967595b2",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2.tar.gz",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "2698adf2f0c4239f21b997faf9fc85954fd654a58d52ff630613fed70fb9699d",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.3.tar.gz",
+      "build_number": "242.23339.11"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "4a8b6cee89e1baf9e252803c2e32e39ce923452d31807adfdedd836df7f96ef4",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2.tar.gz",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "579021f82d31dceb0dd8581fe5c12d7481e52c24a10688898ed00af1a0295eb3",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.3.tar.gz",
+      "build_number": "242.23339.11"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,59 +75,59 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "a9df519875815cd05b65324b4f0343584bd88f72df88d82a8dd87fc501b2c001",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1.tar.gz",
-      "build_number": "242.21829.154",
+      "version": "2024.2.3",
+      "sha256": "8b3b1ba19c4d5f0cc1d6775bff58d38313414eae75976ca99915102c02368eea",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.3.tar.gz",
+      "build_number": "242.23339.16",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "4f30b1f877a5909dcd181e95305ec43d17c36743583d7dcf0180e700d44a3407",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2.tar.gz",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "448f6c48a51bb419c68c763b0e4eefc0449ad7bbad534de3f93b2f1a40308833",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.3.tar.gz",
+      "build_number": "242.23339.19"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "06b2da14816eff2d3c090f6177ee300e5149ff537f2f0f5ff12b3f762aa191cf",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2.tar.gz",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "837876f0d4db2d6fc0c319e88fa6e24fbe81b80809d529d600ef86a524aa8312",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.3.tar.gz",
+      "build_number": "242.23339.19"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "b6462b294e23b46cc946f46c01759c709ca7a41c367fa87206f7992d45142602",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4.tar.gz",
-      "build_number": "242.21829.210"
+      "version": "2024.2.5",
+      "sha256": "7c8b3fc459f0a6314ebf2b7da0a202cb0cbbc7df432fa047673f34fbad9f9dfe",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.5.tar.gz",
+      "build_number": "242.22855.90"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "649031bb8d51576a9bf082db466025e59871c7f87c001eefea520db3a875ba67",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2.tar.gz",
-      "build_number": "242.22855.77"
+      "version": "2024.2.3",
+      "sha256": "54991cb37fd6495ad52a1b2b6bc1d6d7ab4fff20a1bd393cab72ac57ca4e31a5",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.3.tar.gz",
+      "build_number": "242.23339.18"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "0ddc51d8585a4a64fc882043b8367caaabc86c688cf6e0880002de0892905f47",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1.tar.gz",
-      "build_number": "242.21829.233"
+      "version": "2024.2.2",
+      "sha256": "ac2046c415906ba8f802a0b94119ff899efde41547a9fdd63b3c5e46bf9d42d1",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.2.tar.gz",
+      "build_number": "242.22855.126"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "c7bb12ff65a27dc76b81293e0e61b846b2ce9328bfeb8d75fe50ccf564e81078",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2.tar.gz",
-      "build_number": "242.22855.79"
+      "version": "2024.2.3",
+      "sha256": "b3c861e440a6747b87e329009910858a2a21661dd09e53b1b2b5d835b3bb76b6",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.3.tar.gz",
+      "build_number": "242.23339.15"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -142,10 +142,10 @@
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "5a28826c97c2c09988d57eefe1e2c1b0cdb746399844a7a207d289c2c4d4922e",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.331"
+      "version": "2024.2.1",
+      "sha256": "8136b8a13edc9d7cf35eb0bbac685e74a76b52b0f15541f0289ed0968b316c2c",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.22855.128"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -182,26 +182,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "e8057ccf02fa369daa40e2ee7053cd8eb39f2bfd9405e7efdb0b5712b8c80cc4",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.85"
+      "version": "2024.2.3",
+      "sha256": "f2d858aa433b452d2158eb4f2a0f7946b0be2568500f241e7a6b2575c22ba204",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.24"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "53bc06be660138e2192d94383badd3cee743576970afe3b87402c453fa71ac35",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "97d5b585b9c7d5465ef7a0e99a41c35c405a7658fe61ece64be84c6ed6e45e4c",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.11"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "3e5c44a444ec397298d6eeb8a7b6401c630999b636aecbaee1134f3f05aed06a",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "c6bf5a8183fb1c3422dec061e5198fa18bb6edaf2c64724efecf77fddaf747e1",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.11"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,59 +214,59 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "c360347841f3631e09b91a99e73433525508ef2b9ebac10ae6f0a518335a815e",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.154",
+      "version": "2024.2.3",
+      "sha256": "25fbd433eb53904efba7c05ad0a28cbd7a9e7c8e08cbf8aa81913cd8ca4db1cf",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.16",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "4d5d7b9e075c92b12c570a16c933f10455c666bc2f9b05dfdcd5b1a0df6b8f61",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "fd398923379f340d9454e00a23dabc141af1120c5a294a8fd899c2f542b00a57",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.19"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "288ae2742286c6235c6db4c6b1e17df629b1135428b07ee4de152877427657fb",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "2f15216657b1b7b3083aaded473b992e22fbe38704e0ebe8057aecc7ef37d78b",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.19"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.2.4",
-      "sha256": "7f48d11f6ce272d703d2fecd4b3122bc2538603757485017c0ac7f4014843f38",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4-aarch64.tar.gz",
-      "build_number": "242.21829.210"
+      "version": "2024.2.5",
+      "sha256": "1a3a4cfe64525b3d744fe82378fd86d84ac87b66a69a37f930ae05bdaaecb010",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.5-aarch64.tar.gz",
+      "build_number": "242.22855.90"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "6ca2c822bdcad8e039d59f1a0e376e4bba6b8d6a5c1caf73068c25c439bf420d",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.77"
+      "version": "2024.2.3",
+      "sha256": "2be5fa28bd5313b9a043818207b9f76f3f38513ec400dfd76b01b543ff8013cf",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.18"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "a83845ff6a2ca43d0d7a2d386f6a5b1359a021bd05055334bcef804afc1a0ea8",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.21829.233"
+      "version": "2024.2.2",
+      "sha256": "7d3dc3d35f56f5948c294742a06a8e1cc7fc55dae7455b5bb8f99eb244ab7a20",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.22855.126"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2.2",
-      "sha256": "6a515ada0410bf94ffed892863b0156acb41c170f78041a12bdd891cad9ea782",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2-aarch64.tar.gz",
-      "build_number": "242.22855.79"
+      "version": "2024.2.3",
+      "sha256": "c57647c5c77770f76468a2aacb62655e27f6590b48967d5eafd37e468bd25437",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.3-aarch64.tar.gz",
+      "build_number": "242.23339.15"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -281,10 +281,10 @@
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "0ea9875335a53d60722f91a7059847d1da857788fe3362685bf1e66dfe9aafed",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.dmg",
-      "build_number": "242.20224.331"
+      "version": "2024.2.1",
+      "sha256": "e65135897e988eb01e2f78e18a92953f592ac0de07c6626780fab544affcd64e",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1.dmg",
+      "build_number": "242.22855.128"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -321,26 +321,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "d788731f83254780e612234265976cbdcbf7bb334aa2bd7c610795d7fb843948",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.2.dmg",
-      "build_number": "242.22855.85"
+      "version": "2024.2.3",
+      "sha256": "e9cedcee2365db7eeeded75fafab8f25931819dc5ae111195e040354b3cc07f9",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.3.dmg",
+      "build_number": "242.23339.24"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "993676b837c7c08069120210d64d1bf32f260b40698014f4a4d1bffa763dd830",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2.dmg",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "015db6b1a9b57b55db005d6eff8752e4155d52841f03dbd679e204d8ae9289e9",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.3.dmg",
+      "build_number": "242.23339.11"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "f2528d8f6f983cbfe16e51221a71009ac3a46e8971259bfeb67471253c0d93f0",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2.dmg",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "bc47dc27e81f0fd15a9b62132912e68051b5b9f31bef6faadfcf27a48db8ffa7",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.3.dmg",
+      "build_number": "242.23339.11"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,59 +353,59 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "19c03065045eb8acfd1a2aad24de23a057f630e75761edf71927a31c0c942873",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1.dmg",
-      "build_number": "242.21829.154",
+      "version": "2024.2.3",
+      "sha256": "e4824a57ba7bff5806c11c1eabe6f3615a4ae082cd83549631823fec0ca03b2f",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.3.dmg",
+      "build_number": "242.23339.16",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "a547dc4beddf883c834eef9fe6594c0a3afe55b58ac3901cd8c3b2fa75663392",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2.dmg",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "8750abd7c24b26d8e226a1ba20f69174173e7e76cb6198c1ccc89117201417d5",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.3.dmg",
+      "build_number": "242.23339.19"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "7389b18bdc27939d5802f79c3acf72e06ac5ca99caed3232fad88191e54fa3db",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2.dmg",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "a6252501f10a73151cba714080e7bb54197469de1be83b217b3479d5d0b7bc33",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.3.dmg",
+      "build_number": "242.23339.19"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.2.4",
-      "sha256": "cb15c63682da744c78d65584c74817487c9b6d0e20311715392460263ff51f8b",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4.dmg",
-      "build_number": "242.21829.210"
+      "version": "2024.2.5",
+      "sha256": "0161a1eb2d1e99ed88bebf26e7d1646434924a0878ab4c8e5ec1fc34b0998a5e",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.5.dmg",
+      "build_number": "242.22855.90"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "91cd4a4d0f262096992a2e021249d49851fbdc3537c8e5daa323b0ff4c1eb3b3",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2.dmg",
-      "build_number": "242.22855.77"
+      "version": "2024.2.3",
+      "sha256": "abb6c51d39c3132f60f0f5d8fd5038f908247c0c029b34ef63821ef2fc79b7fa",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.3.dmg",
+      "build_number": "242.23339.18"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "3bf77bbf2aa459d939567fa34291e30ae91ac9759eb40a229d3bc3ea326b7c5b",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1.dmg",
-      "build_number": "242.21829.233"
+      "version": "2024.2.2",
+      "sha256": "b9c3959e7680c4b3ae341688597ac70606cb2179272440d9ee31d06633665fe2",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.2.dmg",
+      "build_number": "242.22855.126"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.2.2",
-      "sha256": "0ed0beb4e4b29f6fcd265b6f9cafa193908b66cd5b38cc1c5d1231ef0894c253",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2.dmg",
-      "build_number": "242.22855.79"
+      "version": "2024.2.3",
+      "sha256": "f092871d04fbd5c8cfd8fac7c47d84453c7134ffb937137a7d4b916c10ba5ece",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.3.dmg",
+      "build_number": "242.23339.15"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -420,10 +420,10 @@
     "aqua": {
       "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "2da73b2896cf8c7114291f7ab64730d494ed1adca83542b56702a6fb2fcaa92d",
-      "url": "https://download.jetbrains.com/aqua/aqua-2024.2-aarch64.dmg",
-      "build_number": "242.20224.331"
+      "version": "2024.2.1",
+      "sha256": "f91c189a05b98e0e0ad0ddc9d08345e80b5cd6b784689b8e75bcbc74cc61d1ff",
+      "url": "https://download.jetbrains.com/aqua/aqua-2024.2.1-aarch64.dmg",
+      "build_number": "242.22855.128"
     },
     "clion": {
       "update-channel": "CLion RELEASE",
@@ -460,26 +460,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "a1adfa54a4055fbd833e6b161c848c64ff1ae13b72356eb8febd1c22ea6a5c45",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.85"
+      "version": "2024.2.3",
+      "sha256": "dd664944c119f01e81e9a864187510813521b1c2afab39ed57332b29cff9da61",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.24"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "cb71c104ac76d0cba1e44cac61f1d463bb9d62fe139477966407e21bc30d8ea0",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "67f71e9f2fd1401c46794e12cd660906fc4e667d68454f36807923dc5e5ffd42",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.11"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "27b777df1b2ba531d68ef30ebaaf11460a8ab055da8afcfb4886fce3d04d0227",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.74"
+      "version": "2024.2.3",
+      "sha256": "985a90d418ecef8758b466a245c3170df95dd2024922fcf9195be74465d77fe4",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.11"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,59 +492,59 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "84ce46f11f5748dac2fe2a209d3b97984546e38cc39799838eeab681301306cc",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.154",
+      "version": "2024.2.3",
+      "sha256": "9e406b15359c5ccc0f49cd66be0142fbe1a77dc979052943b2f54f1502acce5c",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.16",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "b8b65a88ea58106c60e69aed12b675dfc99db62069fa632ad0a63baa33580e7a",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "ac8c4fe330ef670f7f6dde424b4c2218a1cdb8eb58773ce73510829e99d259df",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.19"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "8ac248d41defa9aef0726d42130b66e237758a3f8e4030f2e3b48904b6e903c8",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.92"
+      "version": "2024.2.3",
+      "sha256": "c7550781611e6a9701295f76fd9e9572b767b6969dd28f52d872a1a1bccf3a7f",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.19"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.2.4",
-      "sha256": "d240c6e018c63f154e7575ca759ce338995068696bfb20d70b46860acbb8edab",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.4-aarch64.dmg",
-      "build_number": "242.21829.210"
+      "version": "2024.2.5",
+      "sha256": "bd89a85ccfbb019916fb4536d84a61b8013fcf67e12e13fd2855e27165a3b1d8",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.5-aarch64.dmg",
+      "build_number": "242.22855.90"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "38aabad86bb7357592fdc378e0ee1ff96651dffef09b3f9b29ccf42d183b04ec",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.77"
+      "version": "2024.2.3",
+      "sha256": "79ac4f9fb54f7049c2bb5ab3ec78280fe4991e3aaa4cc608cb06ce980c76a05a",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.18"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "9d3cac1b51163deda1367fee69d9449aa7c2ff3ca8634bb0590fb33f8c9878d6",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.1-aarch64.dmg",
-      "build_number": "242.21829.233"
+      "version": "2024.2.2",
+      "sha256": "9f04b137505dea34f71c8d37a9598fdc2f688dd1482dec2f554a5068a857b94a",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2024.2.2-aarch64.dmg",
+      "build_number": "242.22855.126"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.2.2",
-      "sha256": "3aeebdd0832092fbadd0706eb9576cc3df13c1fee2af97971a7f35d28c88b8d7",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.2-aarch64.dmg",
-      "build_number": "242.22855.79"
+      "version": "2024.2.3",
+      "sha256": "581f60423d4d89275efe5c6744c7a72ebcda50edbac5ed9c876f7d7c18bc41a4",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.3-aarch64.dmg",
+      "build_number": "242.23339.15"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
