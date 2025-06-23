From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains.{idea,pycharm}-community-src: 2025.1.1.1 -> 2025.1.2
Date: Mon, 23 Jun 2025 14:38:27 +0000
Message-ID: <419284.patch.11bb423de28b@nixpkgs.nixlore.dev>
In-Reply-To: <419284@nixpkgs.nixlore.dev>
References: <419284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419284/commits/11bb423de28bbd3ea00f3bc904e820559c11461d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/source/build.nix        |   4 +-
 .../source/idea_maven_artefacts.json          | 370 +++++++++---------
 .../editors/jetbrains/source/ides.json        |  16 +-
 .../source/pycharm_maven_artefacts.json       | 370 +++++++++---------
 4 files changed, 380 insertions(+), 380 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 052f7285f3c3..a7bfebf38d5a 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -233,8 +233,8 @@ let
   };
 
   brokenPlugins = fetchurl {
-    url = "https://web.archive.org/web/20250509141038/https://downloads.marketplace.jetbrains.com/files/brokenPlugins.json";
-    hash = "sha256-FzYANZSTasCdVEu9jLF1+2PEH8SadUddaIaec5vhKH8=";
+    url = "https://web.archive.org/web/20250623135654/https://downloads.marketplace.jetbrains.com/files/brokenPlugins.json";
+    hash = "sha256-633yCFPN9A/Ndw669BPf2T7TwQY/fuZ1fgCZM4JyLwk=";
   };
 
 in
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
index 466d1b0f4ba2..1b8b5de1dab3 100644
--- a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
+++ b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
@@ -210,64 +210,64 @@
         "path": "com/android/tools/build/aapt2-proto/8.1.0-10154469/aapt2-proto-8.1.0-10154469.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.16/gec-spell-engine-local-jvm-0.4.16.jar",
-        "hash": "ddb7e0eaddaddfb9ee27bb723614364818898a242189f36cfca7f8031a6ae383",
-        "path": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.16/gec-spell-engine-local-jvm-0.4.16.jar"
+        "url": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.27/gec-spell-engine-local-jvm-0.4.27.jar",
+        "hash": "5afb49160308763120d7d69ad66968b525f7139de40c9c8c4b3983e49939c4c3",
+        "path": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.27/gec-spell-engine-local-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-gec-jvm/0.4.16/model-gec-jvm-0.4.16.jar",
-        "hash": "554347aa33621257891e492a2e315c9e93a6d0ac57a3b7e5bb9f8d35bc071da5",
-        "path": "ai/grazie/model/model-gec-jvm/0.4.16/model-gec-jvm-0.4.16.jar"
+        "url": "ai/grazie/model/model-gec-jvm/0.4.27/model-gec-jvm-0.4.27.jar",
+        "hash": "711b5c3c015a1d5760ace8e44aa35610648f0f4cc469484d0e2dac46c9c3339a",
+        "path": "ai/grazie/model/model-gec-jvm/0.4.27/model-gec-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar",
         "hash": "d1c17c4dbb3f5f43b6e3cfc30a319d1a050aa5425ab0ce27b802b90f114a649e",
-        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar",
-        "hash": "add762a914bd20ca21ea25b43f24627f902b687514ddce9ba28916bb20e8066e",
-        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar",
+        "hash": "703261cf5ea3a608af65419ee625f4b0dcc7367655de950b0f7278443ce1386e",
+        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar",
         "hash": "79a42758913de07c1ebeb851a4a70236309ea12dcb64d1db7ea007618593470f",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.16/nlp-phonetics-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.27/nlp-phonetics-jvm-0.4.27.jar",
         "hash": "35479690a543b83528932122a18a476902673caa591bbeb580564eb09fbfdf62",
-        "path": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.16/nlp-phonetics-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.27/nlp-phonetics-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar",
-        "hash": "fcc839a317aba9e165c4d061e0f266dcebf32c7ceee9cb5571144cd1db60d63d",
-        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar",
+        "hash": "cfb08ff4be1b3782feaa73c01b34c8f8fa08ed13a4243b9c7fb5aa7bffc31ff7",
+        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar"
     },
     {
         "url": "com/android/tools/analytics-library/testing/31.5.0-alpha08/testing-31.5.0-alpha08.jar",
@@ -684,6 +684,11 @@
         "hash": "fbbf174a4e78aa5be1f1b7db73edc5c0a6a2e59e1562263e2c3a2e510fa1ba45",
         "path": "io/github/z4kn4fein/semver-jvm/2.0.0/semver-jvm-2.0.0.jar"
     },
+    {
+        "url": "io/ktor/ktor-utils-jvm/3.0.3/ktor-utils-jvm-3.0.3.jar",
+        "hash": "4948ec013b71417fffcae187e4aa7943f24eaf907210a4ac9bf853af27131b72",
+        "path": "io/ktor/ktor-utils-jvm/3.0.3/ktor-utils-jvm-3.0.3.jar"
+    },
     {
         "url": "io/mockk/mockk/1.13.12/mockk-1.13.12.jar",
         "hash": "f634a6723d70211de75070491bc7062b042f8dc01bcd3b88487fcb1a5b6d1c1c",
@@ -1225,104 +1230,104 @@
         "path": "org/jetbrains/kotlin/kotlin-tooling-core/1.9.20-dev-8162/kotlin-tooling-core-1.9.20-dev-8162.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-113/allopen-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-136/allopen-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "68dde6aafe14dcd94bafb2390e57b8c885f0d9efcf83379de6fa6d85cc644d0e",
-        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-113/allopen-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-136/allopen-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-113/analysis-api-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-136/analysis-api-for-ide-2.2.0-ij251-136.jar",
         "hash": "0428679338ee7e5fdd8f56b1ab4fb7cf16a3905b23e9c40e55276afe2760fd0d",
-        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-113/analysis-api-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-136/analysis-api-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-113/analysis-api-fe10-for-ide-2.2.0-ij251-113.jar",
-        "hash": "ed0dc0ae7fae09130516642ef11541c02a6d6842aba0f2c77b68c70c32fed5b3",
-        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-113/analysis-api-fe10-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-136/analysis-api-fe10-for-ide-2.2.0-ij251-136.jar",
+        "hash": "ebd5f67a4c0862db3a2dbbf34b53f31c769c9add28bf940e2758ea59f866b839",
+        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-136/analysis-api-fe10-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-113/analysis-api-impl-base-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-136/analysis-api-impl-base-for-ide-2.2.0-ij251-136.jar",
         "hash": "509fcbcc46e6570122b81fc2d8753eeec9e6560b38a8cdbbf419406ebfef7ffe",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-113/analysis-api-impl-base-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-136/analysis-api-impl-base-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-113/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-136/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "6e00c06173b25a209d819432c894630a283e110b909fcdb0258bf4971d74d199",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-113/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-136/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-113/analysis-api-k2-for-ide-2.2.0-ij251-113.jar",
-        "hash": "efbdecbea08ffa0378c4106ceaf356d3038440c4d9bdcf56f5ec74f79cb1b329",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-113/analysis-api-k2-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-136/analysis-api-k2-for-ide-2.2.0-ij251-136.jar",
+        "hash": "f9d57c40f7d00dc1f6f423fb94fc15a155f633b3ee9156fe197ea585ee004b60",
+        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-136/analysis-api-k2-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-113/analysis-api-k2-tests-for-ide-2.2.0-ij251-113.jar",
-        "hash": "247163b97450f15365b0c1591f97f3415d914fa58578af903530b147b2ae07ab",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-113/analysis-api-k2-tests-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-136/analysis-api-k2-tests-for-ide-2.2.0-ij251-136.jar",
+        "hash": "6be3721ecbdf3f3c32d918ab53d8a1a013cf3882d649d342c3fdafb379b26de8",
+        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-136/analysis-api-k2-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-113/analysis-api-platform-interface-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-136/analysis-api-platform-interface-for-ide-2.2.0-ij251-136.jar",
         "hash": "06deb049fceb7e3752fa7f1b41a522ceb073f35e713c40fb6e39a0c7d6bec6e4",
-        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-113/analysis-api-platform-interface-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-136/analysis-api-platform-interface-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-113/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-136/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "0c70387a833da47727d3e78ed41cdb6ed1d9ed14d5e343d26f5e1849fd0d5ede",
-        "path": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-113/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-136/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-113/assignment-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-136/assignment-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "140b48b6299cdc520c61acef0e3fe7e954bd02c7547dd4ee132df1f3194e4f58",
-        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-113/assignment-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-136/assignment-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-113/compose-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-136/compose-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "5f58828ae2c0f0e85fab247b7f7552d9b24134659d194b680732ba54adb72359",
-        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-113/compose-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-136/compose-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-113/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-136/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "3151d70d9baf13cc76cb5ab96ee1d73c24e105bfa2b27bb1756b28433eabb611",
-        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-113/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-136/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-113/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-136/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "fc292a9b9d1523fa6deddcb8a62fc56a093222100b8dd8c73091d35e412d4d96",
-        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-113/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-136/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-113/kotlin-build-common-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-136/kotlin-build-common-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "7aaa4d25fb414cc7559255a06a5027f63d319f1ae893dca3b5ac60b3ebb648b5",
-        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-113/kotlin-build-common-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-136/kotlin-build-common-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-113/kotlin-compiler-cli-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-136/kotlin-compiler-cli-for-ide-2.2.0-ij251-136.jar",
         "hash": "2bd4959d245de9f914d0ece10d18327eac7f59ccaa2e18cab3191101b689f970",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-113/kotlin-compiler-cli-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-136/kotlin-compiler-cli-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-113/kotlin-compiler-common-for-ide-2.2.0-ij251-113.jar",
-        "hash": "ba660cd2228902d9cff9d24c462c9e23d687a5a6d9ca6c98bae8a5ceed4ae4df",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-113/kotlin-compiler-common-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-136/kotlin-compiler-common-for-ide-2.2.0-ij251-136.jar",
+        "hash": "da4ab3703b0271508df4d65ddaa742cddbc570352b30a97abaf4bb60b67b4161",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-136/kotlin-compiler-common-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-113/kotlin-compiler-fe10-for-ide-2.2.0-ij251-113.jar",
-        "hash": "2d1db1b8e8f87f6057c7204ca9949fa6ec95d938cc424f29ccb26165c6ccb2ce",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-113/kotlin-compiler-fe10-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-136/kotlin-compiler-fe10-for-ide-2.2.0-ij251-136.jar",
+        "hash": "4468d7a1511c676797bf22efd4d22f0cf31859908e5b1ed7b1e62f54c53a2d1d",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-136/kotlin-compiler-fe10-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-113/kotlin-compiler-fir-for-ide-2.2.0-ij251-113.jar",
-        "hash": "69520294ce045a019cbf3a74f266b18ba540db4bf8c8c7e5037bc8934c4dc34e",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-113/kotlin-compiler-fir-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-136/kotlin-compiler-fir-for-ide-2.2.0-ij251-136.jar",
+        "hash": "49b24b639b9f0d732305f35ba6252f3e2550144ab9dd32332feb78b97ac20d77",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-136/kotlin-compiler-fir-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-113/kotlin-compiler-ir-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-136/kotlin-compiler-ir-for-ide-2.2.0-ij251-136.jar",
         "hash": "fb6c7f0f1e75553b152f635cf53f685565f282acf88d505abf18691ceba186ec",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-113/kotlin-compiler-ir-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-136/kotlin-compiler-ir-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-113/kotlin-compiler-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-136/kotlin-compiler-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "b8c256faf7ec0d060e919b08f88a7d5d5d892df630bad85ff56b5d0be92ae746",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-113/kotlin-compiler-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-136/kotlin-compiler-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.1.10-release-473/kotlin-dist-for-ide-2.1.10-release-473.jar",
@@ -1330,19 +1335,19 @@
         "path": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.1.10-release-473/kotlin-dist-for-ide-2.1.10-release-473.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-113/kotlin-gradle-statistics-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-136/kotlin-gradle-statistics-for-ide-2.2.0-ij251-136.jar",
         "hash": "7f462ff29dd7c76dac54d79390d1ba6f4ade330c4ec18b9f959343b347d9e65a",
-        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-113/kotlin-gradle-statistics-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-136/kotlin-gradle-statistics-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-113/kotlin-dist-for-ide-2.2.0-ij251-113.jar",
-        "hash": "72118ba64af8914b96658b157ec1d38c24edc97be283699b1d2abf021dde9f69",
-        "path": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-113/kotlin-dist-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-136/kotlin-dist-for-ide-2.2.0-ij251-136.jar",
+        "hash": "c0de04b65b3c2bac54545cefab09b9e7130f5feff4f9f7df3e265df2dea15989",
+        "path": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-136/kotlin-dist-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-113/kotlin-jps-common-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-136/kotlin-jps-common-for-ide-2.2.0-ij251-136.jar",
         "hash": "5662991aed8e8553f8ebe80adcb559a2d7523bc0e415561a7ac36687353fb260",
-        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-113/kotlin-jps-common-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-136/kotlin-jps-common-for-ide-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.1.10-release-473/kotlin-jps-plugin-classpath-2.1.10-release-473.jar",
@@ -1350,9 +1355,9 @@
         "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.1.10-release-473/kotlin-jps-plugin-classpath-2.1.10-release-473.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-113/kotlin-jps-plugin-classpath-2.2.0-ij251-113.jar",
-        "hash": "7f76f25eff7b31b8919eb13ea84f90b8208d1e62e7a7df26dedcc526325321f6",
-        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-113/kotlin-jps-plugin-classpath-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-136/kotlin-jps-plugin-classpath-2.2.0-ij251-136.jar",
+        "hash": "a07a98b266274d12dada9f871a2a2d691323d8f705ac5201cbb621691bcd19c9",
+        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-136/kotlin-jps-plugin-classpath-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-tests-for-ide/2.1.10-release-473/kotlin-jps-plugin-tests-for-ide-2.1.10-release-473.jar",
@@ -1360,69 +1365,69 @@
         "path": "org/jetbrains/kotlin/kotlin-jps-plugin-tests-for-ide/2.1.10-release-473/kotlin-jps-plugin-tests-for-ide-2.1.10-release-473.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-113/kotlin-script-runtime-2.2.0-ij251-113.jar",
-        "hash": "2459e696992df776b3e3d1bc764ddd01538c503ca4c14d969faae1f50f839245",
-        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-113/kotlin-script-runtime-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-136/kotlin-script-runtime-2.2.0-ij251-136.jar",
+        "hash": "9c668ede3c71d7e44f02dc078cbe9d28fcba454120c465438bea72339ae10e2e",
+        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-136/kotlin-script-runtime-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-113/kotlin-scripting-common-2.2.0-ij251-113.jar",
-        "hash": "e2b5b208e7ff5d66de1c9c60e2d2bd378764243a34cb164595682470f0f2c513",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-113/kotlin-scripting-common-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-136/kotlin-scripting-common-2.2.0-ij251-136.jar",
+        "hash": "670d903dc48a10769b7793b2e324dcde7c7a7672136005b50580bda28018a802",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-136/kotlin-scripting-common-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-113/kotlin-scripting-compiler-impl-2.2.0-ij251-113.jar",
-        "hash": "3aa2c2b3eb89a4ce3391573fe5c0b68336e14f2c28e9e54c408ad61b74a668a3",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-113/kotlin-scripting-compiler-impl-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-136/kotlin-scripting-compiler-impl-2.2.0-ij251-136.jar",
+        "hash": "858fd7e02be6dd054f39dac35a55ea67ff3d2cc08db263e42e892359eca1dc83",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-136/kotlin-scripting-compiler-impl-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-113/kotlin-scripting-dependencies-2.2.0-ij251-113.jar",
-        "hash": "b77ac6a8aa085a856074bc8b39546bdf294ea989c3dbb8d8750044c580d95949",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-113/kotlin-scripting-dependencies-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-136/kotlin-scripting-dependencies-2.2.0-ij251-136.jar",
+        "hash": "1b96698b01ab62b9c1072cea76fdeb79bcac626b66a59f3399f93c0574327235",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-136/kotlin-scripting-dependencies-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-113/kotlin-scripting-jvm-2.2.0-ij251-113.jar",
-        "hash": "12c5601a20e50b07568730033c6d9beb46e543aa09cfff4ff92b27782103ae8c",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-113/kotlin-scripting-jvm-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-136/kotlin-scripting-jvm-2.2.0-ij251-136.jar",
+        "hash": "bf9e228d7f7d480705c2a191e4db362317f978f0e917438007fd50c8dc0ed041",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-136/kotlin-scripting-jvm-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-113/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-136/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "6785503b6d70df42206fa2ba2179c082c99ef2bcf1f2abf3afbb01623837a289",
-        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-113/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-136/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-113/lombok-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-136/lombok-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "be89498e1d104ae7cb1fa8837c9373cc7112b8e65bb880845f4c200b03e07c71",
-        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-113/lombok-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-136/lombok-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-113/low-level-api-fir-for-ide-2.2.0-ij251-113.jar",
-        "hash": "ab4ee3ac977eabd1819ad0c3c56c85bec62e218557b86a20df96a32ecc284729",
-        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-113/low-level-api-fir-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-136/low-level-api-fir-for-ide-2.2.0-ij251-136.jar",
+        "hash": "715e5bc8ceaaf802e75db1365e495930609fa26116a486659c27785c47807c1e",
+        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-136/low-level-api-fir-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-113/noarg-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-136/noarg-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "f43b1827eb22e54db6daf09e093661bee645097bc91ad82ff9a25b0cbc5afb11",
-        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-113/noarg-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-136/noarg-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-113/parcelize-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-136/parcelize-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "b19f4f6ccd8da25be1e203be14b6dd3adf536a09143a95ca7099d131a0151235",
-        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-113/parcelize-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-136/parcelize-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-113/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-136/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "30fe55c761ae4fe20c9cdbf360736c3b9a113aeb31ed14cc9f518beb5c3589d1",
-        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-113/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-136/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-113/scripting-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-136/scripting-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "b6b9913645e9737665b28d86d54b82f774cd244e5add095e6cf7bd66d3e1f319",
-        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-113/scripting-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-136/scripting-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-113/symbol-light-classes-for-ide-2.2.0-ij251-113.jar",
-        "hash": "1046966135cd38c348a7b7be1f54667224653876fe8cd61c236cd6caf653d4c6",
-        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-113/symbol-light-classes-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-136/symbol-light-classes-for-ide-2.2.0-ij251-136.jar",
+        "hash": "8ba2b70f5c7b69e61bb74faee1644a5eb8d163e27dc30df9119083967e8ba3b9",
+        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-136/symbol-light-classes-for-ide-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlinx/kotlinx-collections-immutable-jvm/0.3.8/kotlinx-collections-immutable-jvm-0.3.8.jar",
@@ -1890,9 +1895,9 @@
         "path": "net/sf/kxml/kxml2/2.3.0/kxml2-2.3.0.jar"
     },
     {
-        "url": "com/android/tools/layoutlib/layoutlib/15.1.2/layoutlib-15.1.2.jar",
-        "hash": "5b8567d7ef44b616a340ba1207c0f75bbb4046f2035fbd5ddaba6bc62aecba8b",
-        "path": "com/android/tools/layoutlib/layoutlib/15.1.2/layoutlib-15.1.2.jar"
+        "url": "com/android/tools/layoutlib/layoutlib/15.1.4/layoutlib-15.1.4.jar",
+        "hash": "706f0d3eced06d080a50007608e6f84a777bcc43140aaf47ea0543f9acf87f9f",
+        "path": "com/android/tools/layoutlib/layoutlib/15.1.4/layoutlib-15.1.4.jar"
     },
     {
         "url": "org/apache/thrift/libthrift/0.19.0/libthrift-0.19.0.jar",
@@ -2545,14 +2550,14 @@
         "path": "org/sqlite/native/3.42.0-jb.1/native-3.42.0-jb.1.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-alpha05-222/studio-platform-2024.3.2-alpha05-222.jar",
-        "hash": "29254aa865510979045ee3812c652bdba0bbee01d5ac95bb829ce686fff0dd1b",
-        "path": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-alpha05-222/studio-platform-2024.3.2-alpha05-222.jar"
+        "url": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-260/studio-platform-2024.3.2-260.jar",
+        "hash": "8720f65b8de2f58cce67dc580832ffba06080f8914f6f659f9413d47ca6cd6c4",
+        "path": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-260/studio-platform-2024.3.2-260.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-alpha05-222/studio-test-platform-2024.3.2-alpha05-222.jar",
-        "hash": "9c1322c7186947c8b78af455c4430abf9ca275c83b800e7189a8f0ca44a00fea",
-        "path": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-alpha05-222/studio-test-platform-2024.3.2-alpha05-222.jar"
+        "url": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-260/studio-test-platform-2024.3.2-260.jar",
+        "hash": "407d98d38159358f7cc400469684639bab50357f50d964f0128e7aa1e19a365b",
+        "path": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-260/studio-test-platform-2024.3.2-260.jar"
     },
     {
         "url": "org/swinglabs/swingx-core/1.6.2-2/swingx-core-1.6.2-2.jar",
@@ -2775,49 +2780,49 @@
         "path": "org/jetbrains/intellij/deps/completion/completion-log-events/0.0.3/completion-log-events-0.0.3.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar",
         "hash": "5f28a3687f814c10cef0e3a733295ba26732d06242bad4f5e991c802c30169f7",
-        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar",
         "hash": "d1c17c4dbb3f5f43b6e3cfc30a319d1a050aa5425ab0ce27b802b90f114a649e",
-        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar",
-        "hash": "add762a914bd20ca21ea25b43f24627f902b687514ddce9ba28916bb20e8066e",
-        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar",
+        "hash": "703261cf5ea3a608af65419ee625f4b0dcc7367655de950b0f7278443ce1386e",
+        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar",
-        "hash": "fcc839a317aba9e165c4d061e0f266dcebf32c7ceee9cb5571144cd1db60d63d",
-        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar",
+        "hash": "cfb08ff4be1b3782feaa73c01b34c8f8fa08ed13a4243b9c7fb5aa7bffc31ff7",
+        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar",
         "hash": "79a42758913de07c1ebeb851a4a70236309ea12dcb64d1db7ea007618593470f",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
         "url": "ai/grazie/spell/hunspell-en-jvm/0.2.246/hunspell-en-jvm-0.2.246.jar",
@@ -2825,9 +2830,9 @@
         "path": "ai/grazie/spell/hunspell-en-jvm/0.2.246/hunspell-en-jvm-0.2.246.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar",
-        "hash": "c9f992502b804b28381d5b194f855280e69b8866c292a1449589ad389f1c05a9",
-        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar"
+        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar",
+        "hash": "6c5a19aade3d9f9bac1fdccab742050023360ed30f04372899446bc9eebb964b",
+        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar"
     },
     {
         "url": "info/debatty/java-string-similarity/2.0.0/java-string-similarity-2.0.0.jar",
@@ -2885,24 +2890,24 @@
         "path": "org/jetbrains/intellij/deps/searchEverywhere/model/find-ec-model/251.0.1/find-ec-model-251.0.1.jar"
     },
     {
-        "url": "ai/grazie/model/model-emb-jvm/0.4.16/model-emb-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-emb-jvm/0.4.27/model-emb-jvm-0.4.27.jar",
         "hash": "41a39ea18d934827d293a918e144042ae65c0974892c0330add0a52c366c2709",
-        "path": "ai/grazie/model/model-emb-jvm/0.4.16/model-emb-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-emb-jvm/0.4.27/model-emb-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
         "url": "isorelax/isorelax/20030108/isorelax-20030108.jar",
@@ -3139,11 +3144,6 @@
         "hash": "013ba4f3ba4850a1de35935d1501587c518f764331d279805da33473e79f5f33",
         "path": "org/commonmark/commonmark-ext-autolink/0.24.0/commonmark-ext-autolink-0.24.0.jar"
     },
-    {
-        "url": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar",
-        "hash": "679338e0b7fc15c02d275d598654b01a149893bc28a87992e90123c8d06af25b",
-        "path": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar"
-    },
     {
         "url": "org/nibor/autolink/autolink/0.11.0/autolink-0.11.0.jar",
         "hash": "39c6588948ab31b98ab1fea4a6abab37243f387cb48cb50ae599410effb70038",
@@ -6095,54 +6095,54 @@
         "path": "org/json/json/20240205/json-20240205.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar",
-        "hash": "c9f992502b804b28381d5b194f855280e69b8866c292a1449589ad389f1c05a9",
-        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar"
+        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar",
+        "hash": "6c5a19aade3d9f9bac1fdccab742050023360ed30f04372899446bc9eebb964b",
+        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar",
         "hash": "5f28a3687f814c10cef0e3a733295ba26732d06242bad4f5e991c802c30169f7",
-        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar",
         "hash": "d1c17c4dbb3f5f43b6e3cfc30a319d1a050aa5425ab0ce27b802b90f114a649e",
-        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar",
-        "hash": "add762a914bd20ca21ea25b43f24627f902b687514ddce9ba28916bb20e8066e",
-        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar",
+        "hash": "703261cf5ea3a608af65419ee625f4b0dcc7367655de950b0f7278443ce1386e",
+        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar",
-        "hash": "fcc839a317aba9e165c4d061e0f266dcebf32c7ceee9cb5571144cd1db60d63d",
-        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar",
+        "hash": "cfb08ff4be1b3782feaa73c01b34c8f8fa08ed13a4243b9c7fb5aa7bffc31ff7",
+        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar",
         "hash": "79a42758913de07c1ebeb851a4a70236309ea12dcb64d1db7ea007618593470f",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
         "url": "io/github/classgraph/classgraph/4.8.87/classgraph-4.8.87.jar",
diff --git a/pkgs/applications/editors/jetbrains/source/ides.json b/pkgs/applications/editors/jetbrains/source/ides.json
index 2f93c7965db9..c51313c387e3 100644
--- a/pkgs/applications/editors/jetbrains/source/ides.json
+++ b/pkgs/applications/editors/jetbrains/source/ides.json
@@ -1,10 +1,10 @@
 {
   "idea-community": {
-    "version": "2025.1.1.1",
-    "buildNumber": "251.25410.129",
+    "version": "2025.1.2",
+    "buildNumber": "251.26094.121",
     "buildType": "idea",
-    "ideaHash": "sha256-9YatnO+9Pcrlx7EXmq4wMVdeR3DzJF2fsQOvRWH11tk=",
-    "androidHash": "sha256-ueMdEkXt/x5WIex163iwTlOm5bvZNluNO7SNxs+bPYs=",
+    "ideaHash": "sha256-HWWMY2NTbyWntPl8NY2gNpS8Ah/c+ArrEmykonwKFac=",
+    "androidHash": "sha256-RjkMgja3gm7cLpJlx7DW8qCaU/OqkAlrhcr3T3TXRpw=",
     "jpsHash": "sha256-aOYCwDSso0X/7f5tWfP+veoQhCvd6tEDk9lq4YX/cb0=",
     "restarterHash": "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=",
     "mvnDeps": "idea_maven_artefacts.json",
@@ -25,11 +25,11 @@
     }
   },
   "pycharm-community": {
-    "version": "2025.1.1.1",
-    "buildNumber": "251.25410.159",
+    "version": "2025.1.2",
+    "buildNumber": "251.26094.141",
     "buildType": "pycharm",
-    "ideaHash": "sha256-0VHoFk9/xKei4jvkEvl+9KiJwCoVPKh7g5EBSXQ+Ios=",
-    "androidHash": "sha256-af1RJeU7BJTtYTvZRNcH77/Tn4j4lLsRRJUGS80rM4U=",
+    "ideaHash": "sha256-wOM7UtZOiQA/1S9g8bnTuZ2GYtRcKnBT0FxzGiRs1YA=",
+    "androidHash": "sha256-RjkMgja3gm7cLpJlx7DW8qCaU/OqkAlrhcr3T3TXRpw=",
     "jpsHash": "sha256-aOYCwDSso0X/7f5tWfP+veoQhCvd6tEDk9lq4YX/cb0=",
     "restarterHash": "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=",
     "mvnDeps": "pycharm_maven_artefacts.json",
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
index 466d1b0f4ba2..1b8b5de1dab3 100644
--- a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
+++ b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
@@ -210,64 +210,64 @@
         "path": "com/android/tools/build/aapt2-proto/8.1.0-10154469/aapt2-proto-8.1.0-10154469.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.16/gec-spell-engine-local-jvm-0.4.16.jar",
-        "hash": "ddb7e0eaddaddfb9ee27bb723614364818898a242189f36cfca7f8031a6ae383",
-        "path": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.16/gec-spell-engine-local-jvm-0.4.16.jar"
+        "url": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.27/gec-spell-engine-local-jvm-0.4.27.jar",
+        "hash": "5afb49160308763120d7d69ad66968b525f7139de40c9c8c4b3983e49939c4c3",
+        "path": "ai/grazie/spell/gec-spell-engine-local-jvm/0.4.27/gec-spell-engine-local-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-gec-jvm/0.4.16/model-gec-jvm-0.4.16.jar",
-        "hash": "554347aa33621257891e492a2e315c9e93a6d0ac57a3b7e5bb9f8d35bc071da5",
-        "path": "ai/grazie/model/model-gec-jvm/0.4.16/model-gec-jvm-0.4.16.jar"
+        "url": "ai/grazie/model/model-gec-jvm/0.4.27/model-gec-jvm-0.4.27.jar",
+        "hash": "711b5c3c015a1d5760ace8e44aa35610648f0f4cc469484d0e2dac46c9c3339a",
+        "path": "ai/grazie/model/model-gec-jvm/0.4.27/model-gec-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar",
         "hash": "d1c17c4dbb3f5f43b6e3cfc30a319d1a050aa5425ab0ce27b802b90f114a649e",
-        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar",
-        "hash": "add762a914bd20ca21ea25b43f24627f902b687514ddce9ba28916bb20e8066e",
-        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar",
+        "hash": "703261cf5ea3a608af65419ee625f4b0dcc7367655de950b0f7278443ce1386e",
+        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar",
         "hash": "79a42758913de07c1ebeb851a4a70236309ea12dcb64d1db7ea007618593470f",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.16/nlp-phonetics-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.27/nlp-phonetics-jvm-0.4.27.jar",
         "hash": "35479690a543b83528932122a18a476902673caa591bbeb580564eb09fbfdf62",
-        "path": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.16/nlp-phonetics-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-phonetics-jvm/0.4.27/nlp-phonetics-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar",
-        "hash": "fcc839a317aba9e165c4d061e0f266dcebf32c7ceee9cb5571144cd1db60d63d",
-        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar",
+        "hash": "cfb08ff4be1b3782feaa73c01b34c8f8fa08ed13a4243b9c7fb5aa7bffc31ff7",
+        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar"
     },
     {
         "url": "com/android/tools/analytics-library/testing/31.5.0-alpha08/testing-31.5.0-alpha08.jar",
@@ -684,6 +684,11 @@
         "hash": "fbbf174a4e78aa5be1f1b7db73edc5c0a6a2e59e1562263e2c3a2e510fa1ba45",
         "path": "io/github/z4kn4fein/semver-jvm/2.0.0/semver-jvm-2.0.0.jar"
     },
+    {
+        "url": "io/ktor/ktor-utils-jvm/3.0.3/ktor-utils-jvm-3.0.3.jar",
+        "hash": "4948ec013b71417fffcae187e4aa7943f24eaf907210a4ac9bf853af27131b72",
+        "path": "io/ktor/ktor-utils-jvm/3.0.3/ktor-utils-jvm-3.0.3.jar"
+    },
     {
         "url": "io/mockk/mockk/1.13.12/mockk-1.13.12.jar",
         "hash": "f634a6723d70211de75070491bc7062b042f8dc01bcd3b88487fcb1a5b6d1c1c",
@@ -1225,104 +1230,104 @@
         "path": "org/jetbrains/kotlin/kotlin-tooling-core/1.9.20-dev-8162/kotlin-tooling-core-1.9.20-dev-8162.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-113/allopen-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-136/allopen-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "68dde6aafe14dcd94bafb2390e57b8c885f0d9efcf83379de6fa6d85cc644d0e",
-        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-113/allopen-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.2.0-ij251-136/allopen-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-113/analysis-api-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-136/analysis-api-for-ide-2.2.0-ij251-136.jar",
         "hash": "0428679338ee7e5fdd8f56b1ab4fb7cf16a3905b23e9c40e55276afe2760fd0d",
-        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-113/analysis-api-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.2.0-ij251-136/analysis-api-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-113/analysis-api-fe10-for-ide-2.2.0-ij251-113.jar",
-        "hash": "ed0dc0ae7fae09130516642ef11541c02a6d6842aba0f2c77b68c70c32fed5b3",
-        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-113/analysis-api-fe10-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-136/analysis-api-fe10-for-ide-2.2.0-ij251-136.jar",
+        "hash": "ebd5f67a4c0862db3a2dbbf34b53f31c769c9add28bf940e2758ea59f866b839",
+        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.2.0-ij251-136/analysis-api-fe10-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-113/analysis-api-impl-base-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-136/analysis-api-impl-base-for-ide-2.2.0-ij251-136.jar",
         "hash": "509fcbcc46e6570122b81fc2d8753eeec9e6560b38a8cdbbf419406ebfef7ffe",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-113/analysis-api-impl-base-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.2.0-ij251-136/analysis-api-impl-base-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-113/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-136/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "6e00c06173b25a209d819432c894630a283e110b909fcdb0258bf4971d74d199",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-113/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.2.0-ij251-136/analysis-api-impl-base-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-113/analysis-api-k2-for-ide-2.2.0-ij251-113.jar",
-        "hash": "efbdecbea08ffa0378c4106ceaf356d3038440c4d9bdcf56f5ec74f79cb1b329",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-113/analysis-api-k2-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-136/analysis-api-k2-for-ide-2.2.0-ij251-136.jar",
+        "hash": "f9d57c40f7d00dc1f6f423fb94fc15a155f633b3ee9156fe197ea585ee004b60",
+        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.2.0-ij251-136/analysis-api-k2-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-113/analysis-api-k2-tests-for-ide-2.2.0-ij251-113.jar",
-        "hash": "247163b97450f15365b0c1591f97f3415d914fa58578af903530b147b2ae07ab",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-113/analysis-api-k2-tests-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-136/analysis-api-k2-tests-for-ide-2.2.0-ij251-136.jar",
+        "hash": "6be3721ecbdf3f3c32d918ab53d8a1a013cf3882d649d342c3fdafb379b26de8",
+        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.2.0-ij251-136/analysis-api-k2-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-113/analysis-api-platform-interface-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-136/analysis-api-platform-interface-for-ide-2.2.0-ij251-136.jar",
         "hash": "06deb049fceb7e3752fa7f1b41a522ceb073f35e713c40fb6e39a0c7d6bec6e4",
-        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-113/analysis-api-platform-interface-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.2.0-ij251-136/analysis-api-platform-interface-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-113/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-136/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "0c70387a833da47727d3e78ed41cdb6ed1d9ed14d5e343d26f5e1849fd0d5ede",
-        "path": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-113/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/android-extensions-compiler-plugin-for-ide/2.2.0-ij251-136/android-extensions-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-113/assignment-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-136/assignment-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "140b48b6299cdc520c61acef0e3fe7e954bd02c7547dd4ee132df1f3194e4f58",
-        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-113/assignment-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.2.0-ij251-136/assignment-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-113/compose-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-136/compose-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "5f58828ae2c0f0e85fab247b7f7552d9b24134659d194b680732ba54adb72359",
-        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-113/compose-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.2.0-ij251-136/compose-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-113/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-136/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "3151d70d9baf13cc76cb5ab96ee1d73c24e105bfa2b27bb1756b28433eabb611",
-        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-113/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.2.0-ij251-136/incremental-compilation-impl-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-113/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-136/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "fc292a9b9d1523fa6deddcb8a62fc56a093222100b8dd8c73091d35e412d4d96",
-        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-113/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.2.0-ij251-136/js-plain-objects-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-113/kotlin-build-common-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-136/kotlin-build-common-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "7aaa4d25fb414cc7559255a06a5027f63d319f1ae893dca3b5ac60b3ebb648b5",
-        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-113/kotlin-build-common-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.2.0-ij251-136/kotlin-build-common-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-113/kotlin-compiler-cli-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-136/kotlin-compiler-cli-for-ide-2.2.0-ij251-136.jar",
         "hash": "2bd4959d245de9f914d0ece10d18327eac7f59ccaa2e18cab3191101b689f970",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-113/kotlin-compiler-cli-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.2.0-ij251-136/kotlin-compiler-cli-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-113/kotlin-compiler-common-for-ide-2.2.0-ij251-113.jar",
-        "hash": "ba660cd2228902d9cff9d24c462c9e23d687a5a6d9ca6c98bae8a5ceed4ae4df",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-113/kotlin-compiler-common-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-136/kotlin-compiler-common-for-ide-2.2.0-ij251-136.jar",
+        "hash": "da4ab3703b0271508df4d65ddaa742cddbc570352b30a97abaf4bb60b67b4161",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.2.0-ij251-136/kotlin-compiler-common-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-113/kotlin-compiler-fe10-for-ide-2.2.0-ij251-113.jar",
-        "hash": "2d1db1b8e8f87f6057c7204ca9949fa6ec95d938cc424f29ccb26165c6ccb2ce",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-113/kotlin-compiler-fe10-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-136/kotlin-compiler-fe10-for-ide-2.2.0-ij251-136.jar",
+        "hash": "4468d7a1511c676797bf22efd4d22f0cf31859908e5b1ed7b1e62f54c53a2d1d",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.2.0-ij251-136/kotlin-compiler-fe10-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-113/kotlin-compiler-fir-for-ide-2.2.0-ij251-113.jar",
-        "hash": "69520294ce045a019cbf3a74f266b18ba540db4bf8c8c7e5037bc8934c4dc34e",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-113/kotlin-compiler-fir-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-136/kotlin-compiler-fir-for-ide-2.2.0-ij251-136.jar",
+        "hash": "49b24b639b9f0d732305f35ba6252f3e2550144ab9dd32332feb78b97ac20d77",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.2.0-ij251-136/kotlin-compiler-fir-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-113/kotlin-compiler-ir-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-136/kotlin-compiler-ir-for-ide-2.2.0-ij251-136.jar",
         "hash": "fb6c7f0f1e75553b152f635cf53f685565f282acf88d505abf18691ceba186ec",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-113/kotlin-compiler-ir-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.2.0-ij251-136/kotlin-compiler-ir-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-113/kotlin-compiler-tests-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-136/kotlin-compiler-tests-for-ide-2.2.0-ij251-136.jar",
         "hash": "b8c256faf7ec0d060e919b08f88a7d5d5d892df630bad85ff56b5d0be92ae746",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-113/kotlin-compiler-tests-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.2.0-ij251-136/kotlin-compiler-tests-for-ide-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.1.10-release-473/kotlin-dist-for-ide-2.1.10-release-473.jar",
@@ -1330,19 +1335,19 @@
         "path": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.1.10-release-473/kotlin-dist-for-ide-2.1.10-release-473.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-113/kotlin-gradle-statistics-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-136/kotlin-gradle-statistics-for-ide-2.2.0-ij251-136.jar",
         "hash": "7f462ff29dd7c76dac54d79390d1ba6f4ade330c4ec18b9f959343b347d9e65a",
-        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-113/kotlin-gradle-statistics-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.2.0-ij251-136/kotlin-gradle-statistics-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-113/kotlin-dist-for-ide-2.2.0-ij251-113.jar",
-        "hash": "72118ba64af8914b96658b157ec1d38c24edc97be283699b1d2abf021dde9f69",
-        "path": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-113/kotlin-dist-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-136/kotlin-dist-for-ide-2.2.0-ij251-136.jar",
+        "hash": "c0de04b65b3c2bac54545cefab09b9e7130f5feff4f9f7df3e265df2dea15989",
+        "path": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.0-ij251-136/kotlin-dist-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-113/kotlin-jps-common-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-136/kotlin-jps-common-for-ide-2.2.0-ij251-136.jar",
         "hash": "5662991aed8e8553f8ebe80adcb559a2d7523bc0e415561a7ac36687353fb260",
-        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-113/kotlin-jps-common-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.2.0-ij251-136/kotlin-jps-common-for-ide-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.1.10-release-473/kotlin-jps-plugin-classpath-2.1.10-release-473.jar",
@@ -1350,9 +1355,9 @@
         "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.1.10-release-473/kotlin-jps-plugin-classpath-2.1.10-release-473.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-113/kotlin-jps-plugin-classpath-2.2.0-ij251-113.jar",
-        "hash": "7f76f25eff7b31b8919eb13ea84f90b8208d1e62e7a7df26dedcc526325321f6",
-        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-113/kotlin-jps-plugin-classpath-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-136/kotlin-jps-plugin-classpath-2.2.0-ij251-136.jar",
+        "hash": "a07a98b266274d12dada9f871a2a2d691323d8f705ac5201cbb621691bcd19c9",
+        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0-ij251-136/kotlin-jps-plugin-classpath-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-tests-for-ide/2.1.10-release-473/kotlin-jps-plugin-tests-for-ide-2.1.10-release-473.jar",
@@ -1360,69 +1365,69 @@
         "path": "org/jetbrains/kotlin/kotlin-jps-plugin-tests-for-ide/2.1.10-release-473/kotlin-jps-plugin-tests-for-ide-2.1.10-release-473.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-113/kotlin-script-runtime-2.2.0-ij251-113.jar",
-        "hash": "2459e696992df776b3e3d1bc764ddd01538c503ca4c14d969faae1f50f839245",
-        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-113/kotlin-script-runtime-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-136/kotlin-script-runtime-2.2.0-ij251-136.jar",
+        "hash": "9c668ede3c71d7e44f02dc078cbe9d28fcba454120c465438bea72339ae10e2e",
+        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.0-ij251-136/kotlin-script-runtime-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-113/kotlin-scripting-common-2.2.0-ij251-113.jar",
-        "hash": "e2b5b208e7ff5d66de1c9c60e2d2bd378764243a34cb164595682470f0f2c513",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-113/kotlin-scripting-common-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-136/kotlin-scripting-common-2.2.0-ij251-136.jar",
+        "hash": "670d903dc48a10769b7793b2e324dcde7c7a7672136005b50580bda28018a802",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.2.0-ij251-136/kotlin-scripting-common-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-113/kotlin-scripting-compiler-impl-2.2.0-ij251-113.jar",
-        "hash": "3aa2c2b3eb89a4ce3391573fe5c0b68336e14f2c28e9e54c408ad61b74a668a3",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-113/kotlin-scripting-compiler-impl-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-136/kotlin-scripting-compiler-impl-2.2.0-ij251-136.jar",
+        "hash": "858fd7e02be6dd054f39dac35a55ea67ff3d2cc08db263e42e892359eca1dc83",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.2.0-ij251-136/kotlin-scripting-compiler-impl-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-113/kotlin-scripting-dependencies-2.2.0-ij251-113.jar",
-        "hash": "b77ac6a8aa085a856074bc8b39546bdf294ea989c3dbb8d8750044c580d95949",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-113/kotlin-scripting-dependencies-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-136/kotlin-scripting-dependencies-2.2.0-ij251-136.jar",
+        "hash": "1b96698b01ab62b9c1072cea76fdeb79bcac626b66a59f3399f93c0574327235",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.2.0-ij251-136/kotlin-scripting-dependencies-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-113/kotlin-scripting-jvm-2.2.0-ij251-113.jar",
-        "hash": "12c5601a20e50b07568730033c6d9beb46e543aa09cfff4ff92b27782103ae8c",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-113/kotlin-scripting-jvm-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-136/kotlin-scripting-jvm-2.2.0-ij251-136.jar",
+        "hash": "bf9e228d7f7d480705c2a191e4db362317f978f0e917438007fd50c8dc0ed041",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.2.0-ij251-136/kotlin-scripting-jvm-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-113/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-136/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "6785503b6d70df42206fa2ba2179c082c99ef2bcf1f2abf3afbb01623837a289",
-        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-113/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.2.0-ij251-136/kotlinx-serialization-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-113/lombok-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-136/lombok-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "be89498e1d104ae7cb1fa8837c9373cc7112b8e65bb880845f4c200b03e07c71",
-        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-113/lombok-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.2.0-ij251-136/lombok-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-113/low-level-api-fir-for-ide-2.2.0-ij251-113.jar",
-        "hash": "ab4ee3ac977eabd1819ad0c3c56c85bec62e218557b86a20df96a32ecc284729",
-        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-113/low-level-api-fir-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-136/low-level-api-fir-for-ide-2.2.0-ij251-136.jar",
+        "hash": "715e5bc8ceaaf802e75db1365e495930609fa26116a486659c27785c47807c1e",
+        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.2.0-ij251-136/low-level-api-fir-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-113/noarg-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-136/noarg-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "f43b1827eb22e54db6daf09e093661bee645097bc91ad82ff9a25b0cbc5afb11",
-        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-113/noarg-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.2.0-ij251-136/noarg-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-113/parcelize-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-136/parcelize-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "b19f4f6ccd8da25be1e203be14b6dd3adf536a09143a95ca7099d131a0151235",
-        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-113/parcelize-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.2.0-ij251-136/parcelize-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-113/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-136/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "30fe55c761ae4fe20c9cdbf360736c3b9a113aeb31ed14cc9f518beb5c3589d1",
-        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-113/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.2.0-ij251-136/sam-with-receiver-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-113/scripting-compiler-plugin-for-ide-2.2.0-ij251-113.jar",
+        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-136/scripting-compiler-plugin-for-ide-2.2.0-ij251-136.jar",
         "hash": "b6b9913645e9737665b28d86d54b82f774cd244e5add095e6cf7bd66d3e1f319",
-        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-113/scripting-compiler-plugin-for-ide-2.2.0-ij251-113.jar"
+        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.2.0-ij251-136/scripting-compiler-plugin-for-ide-2.2.0-ij251-136.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-113/symbol-light-classes-for-ide-2.2.0-ij251-113.jar",
-        "hash": "1046966135cd38c348a7b7be1f54667224653876fe8cd61c236cd6caf653d4c6",
-        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-113/symbol-light-classes-for-ide-2.2.0-ij251-113.jar"
+        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-136/symbol-light-classes-for-ide-2.2.0-ij251-136.jar",
+        "hash": "8ba2b70f5c7b69e61bb74faee1644a5eb8d163e27dc30df9119083967e8ba3b9",
+        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.2.0-ij251-136/symbol-light-classes-for-ide-2.2.0-ij251-136.jar"
     },
     {
         "url": "org/jetbrains/kotlinx/kotlinx-collections-immutable-jvm/0.3.8/kotlinx-collections-immutable-jvm-0.3.8.jar",
@@ -1890,9 +1895,9 @@
         "path": "net/sf/kxml/kxml2/2.3.0/kxml2-2.3.0.jar"
     },
     {
-        "url": "com/android/tools/layoutlib/layoutlib/15.1.2/layoutlib-15.1.2.jar",
-        "hash": "5b8567d7ef44b616a340ba1207c0f75bbb4046f2035fbd5ddaba6bc62aecba8b",
-        "path": "com/android/tools/layoutlib/layoutlib/15.1.2/layoutlib-15.1.2.jar"
+        "url": "com/android/tools/layoutlib/layoutlib/15.1.4/layoutlib-15.1.4.jar",
+        "hash": "706f0d3eced06d080a50007608e6f84a777bcc43140aaf47ea0543f9acf87f9f",
+        "path": "com/android/tools/layoutlib/layoutlib/15.1.4/layoutlib-15.1.4.jar"
     },
     {
         "url": "org/apache/thrift/libthrift/0.19.0/libthrift-0.19.0.jar",
@@ -2545,14 +2550,14 @@
         "path": "org/sqlite/native/3.42.0-jb.1/native-3.42.0-jb.1.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-alpha05-222/studio-platform-2024.3.2-alpha05-222.jar",
-        "hash": "29254aa865510979045ee3812c652bdba0bbee01d5ac95bb829ce686fff0dd1b",
-        "path": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-alpha05-222/studio-platform-2024.3.2-alpha05-222.jar"
+        "url": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-260/studio-platform-2024.3.2-260.jar",
+        "hash": "8720f65b8de2f58cce67dc580832ffba06080f8914f6f659f9413d47ca6cd6c4",
+        "path": "org/jetbrains/intellij/deps/studio-platform/2024.3.2-260/studio-platform-2024.3.2-260.jar"
     },
     {
-        "url": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-alpha05-222/studio-test-platform-2024.3.2-alpha05-222.jar",
-        "hash": "9c1322c7186947c8b78af455c4430abf9ca275c83b800e7189a8f0ca44a00fea",
-        "path": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-alpha05-222/studio-test-platform-2024.3.2-alpha05-222.jar"
+        "url": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-260/studio-test-platform-2024.3.2-260.jar",
+        "hash": "407d98d38159358f7cc400469684639bab50357f50d964f0128e7aa1e19a365b",
+        "path": "org/jetbrains/intellij/deps/studio-test-platform/2024.3.2-260/studio-test-platform-2024.3.2-260.jar"
     },
     {
         "url": "org/swinglabs/swingx-core/1.6.2-2/swingx-core-1.6.2-2.jar",
@@ -2775,49 +2780,49 @@
         "path": "org/jetbrains/intellij/deps/completion/completion-log-events/0.0.3/completion-log-events-0.0.3.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar",
         "hash": "5f28a3687f814c10cef0e3a733295ba26732d06242bad4f5e991c802c30169f7",
-        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar",
         "hash": "d1c17c4dbb3f5f43b6e3cfc30a319d1a050aa5425ab0ce27b802b90f114a649e",
-        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar",
-        "hash": "add762a914bd20ca21ea25b43f24627f902b687514ddce9ba28916bb20e8066e",
-        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar",
+        "hash": "703261cf5ea3a608af65419ee625f4b0dcc7367655de950b0f7278443ce1386e",
+        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar",
-        "hash": "fcc839a317aba9e165c4d061e0f266dcebf32c7ceee9cb5571144cd1db60d63d",
-        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar",
+        "hash": "cfb08ff4be1b3782feaa73c01b34c8f8fa08ed13a4243b9c7fb5aa7bffc31ff7",
+        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar",
         "hash": "79a42758913de07c1ebeb851a4a70236309ea12dcb64d1db7ea007618593470f",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
         "url": "ai/grazie/spell/hunspell-en-jvm/0.2.246/hunspell-en-jvm-0.2.246.jar",
@@ -2825,9 +2830,9 @@
         "path": "ai/grazie/spell/hunspell-en-jvm/0.2.246/hunspell-en-jvm-0.2.246.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar",
-        "hash": "c9f992502b804b28381d5b194f855280e69b8866c292a1449589ad389f1c05a9",
-        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar"
+        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar",
+        "hash": "6c5a19aade3d9f9bac1fdccab742050023360ed30f04372899446bc9eebb964b",
+        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar"
     },
     {
         "url": "info/debatty/java-string-similarity/2.0.0/java-string-similarity-2.0.0.jar",
@@ -2885,24 +2890,24 @@
         "path": "org/jetbrains/intellij/deps/searchEverywhere/model/find-ec-model/251.0.1/find-ec-model-251.0.1.jar"
     },
     {
-        "url": "ai/grazie/model/model-emb-jvm/0.4.16/model-emb-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-emb-jvm/0.4.27/model-emb-jvm-0.4.27.jar",
         "hash": "41a39ea18d934827d293a918e144042ae65c0974892c0330add0a52c366c2709",
-        "path": "ai/grazie/model/model-emb-jvm/0.4.16/model-emb-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-emb-jvm/0.4.27/model-emb-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
         "url": "isorelax/isorelax/20030108/isorelax-20030108.jar",
@@ -3139,11 +3144,6 @@
         "hash": "013ba4f3ba4850a1de35935d1501587c518f764331d279805da33473e79f5f33",
         "path": "org/commonmark/commonmark-ext-autolink/0.24.0/commonmark-ext-autolink-0.24.0.jar"
     },
-    {
-        "url": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar",
-        "hash": "679338e0b7fc15c02d275d598654b01a149893bc28a87992e90123c8d06af25b",
-        "path": "org/commonmark/commonmark/0.24.0/commonmark-0.24.0.jar"
-    },
     {
         "url": "org/nibor/autolink/autolink/0.11.0/autolink-0.11.0.jar",
         "hash": "39c6588948ab31b98ab1fea4a6abab37243f387cb48cb50ae599410effb70038",
@@ -6095,54 +6095,54 @@
         "path": "org/json/json/20240205/json-20240205.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar",
-        "hash": "c9f992502b804b28381d5b194f855280e69b8866c292a1449589ad389f1c05a9",
-        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.16/utils-lucene-lt-compatibility-0.4.16.jar"
+        "url": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar",
+        "hash": "6c5a19aade3d9f9bac1fdccab742050023360ed30f04372899446bc9eebb964b",
+        "path": "ai/grazie/utils/utils-lucene-lt-compatibility/0.4.27/utils-lucene-lt-compatibility-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar",
         "hash": "5f28a3687f814c10cef0e3a733295ba26732d06242bad4f5e991c802c30169f7",
-        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.16/nlp-detect-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-detect-jvm/0.4.27/nlp-detect-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar",
         "hash": "1721b8bb4a7dbcbc34da8cec18100f03b72c8c06d4e945622c1a24b720981b73",
-        "path": "ai/grazie/utils/utils-common-jvm/0.4.16/utils-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/utils/utils-common-jvm/0.4.27/utils-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar",
         "hash": "d1c17c4dbb3f5f43b6e3cfc30a319d1a050aa5425ab0ce27b802b90f114a649e",
-        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.16/nlp-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-common-jvm/0.4.27/nlp-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar",
         "hash": "fac290bca4ef5ac2084e35dcb1663d5725de799d51333359931f542690672d7b",
-        "path": "ai/grazie/model/model-text-jvm/0.4.16/model-text-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-text-jvm/0.4.27/model-text-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar",
+        "url": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar",
         "hash": "58339397d3350db6c549a5ebee98b9611693c187fa2311b18aa849e27067c438",
-        "path": "ai/grazie/model/model-common-jvm/0.4.16/model-common-jvm-0.4.16.jar"
+        "path": "ai/grazie/model/model-common-jvm/0.4.27/model-common-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar",
-        "hash": "add762a914bd20ca21ea25b43f24627f902b687514ddce9ba28916bb20e8066e",
-        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.16/nlp-patterns-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar",
+        "hash": "703261cf5ea3a608af65419ee625f4b0dcc7367655de950b0f7278443ce1386e",
+        "path": "ai/grazie/nlp/nlp-patterns-jvm/0.4.27/nlp-patterns-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar",
-        "hash": "fcc839a317aba9e165c4d061e0f266dcebf32c7ceee9cb5571144cd1db60d63d",
-        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.16/nlp-tokenizer-jvm-0.4.16.jar"
+        "url": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar",
+        "hash": "cfb08ff4be1b3782feaa73c01b34c8f8fa08ed13a4243b9c7fb5aa7bffc31ff7",
+        "path": "ai/grazie/nlp/nlp-tokenizer-jvm/0.4.27/nlp-tokenizer-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar",
         "hash": "79a42758913de07c1ebeb851a4a70236309ea12dcb64d1db7ea007618593470f",
-        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.16/nlp-similarity-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-similarity-jvm/0.4.27/nlp-similarity-jvm-0.4.27.jar"
     },
     {
-        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar",
+        "url": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar",
         "hash": "dd132003dfc893e046834ec15ec5104f067d7a90eb9786e85f49b4e47bac4561",
-        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.16/nlp-langs-jvm-0.4.16.jar"
+        "path": "ai/grazie/nlp/nlp-langs-jvm/0.4.27/nlp-langs-jvm-0.4.27.jar"
     },
     {
         "url": "io/github/classgraph/classgraph/4.8.87/classgraph-4.8.87.jar",
