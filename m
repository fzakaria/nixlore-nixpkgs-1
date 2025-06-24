From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2025.1.2 -> 2025.1.3
Date: Tue, 24 Jun 2025 06:21:01 +0000
Message-ID: <419462.patch.952e89872fa4@nixpkgs.nixlore.dev>
In-Reply-To: <419462@nixpkgs.nixlore.dev>
References: <419462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419462/commits/952e89872fa4f90b20f0e7016c69d8132308fecb
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2025.1.2 -> 2025.1.3
jetbrains.goland: 2025.1.2 -> 2025.1.3
jetbrains.idea-community: 2025.1.2 -> 2025.1.3
jetbrains.idea-ultimate: 2025.1.2 -> 2025.1.3
jetbrains.rider: 2025.1.2 -> 2025.1.3
jetbrains.ruby-mine: 2025.1.2 -> 2025.1.3
jetbrains.webstorm: 2025.1.2 -> 2025.1.3
---
 .../editors/jetbrains/bin/versions.json       | 224 +++++++++---------
 1 file changed, 112 insertions(+), 112 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index ef2b8e40fb32..b36067d7ee5c 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,10 +11,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "3bdd0cd731bcdcd15de7ebee3ec36a13b82b72f68a77f6e6e780e36d88acd51e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.2.tar.gz",
-      "build_number": "251.26094.123"
+      "version": "2025.1.3",
+      "sha256": "4025fa892f214d4d55d658cb7390d1538d127286ec5aca1311fe9c5470336b45",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.3.tar.gz",
+      "build_number": "251.26927.39"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -43,26 +43,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "18d4465e8c50911d8f4ecd7ba75ee1aa14cf3d05eb4df39790729cf67bf2a638",
-      "url": "https://download.jetbrains.com/go/goland-2025.1.2.tar.gz",
-      "build_number": "251.26094.127"
+      "version": "2025.1.3",
+      "sha256": "9dec99e036251696ded89abcb11a67a9f3869fc2bdad4ba0cc1297ca9ae4ebea",
+      "url": "https://download.jetbrains.com/go/goland-2025.1.3.tar.gz",
+      "build_number": "251.26927.50"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "70dc870bd31fda67de30d3a132cfed543d5e67c15c7db52f6f4c4691a044930a",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.2.tar.gz",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "f9f794a23cc623425bfef201c0a674c56090a24215fe71ebfaf6ba27226990c5",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.3.tar.gz",
+      "build_number": "251.26927.53"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "1e675bda1314ae914b64b31a22309ba2eba6f35e6659e53d4b291e73c2fb856b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.2.tar.gz",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "d9437e08f57cf6c3b695c2a5dc728b059c8e1523e056e21a101149440ea6dec2",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.3.tar.gz",
+      "build_number": "251.26927.53"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -100,18 +100,18 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "cdf8a824c7daa3247b09d76a29acb31cfa623b90643d3d2a814982cb0a32879d",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.2.tar.gz",
-      "build_number": "251.25410.119"
+      "version": "2025.1.3",
+      "sha256": "7fce2077fbd3cb4c80e56af4607c2450db81a727b93cc41e155b3ab3779d7b90",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.3.tar.gz",
+      "build_number": "251.26094.147"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "2d4127e0284a262acb015c9d4247b654592e045b61664043a4de56029b45174f",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.2.tar.gz",
-      "build_number": "251.26094.122"
+      "version": "2025.1.3",
+      "sha256": "9b640bf12efbfc1e6a97c7b749f85154ab64493ae5a51e195c8adca3e07507d9",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.3.tar.gz",
+      "build_number": "251.26927.47"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -124,10 +124,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "055510371e3c6a8d9fbfcd352645d847d2c092309c4746222babe4af240c2eac",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.2.tar.gz",
-      "build_number": "251.26094.131"
+      "version": "2025.1.3",
+      "sha256": "dfb8836c7d09d61abdd57c85caf042b8c5e21bf730711b492d4932e6e55ec702",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.3.tar.gz",
+      "build_number": "251.26927.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,10 +150,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "911568cef55f23b134a4c316b5436214c2b51638c14a3b243785e19e354c2d4c",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.26094.123"
+      "version": "2025.1.3",
+      "sha256": "62be26d09b1a7182a61aec032963b6264311cccd198cbb91121ca486c03639d3",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.3-aarch64.tar.gz",
+      "build_number": "251.26927.39"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -182,26 +182,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "71f8c4addac839823b9875e6f01f8ab98d7cf77ab9acf03c09e057cc5d030757",
-      "url": "https://download.jetbrains.com/go/goland-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.26094.127"
+      "version": "2025.1.3",
+      "sha256": "6fdf298537395555f70ad34661e0c170564f5a3d2b395978749388be983e33fd",
+      "url": "https://download.jetbrains.com/go/goland-2025.1.3-aarch64.tar.gz",
+      "build_number": "251.26927.50"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "d98c8d7bdc3e274d278b81ba2b6c1baa38f67be9407b4bfd3bad3413c6f128f1",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "7a6d75ba101304fb2b416ae4ba6e04373a9c1c1a9419d2fff2dfb86d761d27fb",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.3-aarch64.tar.gz",
+      "build_number": "251.26927.53"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "0f982a4f4424bde5a33206c20df053a7afe174fe9d590943665504814a273c9d",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "9586bd9c60da153634c8d66340959730cc80d3868e3b3d70472c07650dffefe4",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.3-aarch64.tar.gz",
+      "build_number": "251.26927.53"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -239,18 +239,18 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "c1ad139252fd3158aa86e9ac4532db5d9dd653807fc9f1dc4458170f3f1c3de6",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.25410.119"
+      "version": "2025.1.3",
+      "sha256": "ed6a185bf4768509febf4664e8577b518ce23f974a6b6d5a183d546d3da2d1a5",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.3-aarch64.tar.gz",
+      "build_number": "251.26094.147"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "13ed96cc82771ec49ce8e9f72179ac12829f4bc2ffae6a9ab553708aec47d4a9",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.26094.122"
+      "version": "2025.1.3",
+      "sha256": "718f5a921d3659e8ebf903af50299c11a87acf1aa86ac213985c82e6226e48c5",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.3-aarch64.tar.gz",
+      "build_number": "251.26927.47"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -263,10 +263,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "c182bcd17ff4d0188c0e024952677dd21415456a421c5c1aaa356870f2efa009",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.26094.131"
+      "version": "2025.1.3",
+      "sha256": "9f8f85426f23fc0f3ae9143f46cfaf2aae5c6766d51e3c853cf735db2e0339f8",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.3-aarch64.tar.gz",
+      "build_number": "251.26927.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,10 +289,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "f7dde8532ba52d4cfaab37828ba52fa2e159d82baf1fa555c1a0e65bb1186a86",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.2.dmg",
-      "build_number": "251.26094.123"
+      "version": "2025.1.3",
+      "sha256": "8144071d2c4485b5fd2447a00be3577533a7bc5c510b4b4fdd5db68bb93607a1",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.3.dmg",
+      "build_number": "251.26927.39"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -321,26 +321,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "6d3c732fb3aadc7dad9bb6dafd294be04c82a4dd994223e4982b77213bf9a4b6",
-      "url": "https://download.jetbrains.com/go/goland-2025.1.2.dmg",
-      "build_number": "251.26094.127"
+      "version": "2025.1.3",
+      "sha256": "daeab59912d6530605ac89b18d4cc462f273793153b557e4a06392bcc31de015",
+      "url": "https://download.jetbrains.com/go/goland-2025.1.3.dmg",
+      "build_number": "251.26927.50"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "c64c7ff7fe2e73d7552f1727d912bb5f901d040c7269b4292f94190475580c2b",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.2.dmg",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "1e640fc2bf96667240389e02e116e3a97c5c6d96060c4656a46bcda7b8440d0f",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.3.dmg",
+      "build_number": "251.26927.53"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "bacfa3bcf48d57d8e8ca8d352895025ffc42ce395b9b0074b3b566dc217324c9",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.2.dmg",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "136a3114a3e33e18ad16226ba3b743f8139e113977b43242a0e127aaaa85786f",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.3.dmg",
+      "build_number": "251.26927.53"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -378,18 +378,18 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "23f3479d1cff5ee1726726bea866ff755b08930e9da43b7ad250e6cb620c1dcf",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.2.dmg",
-      "build_number": "251.25410.119"
+      "version": "2025.1.3",
+      "sha256": "9b645982d017d896c46f9cd794807355c1fce90702ed561c121428edc1ec9e09",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.3.dmg",
+      "build_number": "251.26094.147"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "059d3d4c089b9277089bd7d64b8f6eedcf039fe791cddc694af434a1c5ad88c8",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.2.dmg",
-      "build_number": "251.26094.122"
+      "version": "2025.1.3",
+      "sha256": "e0487e51ce73cc6f24c77cde6c5ab5104f6528b3c14b90488fae1845023b822f",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.3.dmg",
+      "build_number": "251.26927.47"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -402,10 +402,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "c33853a8d8a2dd47ce3a795202e2d802a9f1888b2c998c91cdfc9bc66f9bb19a",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.2.dmg",
-      "build_number": "251.26094.131"
+      "version": "2025.1.3",
+      "sha256": "1e403680ee7eb9e4aa5c35d3138b0a95477b180e839b501e8b4b8a88878335cb",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.3.dmg",
+      "build_number": "251.26927.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,10 +428,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "9a47d3d86f2465f4b741408ad3a792d63a4dff486a05103825e479dae4d63932",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.2-aarch64.dmg",
-      "build_number": "251.26094.123"
+      "version": "2025.1.3",
+      "sha256": "b415b03f8099cb4bcfd443562f9a88aecbe641ba387586d437031b5d2dc2726d",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.1.3-aarch64.dmg",
+      "build_number": "251.26927.39"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -460,26 +460,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "a30940d1b2659487ababc3a9ad8e4770236e90ad6c732cb1fd0c24690829a0ce",
-      "url": "https://download.jetbrains.com/go/goland-2025.1.2-aarch64.dmg",
-      "build_number": "251.26094.127"
+      "version": "2025.1.3",
+      "sha256": "f58070d3e49b61dccd8ce218f41558ad9904620860f58aa60fb4b683efed7aa9",
+      "url": "https://download.jetbrains.com/go/goland-2025.1.3-aarch64.dmg",
+      "build_number": "251.26927.50"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "61a64b8abf0b350cb14f963975fc87ec574bc4b50ae7944980c43c816ffad5a8",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.2-aarch64.dmg",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "d912ba961141b315881c16805dd6684d1f0bae321c5baf84d851bdd80d7e9e87",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.3-aarch64.dmg",
+      "build_number": "251.26927.53"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "1c1afc32c8edcf1d2057a505f7f0b0dd1f1a20a6859172c1dd6a91a311a3167b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.2-aarch64.dmg",
-      "build_number": "251.26094.121"
+      "version": "2025.1.3",
+      "sha256": "88cb043b43d6da25269abae0fec2b41705b5ef72501f384ef4084091e461a1e8",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.3-aarch64.dmg",
+      "build_number": "251.26927.53"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -517,18 +517,18 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "ab6645bba503f0a9d67b2838d1dd88a81ad81dd34e6015ccaea30400c35659e4",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.2-aarch64.dmg",
-      "build_number": "251.25410.119"
+      "version": "2025.1.3",
+      "sha256": "04b5d3cd99bb3f04fb75ba115d7523db283a70a0410c9274a88ec888a62d8ca3",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.3-aarch64.dmg",
+      "build_number": "251.26094.147"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "1da265fa947d5d1cf3075495414b9e65ec519a5bd9bee5ca2fa7df67bafdc352",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.2-aarch64.dmg",
-      "build_number": "251.26094.122"
+      "version": "2025.1.3",
+      "sha256": "06e9d70dd8f885526ff778df9c611e1e3b334a7cf313f769c7544936462056d1",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.3-aarch64.dmg",
+      "build_number": "251.26927.47"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -541,10 +541,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "298d53fcd1a979e6910f97d9a29ac9bc0ed12386838a93a6d279bb415cf4708f",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.2-aarch64.dmg",
-      "build_number": "251.26094.131"
+      "version": "2025.1.3",
+      "sha256": "2d65e2f9737fa436ad099b1d7a0034fe1143521df45ea785e7162d504175b4e9",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.3-aarch64.dmg",
+      "build_number": "251.26927.40"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
