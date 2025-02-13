From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.3.2.2 -> 2024.3.5
Date: Thu, 13 Feb 2025 08:35:33 +0000
Message-ID: <381679.patch.8fca4ed5494a@nixpkgs.nixlore.dev>
In-Reply-To: <381679@nixpkgs.nixlore.dev>
References: <381679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381679/commits/8fca4ed5494ab3cedeb094162784c266b63c335a
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.datagrip: 2024.3.3 -> 2024.3.4
jetbrains.idea-community: 2024.3.2.2 -> 2024.3.3
jetbrains.idea-ultimate: 2024.3.2.2 -> 2024.3.3
jetbrains.rider: 2024.3.4 -> 2024.3.5
---
 .../editors/jetbrains/bin/versions.json       | 128 +++++++++---------
 1 file changed, 64 insertions(+), 64 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 5cf8080d0466..51e4099bd929 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -19,10 +19,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "84158baba8040ea4a6fac4663b9205c410ff7f04d803c2af1e9b4746a6270445",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.3.tar.gz",
-      "build_number": "243.23654.19"
+      "version": "2024.3.4",
+      "sha256": "34f20d0aba3b0ecbad39cf2c8fdf326ff8d4abb6202d9cff60a2622cf8b241a2",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4.tar.gz",
+      "build_number": "243.23654.183"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -51,18 +51,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.3.2.2",
-      "sha256": "d73fd631943c300d55729bd33e06e193751478a83477153807cfa941e4bf12e5",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2.2.tar.gz",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "ae3c45fe515fef672f52ce5c4701bc40a5f82cb94f21fed2c6e66c22e3dc91db",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3.tar.gz",
+      "build_number": "243.24978.46"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.3.2.2",
-      "sha256": "7094daa174aa74c163ecbc3958405c99b209333ca23e5accd02ed8100c015e38",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2.2.tar.gz",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "9860a8d2a15c1033a8fcac9ffdabd797403318b516b63fdee474fa82ff0d738d",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3.tar.gz",
+      "build_number": "243.24978.46"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -100,10 +100,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "8f63b8ae5be2834212b629a0d3f7d8a17c03154f069920dab8e24f61dbe5a4a5",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.4.tar.gz",
-      "build_number": "243.23654.126"
+      "version": "2024.3.5",
+      "sha256": "f2a78ee6d23eb580bc73f6005f9a069f2785786e0b39c88108d882ab9c9b925f",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5.tar.gz",
+      "build_number": "243.24978.27"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -158,10 +158,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2024.3.3",
-      "sha256": "b6413cb0855f1beb64b7095f2e21c856e367319440f11ffad787ae88bc80af66",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.3-aarch64.tar.gz",
-      "build_number": "243.23654.19"
+      "version": "2024.3.4",
+      "sha256": "d5ec9d34302baf51efc2450d23efd5ed2384bf9c649900fca56746d89ecf5038",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4-aarch64.tar.gz",
+      "build_number": "243.23654.183"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -190,18 +190,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.3.2.2",
-      "sha256": "ffdf4a5bdf8ba88c7afdbcd777aee7ce4113af016f0a671fa8a7fe6703734c7f",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2.2-aarch64.tar.gz",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "9ce7e15135e97e92601654f456a6211127c165b35f62784886c4ec3b466af8f9",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3-aarch64.tar.gz",
+      "build_number": "243.24978.46"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.3.2.2",
-      "sha256": "1e279d974b0134bdfc2cfb2ab8f46576c3372e5fa868e5c6a6e40916b9144f6c",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2.2-aarch64.tar.gz",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "e730c61185146c8afc181d058873932dd1ea7ef528d3dc3eaba2d3c4337b6b3b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3-aarch64.tar.gz",
+      "build_number": "243.24978.46"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -239,10 +239,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.3.4",
-      "sha256": "11107efdd6d15965817709d283362f0b0c522ffdc4f8175e85180bf9b0451443",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.4-aarch64.tar.gz",
-      "build_number": "243.23654.126"
+      "version": "2024.3.5",
+      "sha256": "572be78c88f925d35ec4521f1459780774c523c59a6257db2be4a465abb4088e",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5-aarch64.tar.gz",
+      "build_number": "243.24978.27"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -297,10 +297,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2024.3.3",
-      "sha256": "e266609ab3555bbf213edd35f9c0b032dd4c27012334066212b391a5bc972ca4",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.3.dmg",
-      "build_number": "243.23654.19"
+      "version": "2024.3.4",
+      "sha256": "d56e34743ceaa76ee1fb5fa7a9da383dee83789dbab356c6267c912983b57029",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4.dmg",
+      "build_number": "243.23654.183"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -329,18 +329,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.3.2.2",
-      "sha256": "7a537dc57f88657bda1efc1d9c0ad86b3defa2c232b0cf678779ac6fcf90efa7",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2.2.dmg",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "f5c94cc249e231464e0ad9497e2638d758ed16c6d260bac838cef771d244ea58",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3.dmg",
+      "build_number": "243.24978.46"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.3.2.2",
-      "sha256": "acedea9b54e3de575aa7679d478731d681d99b6b448230cf0c99e0b7c0cc8754",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2.2.dmg",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "c48b52537f23c3fe9647406beee4e2c7af2fcd39008d69beef0627b7d4b63c38",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3.dmg",
+      "build_number": "243.24978.46"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -378,10 +378,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.3.4",
-      "sha256": "7a8be161e0574cbe699b82f5bf0bd74de8d13b9ff8851f620f90c4c301469680",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.4.dmg",
-      "build_number": "243.23654.126"
+      "version": "2024.3.5",
+      "sha256": "1ae18866cb007a1133aba937f1c46a98de7e3f881a23da3b6ad736a38e3500f7",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5.dmg",
+      "build_number": "243.24978.27"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -436,10 +436,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2024.3.3",
-      "sha256": "56a31779b85e53da711a47bf3a6b801e7dd7565057f5feceb67fa456350f7830",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.3-aarch64.dmg",
-      "build_number": "243.23654.19"
+      "version": "2024.3.4",
+      "sha256": "d968a1fcb1f34b59ce06103e05b20a582346e5cc81c3cf3f799dfc8940e7d79b",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2024.3.4-aarch64.dmg",
+      "build_number": "243.23654.183"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -468,18 +468,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.3.2.2",
-      "sha256": "8a0435dabe4ff169430b46d119afcaa053b8d7d8d5d6a666e56292f6d470a2c7",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.2.2-aarch64.dmg",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "02c436d5cbccee9ac9f2aa50f8254d9352b971296322a3b8efbcb990298b98d0",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.3.3-aarch64.dmg",
+      "build_number": "243.24978.46"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.3.2.2",
-      "sha256": "da5e9c6ea95d1709e1602efeb5736d8daf2c5d108c9e04e544eb30bd6c2dac11",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.2.2-aarch64.dmg",
-      "build_number": "243.23654.189"
+      "version": "2024.3.3",
+      "sha256": "d20b880918218b5dd75812a34817d4016f1109a23977f1de8aaf1fbad89ad06e",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.3.3-aarch64.dmg",
+      "build_number": "243.24978.46"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -517,10 +517,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.3.4",
-      "sha256": "6d0439fb5ce9364ceab5b839aafd1f904ccda99483b4e8f3d41ffbcb8469afe7",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.4-aarch64.dmg",
-      "build_number": "243.23654.126"
+      "version": "2024.3.5",
+      "sha256": "e0b1a2b44c9943b2fa00536ee9f311c5738d711dad60bba6b779dc75fb3d8113",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.3.5-aarch64.dmg",
+      "build_number": "243.24978.27"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
