From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-bin-unwrapped: 138.0b7 -> 138.0b9
Date: Sun, 27 Apr 2025 13:33:13 +0000
Message-ID: <402287.patch.9cb544b0200a@nixpkgs.nixlore.dev>
In-Reply-To: <402287@nixpkgs.nixlore.dev>
References: <402287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402287/commits/9cb544b0200a4be8734e6a179ffa59fda1d57bce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f1f47ca33c11cc6a75fa61dfc717e1e23968ded)
---
 .../firefox-bin/developer-edition_sources.nix | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
index 2ecb7c676861..9d70dbb2ee31 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "138.0b7";
+  version = "138.0b9";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ach/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ach/firefox-138.0b9.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "b8f0a3203007d7036c2bc25a9a0abf322df7f5f553e14daa009b8bf18cff7e6f";
+      sha256 = "fac3e45580dda38a3dc66a2a7676d01d1108de924d55197199a56367558c7ffc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/af/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/af/firefox-138.0b9.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "0604f932461c69e65b84aa5a41dc61125208321377bae944ede90df7bb44b408";
+      sha256 = "ccf8e5ccf092102b0e8f3c948e51372103801784c3ec1fd5436a70409e5f2030";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/an/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/an/firefox-138.0b9.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "c1c0a70dc45f474f2b8d6a82be038b52029f5e98303967c9f256c0dd345d34d3";
+      sha256 = "d578ed10644fc11855c24f978489935b6b33ee6ac79766d33468921fdbcb042d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ar/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ar/firefox-138.0b9.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "0fd8d6bfc87848ff51759c1196731696aa397461fd857d97d19ce9211a7ee9d1";
+      sha256 = "618c70e0754444d6b7eec2ecd3a18bcf197246331938a77b2286c1565bef6880";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ast/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ast/firefox-138.0b9.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "8b7af75a81b08669870c5beb4aa24e125c5b77024c9677ac9a085dc57792e200";
+      sha256 = "3d7edf7c2071964b06daa31f238d041f91e3018faa9ddefb2a3225d5e1c77321";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/az/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/az/firefox-138.0b9.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "a027574eb4e9a836e6d2deed44cd7d80b01fd82eb92221e91f3620b9d7be14b7";
+      sha256 = "5f7b178ad698e76a4ed22acdd0db16838149bde97d7c4b21d0321c5493d5739b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/be/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/be/firefox-138.0b9.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "257900abeedbbed562f50f0ea2eb3609934dc071d359c2474d98670c94c7e5b3";
+      sha256 = "e582ca01ee37c17c02e370a8fac3b55d581b968208b3bcbeaaada42c912aadb2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/bg/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/bg/firefox-138.0b9.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "0032917af4fae9a29e84e7e94f3e0ac2cc909bf0e35c75b26e2fc03976c208d5";
+      sha256 = "d2f149d28656df733ccebc6db3363ef3a82f33d36dc6b05c1244ff532e179ab7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/bn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/bn/firefox-138.0b9.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "39eb0cce5cd4cb594fc2cd58f796745f147fe7424835925749cdd63b0d070005";
+      sha256 = "abe3f081f61b49b44f65cf83534e39e9c58bfea366fab944ab8011e79806cea3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/br/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/br/firefox-138.0b9.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "197145651d2047a9ca3f9e02794a4b4f08ed6d6a1fa3a666f43cd6d4b963f988";
+      sha256 = "90161de073a2e82e6fff864c54bea3f20341482409c5caa818e581fb8d75ab45";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/bs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/bs/firefox-138.0b9.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "700ea9fccebe36df2c3674da40868f6ea6a17cdf8af6082f980844f7455f9192";
+      sha256 = "47a09824419075a2e8c49e2101b106d4845d5d21720f8f03a2d62ccdc16fa5d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ca-valencia/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ca-valencia/firefox-138.0b9.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "6ccb683a068eef5595ae89e349eb87cace1d77098b9585aff8011b5cb2567013";
+      sha256 = "a501ae1bb0c16f424ce8b2fb32630e22ffcdf5119f604748c577a14e70425b66";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ca/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ca/firefox-138.0b9.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "9a97cfe8f416f74fbfbf41e186eb6930e68939b1c39bb07fd36dc25065d3330b";
+      sha256 = "76369f8acfd8ea3f0c233b416513c4bcbefb7dbbabdf1561bc33587535b61206";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/cak/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/cak/firefox-138.0b9.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "7dc0692bbbaab56bf1d0272a5fca92a33a9835666ad3b0fbb4d624aa7c6af940";
+      sha256 = "8d7e3a3b6e946dd51bdef1e8b026be61506a80298e5055532d56d514429d2de3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/cs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/cs/firefox-138.0b9.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "844260d8402289ce12b814b44d612fe792c312948ed832285f1c53438c588b49";
+      sha256 = "a2c0dac2d345b7fbb055c65ad78a357abec5a3268deb83ae641547dab2b6b202";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/cy/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/cy/firefox-138.0b9.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "b5c6b81cfb4c7eb872fa4245f93f20ba390869d9e3c2a93aae3c98792f5ef9ab";
+      sha256 = "eecf598f5e8f8f35a7651e9529f250caa18555e13407a4cf7593d7fdb3aeb071";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/da/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/da/firefox-138.0b9.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "b725561bff20a05447235674db7316d4471b5f3d0da83d6434593aa789fffd6e";
+      sha256 = "eff5993b3a3b0ece22d329789c9b6407949ce5b55f0d19aad8241d41efb30205";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/de/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/de/firefox-138.0b9.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "a1c2d91de9a9a7fe2b02baabfdceaeb6a6521707ea336a51de287e60eee83482";
+      sha256 = "a1a13e306d24dac00e554d41b1c7ec531eded5776ea3e59b206dadfb06a5e8a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/dsb/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/dsb/firefox-138.0b9.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "19af7e85d5b99a45b20cf0c54157e9aaf67d49474f2a293357d9abc81a1f697f";
+      sha256 = "30884b572ff03760da2c24be3c2411e9e02419c304bb3f416117888eebd9a6ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/el/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/el/firefox-138.0b9.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "05565556eaa0349eb12d3bf36ebf02efb818c5f59ef8b51c69ff8d6e479d376b";
+      sha256 = "a4aea75a8bab414d2459826896d8f3e127421793b12ab1561532490bc8903b7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/en-CA/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/en-CA/firefox-138.0b9.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "38a3aedc45831772f28013969ee6bd3bf9403aacefdc0ddc24d47f78cbcef359";
+      sha256 = "f55cac940705067f1db247a7ff8cbe2dc1ea94d2d871715e2c6637b8b107e47d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/en-GB/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/en-GB/firefox-138.0b9.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "f6013c3cd54a2b6c0fe26f6f7fc62d1212b3cb98b8943c6ae41901e6dd8c5277";
+      sha256 = "355ae21779afa49529d4326aa90a34f769a173d05f37867bad22f35ca2246e4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/en-US/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/en-US/firefox-138.0b9.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "57470e280749e590c94fe8edd899aa36549227138f240ae187cce1d17dc7fd93";
+      sha256 = "9e46180848c5325eb89ed8abfcbdbd3b9f456505d974a94db5251aa16b42d1b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/eo/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/eo/firefox-138.0b9.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "068e5a83a995cd119ebc963349c0b287d63bc72102d003b8eaa8c03a684f98e2";
+      sha256 = "ef8d7e854713c7290216eed11a0c955b84b1d420ffae158213b969982c4e9a43";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/es-AR/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/es-AR/firefox-138.0b9.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "da7f1776f4a5064309d82f57c8e8d685356536f153cbdc532e360bd0c6bd0328";
+      sha256 = "ca5f6fdbc881484d81d8d8c51b6287efbd094d99f9e855a15971be6c5892e570";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/es-CL/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/es-CL/firefox-138.0b9.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "db0301eba71ecd4569c2e31b87b154631c7de47e3a2e3ed9fce718a96fbdbdaf";
+      sha256 = "4094838744161c74dd52d9d162eaa1141cbe1c6c1fa8d758de10d9e9494ab226";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/es-ES/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/es-ES/firefox-138.0b9.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "6e4ab27052bb9b5b6b8fdbbfa1be4725887e5541129f266c6ad43d5afc47b2f5";
+      sha256 = "7b592155ce80524c9c70ba1ffe7ac828f2120947d1299f852e584f5e3c129355";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/es-MX/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/es-MX/firefox-138.0b9.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "e760ff14081a2c678c29e2d70798cd1f8bee089efc431de572c614ca5527c470";
+      sha256 = "9b43a551c24950bb913470851306b4a639b9e0dd03c795bc9a9757e3514fe9da";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/et/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/et/firefox-138.0b9.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "4d02bbad7aecea49862e1e6d2639864c30465174ce12cf6fd866428b6e079b2d";
+      sha256 = "0c8f1f7999bedb0079d60161c980aa815d3e35476b20150aef8aa61e77c4819b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/eu/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/eu/firefox-138.0b9.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "fcad41c91d6591fb171288c7fe5a90032541bf28ab3c78c31e1115ab4681b196";
+      sha256 = "008aabc5712b6d6f5fe891327c8581c46267f9c001fb805417b8a98c6452ec73";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/fa/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/fa/firefox-138.0b9.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "260761945332fa70a083250ebacb245d09aced1bd2403b70c7f9f510072cab9e";
+      sha256 = "6510fbb67a2660f8c77aec275cc2c0a5084a5348f310caa4d9da692f80fea7f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ff/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ff/firefox-138.0b9.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "9a2df1a24c245cf0e3c4763544fc18d89cc2b96480e7445e90c7965eb8b153aa";
+      sha256 = "272562480de6352c02e55405339685b95b9a22344e2fc303edea0e5bbb4aca8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/fi/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/fi/firefox-138.0b9.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "fbaf053ec4efa4707b31aaa57caac871a3695a8319cb2759c7a04bc993a81d44";
+      sha256 = "b5da682b425762a87f0bb444e0d44144cd2ef0acf640030e20ee9a35b2bf08aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/fr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/fr/firefox-138.0b9.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "5d07827c26eaec4681e2f16bf08f923db0b13f87e51b117c8d37224edc71115c";
+      sha256 = "2eda0823bc291693442b10585825975ed31c91f5586f9dd000bf9dad557688cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/fur/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/fur/firefox-138.0b9.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "f2a272183125b244217857d8b921c85ddaf743481cbb7b958750925f3a3f7fff";
+      sha256 = "e5463ef4123e78a059d44296ff735a0644157264476851829467a2d7605eff3c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/fy-NL/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/fy-NL/firefox-138.0b9.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "13028ef9250513d71c046ed534f3a1597e95b489c227d73113ec8372b94939df";
+      sha256 = "438dafcdaed91b4f2f919fd7f07659cd803148f7d1b8a4e40241dd9434a4e1f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ga-IE/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ga-IE/firefox-138.0b9.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "c0d1cb1a99b45b3e0adec5eec99dc2ab31514f0797923413605b0996228aebb8";
+      sha256 = "c2d1f2276f1190d9870c52ea65bf3271c61e83b5b42092207cc807d4a92e4569";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/gd/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/gd/firefox-138.0b9.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "3a31ad8eeb4b023c74431e7c19c493d53e7d09b29bf88575f03d099073fbb03b";
+      sha256 = "c84325d4f12d485d16b2258dce59bc9999f8bc61cd0471eea396175ca8f51516";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/gl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/gl/firefox-138.0b9.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "15df3ad2a2fb492e78498d8f1fb631ffc94259e7b0fac422520d9e0d280615dd";
+      sha256 = "d84e04bf50646dbd48c41a6cfa7bfa4c18388bfe6c526cc3ec97867fdc06cdce";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/gn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/gn/firefox-138.0b9.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "fd620930191c94fdbcd97981e052f872acb373f3eb3186fe7e5e0f8fd7c8a958";
+      sha256 = "0cf550c094fcee7c4dddf72a255ddd3de897e3d50abed9ae5de8e99deaa7728c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/gu-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/gu-IN/firefox-138.0b9.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "10e168a9ac241dd850ba15269ee09c64b033555b94f3b7dd7d9403d27b77ab28";
+      sha256 = "f4ed2271454fd1f97e677d9e927921661b88056465b859be8775df9da17918f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/he/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/he/firefox-138.0b9.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "ffd7f61c2a53937d27ce1bac266ba56c705c04b69677c25ecf742a9a800755b1";
+      sha256 = "16b0996fd62d9d06047fd4136b7de73959047d19d653d358909a64f0777d3d54";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/hi-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/hi-IN/firefox-138.0b9.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "a224d8b8eed9eb89040fab120a652a47ca2f020c11052bd117840cc10282d90a";
+      sha256 = "a5d9e4132c1ef8398083fb0d05f146b3e40dcc4a4188d99999193319a3b6c529";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/hr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/hr/firefox-138.0b9.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "48acfc537728cca5674d39256d0d177b96d9526965b09feab9281746ccbff70f";
+      sha256 = "e3f7b4e448c6cc2af483c4a21f7ace2091163d4620691b7f1ee8f40dc079e76d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/hsb/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/hsb/firefox-138.0b9.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "bb822e872a358e79af79102615ea67e0bf6a33f74e60ba268ce308a25c17a9cf";
+      sha256 = "1f56c9c98120587c6b798154a2c86928c72f70114ec99826a67c735482981630";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/hu/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/hu/firefox-138.0b9.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "2b258e97f16416d4698687833f24f1e4ad152dbb92cd8ecdc9988bd0df80396c";
+      sha256 = "05767b1295a83e4a3d176799da30980f06e06a9d7076895d57d6af01fc42eebc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/hy-AM/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/hy-AM/firefox-138.0b9.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "98a26b99a75da4eaa3ef743132a82cd3f8e7cb4c17cb71590bd95935739fc507";
+      sha256 = "f1cc29065cac79af1a37f23c43ab21aba4b46421b48fc73c33e0512a453829eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ia/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ia/firefox-138.0b9.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "61f5414ff99201141a2765af6b56bb11f24649b1d61d2cd71dd7a3500bffb04c";
+      sha256 = "07c6d4b5aae436063c302449bf1f46256913af0ce3292ae9011af21e3466c7a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/id/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/id/firefox-138.0b9.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "01c1d8c2b058f4d88500112e459ea0584c778a066987f646b82a98fbbe4f2b48";
+      sha256 = "e6fb154b7416661d4f10da95440bef64d59542b8bf15169b7c0bc1b04617cf6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/is/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/is/firefox-138.0b9.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "d64ba836c48f1077418529eff98f468ad0b2c5cb4d3cbdf9515f5774420af009";
+      sha256 = "a44dadf3dca261ddb53f28d201363f5f8617be6bd4fa86f1101ffd0df05ce228";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/it/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/it/firefox-138.0b9.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "501adb9ae0fb7fdcae66e3f5251fe4633939562842d74fa15ea6f4b070e130e0";
+      sha256 = "74842c5d3754162465ccf49dbc3ce7393fd3d55cedac86e00cc2504a0e725028";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ja/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ja/firefox-138.0b9.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "ecc34ccad9d9573d05a880b06caec23aea903ba4852caf106f139d6bb3c0d056";
+      sha256 = "5f18fbbe6b87776a7605d531bdeb2c170b500634bae8d887675409d7303bb856";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ka/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ka/firefox-138.0b9.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "c498d59fc3b72121e22222edc04820d444919271702c56876332fc3c941ecc1b";
+      sha256 = "6d6e229b209575fece7c5397fe4d32921301468bb96836a2be25251708d2437a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/kab/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/kab/firefox-138.0b9.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "9eaedbcd9bfbffaee5eb161889e417cf949a741059224d4b787bce289e3d95d5";
+      sha256 = "cf47e8c71ceb87f68a8780e16feed71e2e23bfca5e1e5bc7ee4469a25f52c9bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/kk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/kk/firefox-138.0b9.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "26f58223403bfe74885eb8eee19d151afb93086ade8ed965208c4eec138c2ee6";
+      sha256 = "57860d964a8d7a40b5b541d98d6ae22ef1f29bb6aba736f7e7dabfde10f6171d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/km/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/km/firefox-138.0b9.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "8e483db40e69de2f3a7872175fcbaca8c4021f915a3c3839bccd0a078cb63af5";
+      sha256 = "c2f8a0fdbefc7a07fc27375a1cb5a117122193d3af2622356d450e366fa76e21";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/kn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/kn/firefox-138.0b9.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "e131f5d5b11e3c847770396334621f5d39993ecf128fbfa09ac5ca67522ddc24";
+      sha256 = "448f47e9ec0c0385abbf82edf342c393d682ad1589439ef3c789b401d32c6181";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ko/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ko/firefox-138.0b9.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "0498f79cc4c14a652e6845532a83d40bf73bd04403876ca219def6789ea2cdd5";
+      sha256 = "7f2389efad36243928ed469e7d92cafc658747b3ee5b9afb7b2dfbef9103d9d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/lij/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/lij/firefox-138.0b9.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "41e2945c6d0aa1476857e027b45d73636d8f4c7e60ac84b494d4e77617915c6f";
+      sha256 = "385ddef8582f0cea7fa5064bfb0800ac18c668f2031959917c91c581187c3adb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/lt/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/lt/firefox-138.0b9.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "41c9b9cb012354ff46f009657fad708c0e12d1edacda84ff48f09837f66c94a3";
+      sha256 = "0a3872c32a391c5590996360a8e27febf0d0d67f9b326950c661b77a57e0dedb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/lv/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/lv/firefox-138.0b9.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "abe1742dfcce28afdefd592a3037c03acbc68dd3d75afd78a4e30b4652778aaa";
+      sha256 = "564268bebf76c199e999504fb1dc50611264c6048108629f460d3731a9de8eaf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/mk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/mk/firefox-138.0b9.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "780e661baac7105026d05b19bfcb9385a237b8092952942d604000bd4e3b8398";
+      sha256 = "fba1e3e6b1ca45d52c28065f937de750dc6ffb86fd6482ea3a795d699537fbe6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/mr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/mr/firefox-138.0b9.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "33ffae9d774fd146bdf0da2285e20b0ab9af2bfa83b8aa6411fcc5222353e731";
+      sha256 = "f1783b6ebfff648efc8df599a1371493a18739c1256e4461241c086a38106e3c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ms/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ms/firefox-138.0b9.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "b819914d35c90cfe2ff0664f5e1c905119e49c1bd8890b23ee077f8ff8eb611a";
+      sha256 = "65317e650639b4becf2a3faebd8391f0571a1caf482e096ef5ce7db4343089e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/my/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/my/firefox-138.0b9.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "10b04f08b5f19ac78fb6d1b6d0b329ba47bf7aeea94725b797579cee253700f0";
+      sha256 = "7d55d83d055b9ca35a7b20e32a1c68e2b86e17f7fd26615298c8b97872654261";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/nb-NO/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/nb-NO/firefox-138.0b9.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "2408c807b51be3260e673ad116dfb65fec06c25989eb4987a2c922f4040809f4";
+      sha256 = "dc80b779c4b3bd18ec56a2add03aefceac05d403b10dc014a8c541864a449ff7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ne-NP/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ne-NP/firefox-138.0b9.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "eeb343c941014c227b7ef8cefad77f0487ab84ce0c2a9474c936c95497987b22";
+      sha256 = "2ff85a09b59cc7325f445b2f0abf0f9e786524d34c9de5bac895977926dbba4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/nl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/nl/firefox-138.0b9.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "e4c9c0bedb78d82aef48ad94dc74045e7836f2987c9e3af7f31edde2099c1e68";
+      sha256 = "8b46a4fd2f14ff32a9590e6a8a799f1f0f91f8867bd27178a0f72b08e022e417";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/nn-NO/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/nn-NO/firefox-138.0b9.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "c42178b2a4ec7d29cb4d8176b1f9d51f0bc3cc2f79c53363beda0f7d445168e8";
+      sha256 = "ee59ab82add8c564d15eb54f183e94c4d53cc293541d85a99ce487605b746718";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/oc/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/oc/firefox-138.0b9.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "bf863b71429ca4d7f0ae9e08e4d5ab13935804cca55eb16e474585c1b010015c";
+      sha256 = "4c2ffb26b88227f3bed20b4bbca3f70a88b54dd01c72b980ac2760f9e500a40a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/pa-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/pa-IN/firefox-138.0b9.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "a878a84560176e1d7b04bddc35512092f882ba4b5baa9f84266254f3374792b3";
+      sha256 = "8b2c5d33193d0e6fabe775c4f36a74db8620ce6162f8d6b2415e2f9dffa03c8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/pl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/pl/firefox-138.0b9.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "f19db9c0ed5ddc71ae95789dba9b8987197596935406dadabedf665f6d69bc81";
+      sha256 = "27e6d0deb8bb6a0fab1ef365dded0560dd45eb1da380d56e477ca86ee1731c20";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/pt-BR/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/pt-BR/firefox-138.0b9.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "3237cd6eacca77cb5c7eab1dcab7efc7a7482abde3c5488981abc1280813bbcb";
+      sha256 = "85c77c2a27b55135dc69ab3b9b96e2e177600ee95b27230af5ddfc9265daa039";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/pt-PT/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/pt-PT/firefox-138.0b9.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "22c6697f5d518b28103ef1c6a91643fde9b1ad02f64ef504774770fc46abbb89";
+      sha256 = "83efbd2d771a51214ed189c20e5a0c9fd88bd5de8d437dea5e22d4a2119ef8ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/rm/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/rm/firefox-138.0b9.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "bc86976739b6389378210d7164a9ee8c82fbbaff9ef47516d4b7130d55ddee33";
+      sha256 = "de71bcda7f802216262c210babb3192b63f94c7938d21af645c97249b1f868ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ro/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ro/firefox-138.0b9.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "9c1b3a322b5449ad5a270a13a0d085871c01c3682e4d8507618802e48f849e2b";
+      sha256 = "68c95805748130967096fd268dd12d197fbe1b272e1fe85909098df96a0246ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ru/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ru/firefox-138.0b9.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "e4d2710bec845312401fa1cb9da37503bc87b8ed8e8011668c49aeceeb33eeb5";
+      sha256 = "da6b03ae99992d4235529a3cc042c0eb049b9a1e49b3db10aa049a2c7c7f8807";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sat/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sat/firefox-138.0b9.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "20957e5b79eed23b10013c55d55f2ad5f958522578db754f3a510b21ec3246f5";
+      sha256 = "9214a0b9e499e1b75bc78925cd7097b0f9e1a441dc0ee461e59d895b0f766767";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sc/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sc/firefox-138.0b9.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "ba40613d7c70e524e32db1cd8e571143786739680fe88f6829a84055653bf824";
+      sha256 = "e93fbd4c7e2b472928ad2397bb2a6454c0dd8604988497475007df8336186420";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sco/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sco/firefox-138.0b9.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "05f82f9aaadd1115d90dec5b1f64cb83695025c4befb0101c33f43001e59da23";
+      sha256 = "357e87c474e1dd7f726fea603a017ad6f30f89b918c8c0100c793e0935bc2f60";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/si/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/si/firefox-138.0b9.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "d3b8e1df14433e532196c2ec251cbc00ce9b4d229f8a7c19c7686b43a8b372ba";
+      sha256 = "584a1aefc82ecbfe1ed5bea7ea6c7b2eb302f2a7b500b380693b5f15d340e505";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sk/firefox-138.0b9.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "03869ac8eedc49c3ee11371cb2be0bf95dd34940b48867efc8c0504400a0f04d";
+      sha256 = "9b285d5a1626e06f40fceb89aed727d54eb5306e25d0d83144dad2a5e7bc8d5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/skr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/skr/firefox-138.0b9.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "5006a70cb5e11d30886bfb4489ef3dc22d3e489bcc433da2c9d7c733f0bca824";
+      sha256 = "7c9aa64cd038e56ab0a8722b7c47303fcee660f403d2b721ca04c95ec02a7519";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sl/firefox-138.0b9.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "032831da608bab41018ff2f0db92061b6a7a0b6e062683b9c9670d34a3a24a9b";
+      sha256 = "efa15ab67af92fa3f22bb20c93b114b8ad377e1ec836987b66b5ada8a6d9b064";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/son/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/son/firefox-138.0b9.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "fbf6b279191a34ad5aeee8df6079f85354abe15d878d3ed6e8c7cf22dbc197cb";
+      sha256 = "8dc8a1b716cd83e50071650dff2feb3b11969681586757d03158c4ed4fbcbc25";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sq/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sq/firefox-138.0b9.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "fa24da7f059c775db85288d82b45619811091fe05e208758aaa3e7d186a07fb7";
+      sha256 = "24ecb794824095370137a16b9580381d378d8463eb4d1ad38e46c3c4acbd47a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sr/firefox-138.0b9.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "40b39b98da5c9fe11e1d99101677653a6f3b769dbcb44fa316757ecc424d2db6";
+      sha256 = "3f202e21e3a2e21da1359fe5a2690b6dd8d036187a01bfa1f49f74dd36a19ae0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/sv-SE/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/sv-SE/firefox-138.0b9.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "828670dde963bd02c1089b3ca4129e94ca2a38b95ad855011a5682f7b5bed195";
+      sha256 = "2d78cddb8a9c44b35b3de171b894edd03ec964aefcbec0b1a2d2df9f0f778299";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/szl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/szl/firefox-138.0b9.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "85c72a4d5185f096e6e64e957b694bc0ba61ff211551d331c00b2985211f522d";
+      sha256 = "2ba55f08d9580790fa1169f69ed7a06557448d68e2157d1804290299e2d7f10a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ta/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ta/firefox-138.0b9.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "17448a508678c32ce76c4b3d960a11172fea7ae66452cf6a41cf881772f42788";
+      sha256 = "c63e9aa68f7aa9552a6b698509fba6a9f6355b43b248c41579f41ace02c19bbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/te/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/te/firefox-138.0b9.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "54584d4a85725e0ed8ba10a8773e41abcbf3dec22b1433c3246128d16a648dd6";
+      sha256 = "5c2c225476b8e0cda930aa37ff5b05a297fb3d2c24b0212181f7637a1795d105";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/tg/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/tg/firefox-138.0b9.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "4c1ffb2f582b67ef98011143c10479b518a28396f191fbe98532be1b97e27b79";
+      sha256 = "f2abf27d7dd96e277e765c4b9b4cd7f0e2c9478b9ef4c31dfd66df4d0ccbe543";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/th/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/th/firefox-138.0b9.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "f600c76f1b55d2c8373d8371603cd2ad67269fb7e7581e7f96e086be27b9ec6d";
+      sha256 = "99f9cc264e86314bb4d569ba8bcd4c0fddf7338e701dad77048d80ce2e686d35";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/tl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/tl/firefox-138.0b9.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "9aa162e3bed3673c24a0b241ab4c51fd04388fddedac3cb8e1164a3d9fe73428";
+      sha256 = "c378d139dba47534502d8f512b114ace44325e1021b4fc0d290a18a48655ec9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/tr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/tr/firefox-138.0b9.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "c698ed9243c3c7bd7e015c014c04fa25a82f5787be5aac8569c02cee01b0d6c1";
+      sha256 = "bd897d907b02775004c7c3d863cce2e792bef36ea4635016d3ceb46754f9cb7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/trs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/trs/firefox-138.0b9.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "f63d4a03e7a1ddb8c3d3af5cdbf0228f00303d48a9c7aadaf0d842e543248fb8";
+      sha256 = "96420af7e0420daf942359df461f101a6ffe5a4b32a859db85e3a2a5740d3fe7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/uk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/uk/firefox-138.0b9.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "3669f03052c392d5b77f0d418ac9917889fa31b586d425c00f22a065f3927f05";
+      sha256 = "8730ebbe06debaf3207d9a531b8bd84dbf14379f06a1b9a14434f001c9c74c76";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/ur/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/ur/firefox-138.0b9.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "5eb49e9fb6bb4340f76fd551478b02f3bfc6fd31fad1da697d985d28b15238d4";
+      sha256 = "9a6c3c65fc5fa82ee89b6ca2b796d16bd227ca77df387262840a4b3775dc002b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/uz/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/uz/firefox-138.0b9.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "390bf6b6d3f94830e07aa5782ddcb54ab4c093321337dfa5e14a7d8f5d6f1e86";
+      sha256 = "4900d8eba1e173c69d579958745eb135aadcf197911f863461944d55bbbb372a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/vi/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/vi/firefox-138.0b9.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "165bdaf635e0a28aa5d613db298ba8deaeee612013d0196f9afab33c1158729e";
+      sha256 = "5ef94b23f1bc198a4fe5a089ec9d27c5410b1f446e666aa50f674888d36ce403";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/xh/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/xh/firefox-138.0b9.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "4a5e1a7695f7bf292cdd3837403c618592d18b8f688bc71c8dcdc4b13c974745";
+      sha256 = "aa75ae373bf281cf70c1effd147f51c005feb8c3cd34a151ad34a7b7b3894e8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/zh-CN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/zh-CN/firefox-138.0b9.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "b04cd8cfdfcef2b1a4b7499a5a3ef45b7a601103d38e90e8c8ac2c527c13ee2c";
+      sha256 = "c678705fc9d4f23b91663843500752628c30bc77c4b003ccf8b1a9d92afbeb54";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-x86_64/zh-TW/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-x86_64/zh-TW/firefox-138.0b9.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "c0339447201ce71a3cd645060165681c741c8aaa4b5d24df650cc0e5fdab2020";
+      sha256 = "4736c0abd7376347f4a2aefb7560c32cf7c43e47e5180199e67c66efe0779981";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ach/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ach/firefox-138.0b9.tar.xz";
       locale = "ach";
       arch = "linux-i686";
-      sha256 = "82c2c87253d5f6db635ee130e2bc5daffc5b2ae003d40e0c7672f75479e9eb1d";
+      sha256 = "89894fad304ca482951db3b4f1a699e11ae60e5814c1c39778a8e39993d54e5f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/af/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/af/firefox-138.0b9.tar.xz";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "d3806917edd78b7a74affc4abaebd3449ca20e9aba0dda7efc38c10ca70047cf";
+      sha256 = "fd40aedcb8533e86110e8aa1b14ae204a04a7174b71f4df266ed9e0c8126b96e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/an/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/an/firefox-138.0b9.tar.xz";
       locale = "an";
       arch = "linux-i686";
-      sha256 = "780eb3fc8f55dbfff3bc38c19d873ba893539c16ce3255ccf5b4c35408d2be38";
+      sha256 = "846242a63ef55a8051450f3965e6f42279bec51068cd7ab4819f65df1da10f4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ar/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ar/firefox-138.0b9.tar.xz";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "1b8417808203e81ae6c54250525a327ea41068d46097c6aa305942fda3299318";
+      sha256 = "962896ad8b97af44377e28abb76c5ae1d344219dbee62339419ed76f2e1e175a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ast/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ast/firefox-138.0b9.tar.xz";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "fc4f83e7849b1a1a468a1b045703f09dff1a608af7efe9f5c03ada2a942c8208";
+      sha256 = "3b741a6f64c0abebc4ce10c4806b2ea4535959faff56853db9f68adcafc2c576";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/az/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/az/firefox-138.0b9.tar.xz";
       locale = "az";
       arch = "linux-i686";
-      sha256 = "c46f3b824781113ec3d96f9cae36fc7395dea83c13906a7cd6c32130ec31a59d";
+      sha256 = "0091669358d879e7d4e2317af1ec8ba23408b13e157475a5d787b51ac04e5d6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/be/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/be/firefox-138.0b9.tar.xz";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "07e6326aa99755b9e85ad60391d2005d5c48344d13aa684ebc98adf157d0ecec";
+      sha256 = "3dd146471721b8eec89360ba25b2a61a6727c521a164593d1323ccd021fb13d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/bg/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/bg/firefox-138.0b9.tar.xz";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "7267bc0f6c7a45221d668e1929fb9ecffea24c5e0f762f4ca996ea372f31a720";
+      sha256 = "226d8eced2f6615208a856bdb212289f232775456f70dbc9de5ccb869c50d029";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/bn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/bn/firefox-138.0b9.tar.xz";
       locale = "bn";
       arch = "linux-i686";
-      sha256 = "338c90eef66ca73445caa3f0c935fdf6ed39fe2e0664bde58bb2ab20b43d2490";
+      sha256 = "d43481217bd985bf3590c1796d7d3da6dc6c7448e8787adebddcc6bda5d5b439";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/br/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/br/firefox-138.0b9.tar.xz";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "46f1e1644e4e205f408db4005116f0a33afc1a02fb9543b13e47963873eca0fc";
+      sha256 = "3386e6ed67c7b72521d0f6d5dbc70619b3736a493080e897ce557932d24973c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/bs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/bs/firefox-138.0b9.tar.xz";
       locale = "bs";
       arch = "linux-i686";
-      sha256 = "13b6eb7e199be3b14df5b714e5ae7b52f5644d27414ca55900d92e337ebc399b";
+      sha256 = "893d73b210f91839d30b8c06ab3b2af20ebd42f998020bb4fb3194cdc1805bb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ca-valencia/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ca-valencia/firefox-138.0b9.tar.xz";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha256 = "ecee14386be5f86791ca991352d1f5847bf1ff98fe33faa3d73536b3368afab9";
+      sha256 = "df345e3dbda2e45e5c620535f24f3ad6df0adcda47dfdfb0d062ce76e35f6a60";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ca/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ca/firefox-138.0b9.tar.xz";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "d8420e5a41594234f62f9726bf0d8a83e4e20cf0cd4368ca016bfc8d75e21746";
+      sha256 = "399bfcfcbefbbc14b7076c1b75d15a44c61e455c1bef06b54f8faa8231141e8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/cak/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/cak/firefox-138.0b9.tar.xz";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "9d0cb20852c0339a6f874b0b03bbe04b378e93153d437d641b91e706e279c22b";
+      sha256 = "8b2fc08debe84c88f76b39b5449041a3fb82ab9cb24c4c14b316ee688b9c12df";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/cs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/cs/firefox-138.0b9.tar.xz";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "23c7f46d1174921fae7b1f04673c0ad6a91278c1d113a3e10d5085ed6f88516d";
+      sha256 = "82bea1608c3f788499b07a23e64d784b1c2d53f4e6a023b3e5307da81c789bb3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/cy/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/cy/firefox-138.0b9.tar.xz";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "d9afdb01dc24eae7e0acac20519c2f491b456afb8f652689bf1df3e5c789a8b7";
+      sha256 = "d54240c2df1d0ff774ee77a73429732f2d2be0c00a80f4ea9e3b4cb90852350e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/da/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/da/firefox-138.0b9.tar.xz";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "2c4056dfcebe8d2f3572bfe2383b1ec7d1ce8f50ae6be7f0be466c630d88c23b";
+      sha256 = "19181e61774ef4310906fc09ff1d0396a5908becdf6b9e36b91d54d57722876d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/de/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/de/firefox-138.0b9.tar.xz";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "07a2a24aaa9f2069db525455f974adb767bb21c19e62b0e9e6694f65443aad98";
+      sha256 = "c705f6ef08281205d5698e1a60304e324012afc8858774b1d926dc6e1cd56c24";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/dsb/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/dsb/firefox-138.0b9.tar.xz";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "fd3048a427678edb53d41b9c6965c27963a362ab274ba7475ab76e25372033f8";
+      sha256 = "ff55e26a952fb6537a72368189b7be8950aad58b1829f0534f1ed8ce7e57d46c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/el/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/el/firefox-138.0b9.tar.xz";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "fd6d60ef5b03faea68bbd3133d0b5a9385eeca39ef0b9fa1822fe1eaef059839";
+      sha256 = "ade704a5da98041eb2a525fa9e8b0a8c651e064ef226968b2eadcf48e908be86";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/en-CA/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/en-CA/firefox-138.0b9.tar.xz";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "47ae9cfb743fe82c797285caa71084d40f44a8ec27e31589121c7242474ab3b8";
+      sha256 = "09e33d7f3e3197d9e96ccae77f0db355647b5c5cdc4ab36d44b603394b86fd3c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/en-GB/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/en-GB/firefox-138.0b9.tar.xz";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "809842ad556b86bf5d13f09781930be24ad1d9a95b91156d14bee6f8eb9f1bf3";
+      sha256 = "6971f080ea3b6978ad3db66f32baf9cfce0026f74a13fae21aee89687f9c7d06";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/en-US/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/en-US/firefox-138.0b9.tar.xz";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "0e09dd3df011e310b3f37c4b8cc4707730e8008e553fda1b7d192126ef03ae54";
+      sha256 = "26c5b243b0f0c3f75d8f8c364481b70a6789e5f77fbab69201f79ab916b6462d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/eo/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/eo/firefox-138.0b9.tar.xz";
       locale = "eo";
       arch = "linux-i686";
-      sha256 = "e4a563c3c190e5f16b6dc68bf20ee185bb3ef2010ac8b0f9c36c61d33e19463c";
+      sha256 = "a1b958fd56a86d1ab6f64c568ecfb51169e7d859995cd803999127ec4776934c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/es-AR/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/es-AR/firefox-138.0b9.tar.xz";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "29a3ffd8158843ef31bc72a597c885c906f13ea7716623928f4056298bd7fdb9";
+      sha256 = "c9bfc6821b53a9f6e200d042d4d9aa331662dab4daa1700a32eb03b2ce2118f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/es-CL/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/es-CL/firefox-138.0b9.tar.xz";
       locale = "es-CL";
       arch = "linux-i686";
-      sha256 = "cea3d6654d6a94c3d8b9d81c4da8febe0b339018943c61204e567c1487ecde2b";
+      sha256 = "d4dca0bb8c7624da40b642923fd14d122b50e06cbde078ba53a93be77e7d6d7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/es-ES/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/es-ES/firefox-138.0b9.tar.xz";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "2a55073ed04b1091dd3badb1b9dc16e53a120e6683a0ac749cbccc807933a3c3";
+      sha256 = "83e21b44b770d6c0fd9e07dc50b39e4c8d836d57e2ec8bc3d1f373b0e93c7b97";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/es-MX/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/es-MX/firefox-138.0b9.tar.xz";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "1bc4e310ea2a93dc5e789ea25030fe4575f24d3350c0e09b541fc22be91c03c4";
+      sha256 = "6df7ba5c45cfe788f0bf8cf9e9b6fcdb7f23ea5b8504d66cfde7bddafc1e4ddd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/et/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/et/firefox-138.0b9.tar.xz";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "6a5680e7c67197b3cbd31c42a5c82ca88ee677abe91c23cf17e016fb056c62e3";
+      sha256 = "958b84623adb5e7c7ed9e298da6bff103e4322710fdd5bb782c484922985ba31";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/eu/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/eu/firefox-138.0b9.tar.xz";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "41ca8a720ca25f9c95bf3e0aafcd955ebf84b562347b7f78c8026484efd6c50e";
+      sha256 = "457e57f9a55684671748240a72edd9c6134324fa1c75204dd2d9612a30e6f325";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/fa/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/fa/firefox-138.0b9.tar.xz";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "9db17ec5c9f5d8cf59bd3e5d0eace6e6aa82b23d8b6b28f92d6b43beb3061da4";
+      sha256 = "d774345364c67bb61b7e76efd9503eec409f75cc92f3c84180f7b8b045775927";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ff/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ff/firefox-138.0b9.tar.xz";
       locale = "ff";
       arch = "linux-i686";
-      sha256 = "55539014cd36b1477fac3338e778a6f9d5f277f898305a9e3ecafa1581001a7a";
+      sha256 = "d02b6f69339cbe6dc1d334d48e85d4419c38d71b401a3205eae8fde17ee2a61f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/fi/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/fi/firefox-138.0b9.tar.xz";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "59858f9bb2ec844299b9066e6eea42fa425f09ecbaa9b6e1fe1c0f55b7fb0da9";
+      sha256 = "2e50df0c5dadc298a8f721d60ab948ffa083a3c12834e207977d9cf3a64efe06";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/fr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/fr/firefox-138.0b9.tar.xz";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "53bfbf13ab4461d48e773ebbc5f4d79fd21b2bc99a72fdb1fe02ad2fd7dc0a25";
+      sha256 = "9615920c2688134eac09812d6c0f02022c2da06e77b83e03ad82ae9af187c40e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/fur/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/fur/firefox-138.0b9.tar.xz";
       locale = "fur";
       arch = "linux-i686";
-      sha256 = "cb5fcb431b8f06120eeced643131e02cbd3aa357e83e6ba26494e12755a8abee";
+      sha256 = "89d360207bd2fb523bc2ad743930524e406f15978b787cf679e05e2babe2dfff";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/fy-NL/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/fy-NL/firefox-138.0b9.tar.xz";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "262ad80ad3758940b9f79ea6ada05716c48c319b81689c4faad6b8a7403dd18a";
+      sha256 = "7944a1abe59442b2a6e06ccc027adc18acd8dcc0535fd896dffb21ef4539c038";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ga-IE/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ga-IE/firefox-138.0b9.tar.xz";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "691e3bfff38e33b965bd091c88466f20c0527b5d5e4aa7bc2b6e8cc78a1399a3";
+      sha256 = "2490bfcb417c036236f39ce5ae87d5fc9ecb5dbf664cfc7b166d7da5776112f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/gd/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/gd/firefox-138.0b9.tar.xz";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "fd6df225e4ba88409aec798102c164cd249aaefbb903efceb3e6dc1b64343801";
+      sha256 = "e6db2fbf9a1fd51dfd089347b2a69d1cb67c9b79e93508da9f2f209b27c7c478";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/gl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/gl/firefox-138.0b9.tar.xz";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "ea2424dcbeab7d166eb8261435d92a7f7b3d320cf22347f4b939fa670bd79508";
+      sha256 = "9d7f9108689a1c4124ac5cea775350cd5ee22d1e8c1ee0bde75f7cfa95409746";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/gn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/gn/firefox-138.0b9.tar.xz";
       locale = "gn";
       arch = "linux-i686";
-      sha256 = "3578232b57561ec137dee65665e663e55f96351013836f30563bbded400e79c5";
+      sha256 = "04cbb945ab2f01a16864b7072efce947c165f3338b9eed1ad4a67a1e051a6cdd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/gu-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/gu-IN/firefox-138.0b9.tar.xz";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha256 = "62f32417b4df18a653526aa8530c271c08327d942edfe1b2ddc50dcbf5b9db27";
+      sha256 = "35737e02983683729f962558c5850ddf7261a95fe99f21358d2d89a0bd25f44f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/he/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/he/firefox-138.0b9.tar.xz";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "39f8c4062db93d1eaf31aee77ce41bb0e7bcfe6f0c5e5f1efaff4007f8a23e20";
+      sha256 = "a8dd0648697d3a3fce9208efd4419dc10ebece434af32921b93373b6edfec703";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/hi-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/hi-IN/firefox-138.0b9.tar.xz";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha256 = "e535265a168998b2e874c2fb1ee7e8e3cb33512a2bf12691b4caf3d2f1b2ffc9";
+      sha256 = "9663460904cceeec00fc23c0ac6584da8597f0d110b1f81d0fb86e4e8883917b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/hr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/hr/firefox-138.0b9.tar.xz";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "5e541b931fb7f926508094e1e0d96257c3ac2738bdb07d3f88f0f64a5c59bb18";
+      sha256 = "b87651ad298fc9f7f7a9f361591529643a1f84edd08c8c43c7ae2a65bc550431";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/hsb/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/hsb/firefox-138.0b9.tar.xz";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "3ed0302d06f8fda57f21a8212915d5964c57bef76c0ed5d2efc5e039c4241c38";
+      sha256 = "a0ef948a3da1330f075f05b7156bcb76f77f32f0ec63d7a76479f8d8c393132a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/hu/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/hu/firefox-138.0b9.tar.xz";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "2785f316c78c7838ebe3799f2f6f826ac2fd8835a983ace01caf79ac95c1e2d9";
+      sha256 = "4509e62b0d60cd1243821939bef6b3939eee045dac4518368a60b72f6f7f8ef2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/hy-AM/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/hy-AM/firefox-138.0b9.tar.xz";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "75245e9b01024eae59cf7292ec32f5bfad570fc3f9e7f224b497f5e44fa8ad2c";
+      sha256 = "4f3950d83a428b9acbad9634ccff5a5e3ac376e360af2f76dbace858443ea9c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ia/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ia/firefox-138.0b9.tar.xz";
       locale = "ia";
       arch = "linux-i686";
-      sha256 = "0a874f16702500c5895e248f7230c245a9115c09e4535132f826807b00f84757";
+      sha256 = "f0060c657b60a0b14e38f48ddd531256912c375a0213ee9db411fb023d8d782c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/id/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/id/firefox-138.0b9.tar.xz";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "21114d8ba4f1ec3ab71b8f6b59ba24a8ad7ee8449be4de6acad6ea45d75b8d6d";
+      sha256 = "4e1ffc82b1ebbdb66ad723ff262b948d18e2030dfc63fd3b7e04281876f43664";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/is/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/is/firefox-138.0b9.tar.xz";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "7fc45cd282d08c719de85b2fefffe82fd51c89c281665b9bd6b9c592c5e0ac6b";
+      sha256 = "6fb23628a67f65721205a93b216325f2eca2ccd79e33eaa51c69325ec3e9a082";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/it/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/it/firefox-138.0b9.tar.xz";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "6b3728f3fbc3241c791d801ed35d353c047faaa0ac9a34a8095d556a4c6ee252";
+      sha256 = "8ffa77b4d9d84dd7a574ca012e3ee6a1340b8431a8b17219b3da48235fcf39c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ja/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ja/firefox-138.0b9.tar.xz";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "108ac8e11ef9a975d41abec22d281cedf7f9594a7c8c7acc2cd8e9ecfcbb091c";
+      sha256 = "0c08d895915ab5720ce864a8e8ce27b07d95bfcc350723e6d323d3237fbe313c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ka/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ka/firefox-138.0b9.tar.xz";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "45f61884989b1f53db1579a945d9519586f03a8a6342b21e31488a3c1507e796";
+      sha256 = "d5b0abecc7811727a93c85535a4140e0a68bd800a7987d89a4992b94caeab132";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/kab/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/kab/firefox-138.0b9.tar.xz";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "d50b916265b19eee3af39b178d96df34b0250269fc303d327138cdf4caf1d34a";
+      sha256 = "73c48e63038e2422d9912bc6af71bd7793a0a9eef96344f35a7141101e23b561";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/kk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/kk/firefox-138.0b9.tar.xz";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "7e8b09591a24da144cfc18ce960e27bb545f10e4375d0c5f87340fb8532a3608";
+      sha256 = "2dbafca0507719032236be0d1cf0f8cd3e2f54e5e81d46f58847625ee60eea2b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/km/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/km/firefox-138.0b9.tar.xz";
       locale = "km";
       arch = "linux-i686";
-      sha256 = "1e538b6232eb0f8cf380b171ebb0a457d0f954ca57b09bad1beda3e00379b260";
+      sha256 = "0d4acba5c88bc61e6d55d8c178e33036072302cb87e85db6fd23e0085816a1d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/kn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/kn/firefox-138.0b9.tar.xz";
       locale = "kn";
       arch = "linux-i686";
-      sha256 = "0882550f1bd56e4a893e8138ca3b947e4be6d3274de4e1f271bef1fa4c82701f";
+      sha256 = "2a9315a50c7ac26b0185139cb677e7c032b32c717292e6c522f8db35548fcc55";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ko/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ko/firefox-138.0b9.tar.xz";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "24262bc4823202d74b5a34dccc233c186bec39563779bb62298f3496fe692efe";
+      sha256 = "7d7e8d7d211f3e9f3dbed52da10135f7fed7fa8b45a6b42b2a887f6bcbc06b72";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/lij/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/lij/firefox-138.0b9.tar.xz";
       locale = "lij";
       arch = "linux-i686";
-      sha256 = "9ff490b89818589d5e5e78b6aadee160a5d1c6087ca0f2a438b640420522f8c7";
+      sha256 = "8867659c881c8d92ca5e6e799c9cea94948046738efe702e519e583abdaf936d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/lt/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/lt/firefox-138.0b9.tar.xz";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "c5d5a9593fd4461ac91ebfe968c6ac530f5754337c7fe87664b1525aac5be424";
+      sha256 = "2ad32eedaa77fcd4666b0f1196c061d761c9775e6f03a925ce1d7c6fc7f0f7a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/lv/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/lv/firefox-138.0b9.tar.xz";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "64b17e92e2c32668cc3f70c87cde8faf2f2abee7dd24b24740486f179dae47ee";
+      sha256 = "5d886b62bc55e6ecdbd3f0f08a75716e43073c9167600a25fdba212b52628155";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/mk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/mk/firefox-138.0b9.tar.xz";
       locale = "mk";
       arch = "linux-i686";
-      sha256 = "3b5bf67082b1e66d9c97b83a030e2ef5dc752f36a0ba689bd58c94841a93e22f";
+      sha256 = "8d7ce8f4d7e4e0f79239eae01b0f93de7277c14ee57f6818900f1d74fbbe913d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/mr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/mr/firefox-138.0b9.tar.xz";
       locale = "mr";
       arch = "linux-i686";
-      sha256 = "e32f654d1c2e19f9c63afdcb46896ada19b668c81d4fd5e6828402a784543799";
+      sha256 = "849214cefd34b75b15de9cb5926c29b961c8b4881a01871c53d8b885c9ab02f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ms/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ms/firefox-138.0b9.tar.xz";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "5738e6431e146cb3cbce5e5541c9b18976fe856a4b9ea708bd219b5eb0a9a59c";
+      sha256 = "a24f9d600b3ce0a8561aa99cf5fffe90f00c28bb54c9dacd472ca08f1df0eb48";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/my/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/my/firefox-138.0b9.tar.xz";
       locale = "my";
       arch = "linux-i686";
-      sha256 = "d55d7cbdfb5f74bbc538262f0030f40a84e8f2ebb5b2e30250825657ad4fbb76";
+      sha256 = "ab5754a38510b66cb23f2dc24676b8d4c39b34bb7f1806547aa55c72397d4d65";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/nb-NO/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/nb-NO/firefox-138.0b9.tar.xz";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "e866589650793411758c0c9bf0a565b72b536bc5387abe5b580a2ec12673a779";
+      sha256 = "dde5193f0ca8a933216627d92dbaa9e19bd4f7bf6f3511a58d1ac81dc8ef9556";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ne-NP/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ne-NP/firefox-138.0b9.tar.xz";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha256 = "bed7926025047db7c44fe4151b7cceb7c103d03bf8af397652be8bd924a5d5a8";
+      sha256 = "c02e890883d586b575224a915a9a5bf16eeb6da1d84ac92d8650c2a8a10ccb81";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/nl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/nl/firefox-138.0b9.tar.xz";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "ee8f89a559726ca9997a1224bd5df2c0c9f7f643bd3c29f53581b5946b34cc27";
+      sha256 = "1a96b2068406b8c155d73d408294f025f161342065d2c5359e36acb0cb685e71";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/nn-NO/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/nn-NO/firefox-138.0b9.tar.xz";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "cc98a51a3df16cfac3e1462a1989cef897b8153b0d8e34eb55cd65bfde8cf27a";
+      sha256 = "df309c090da0637354b80ef39c4e83482e107dd2c9d6c271e02bc46b9b5b0463";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/oc/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/oc/firefox-138.0b9.tar.xz";
       locale = "oc";
       arch = "linux-i686";
-      sha256 = "7e839e8595acaaf7682de705962a2b36b15137a4a04b3930e371ff04e43a86b1";
+      sha256 = "c5512c9718b52c21581035327f7ea8df840785e54d9dba9d6208c993d442fb6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/pa-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/pa-IN/firefox-138.0b9.tar.xz";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "b70f3e9bb5da8564854a160d0e627f4993cf771890cfa7b439e4de2d227aaee3";
+      sha256 = "d02302098b4308df71c625c0939e590748dcd53012a6d3d6ac98a3e0dcc2639d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/pl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/pl/firefox-138.0b9.tar.xz";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "8d181ec90398db918eca6a1c01adde2a522f36670b74669bf373580888cb196d";
+      sha256 = "72d357e0a5acafc716146a38397bcbf8acdf556495a03da1a112de27f263392f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/pt-BR/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/pt-BR/firefox-138.0b9.tar.xz";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "567e6126e872aa715f9b6c4ca7fd1f2f54a43fe18722fb1c2496107b0c29b674";
+      sha256 = "5b65b370ba52bb1dcc70a4b325836d5872681a3ea187b3cd94cac752af7645fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/pt-PT/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/pt-PT/firefox-138.0b9.tar.xz";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "18e4edf85933b25548405b80b5c401ee54bb18ac9158e8e1a25c6f5ada11af50";
+      sha256 = "bb45fc8efa8ec0783d8c028ec363682697d326bb59de986541c9690e6a748d05";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/rm/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/rm/firefox-138.0b9.tar.xz";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "abbff59761b6661e6a65390bfa14a82e63ab5b4a17b84cf2690b7b405f33fc35";
+      sha256 = "d9261888fdef4083a4b8e65cdced18e036e1f453322b20b9c095a15f44cf55c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ro/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ro/firefox-138.0b9.tar.xz";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "181ee97fac8454ee52766669744dcf5817f951fb9eeb705fef42db87c3ff3383";
+      sha256 = "cef2a3081b5f057b864095c74c74b02ddbc8715861a00c73ec268f6c62e7636a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ru/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ru/firefox-138.0b9.tar.xz";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "f7e48615a4a2ebd72c7e65ad76ef3601dae838ffd1a3c9ab70d5f2a8c864b188";
+      sha256 = "618449ccfda5ca281799e6a53887e5ab82b0c6582f2f8bb89d756bd5d90e6bb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sat/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sat/firefox-138.0b9.tar.xz";
       locale = "sat";
       arch = "linux-i686";
-      sha256 = "3f5afab0a5c741a7f8d711001eff302f1554a7635d66c0fb870fcbbfb7a18031";
+      sha256 = "d1df51654703a7aee9009f0fe19646158a5b8b40f4469a68297161835e473af9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sc/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sc/firefox-138.0b9.tar.xz";
       locale = "sc";
       arch = "linux-i686";
-      sha256 = "be537d34fed5c39f66dac88030a4569cd733d8c69477b1c94e2a4ff430956eaf";
+      sha256 = "498f18bdf582d6cd9c8508dfca07e8c9b429cd2c7c3533a5088431ab45e9ff91";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sco/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sco/firefox-138.0b9.tar.xz";
       locale = "sco";
       arch = "linux-i686";
-      sha256 = "91cf5eea447ad484c68bc806ff386731f5271aba5bfc3a41d0ae1312675ba601";
+      sha256 = "92178b44127b1b3b17a66b3b7ceb8fed1e62d2b47863e82f9236984ff9b0e5f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/si/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/si/firefox-138.0b9.tar.xz";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "2a89de5d16792780d54a8f2778a40aebe7b0b7cbd9ee70a8177ceb14b633f171";
+      sha256 = "df40ad66bfcb8d668c0884e98904a3cc795c082a7eb9323215689b0c096b32b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sk/firefox-138.0b9.tar.xz";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "f319e5ca33436f352f2e338fd222a5a6a586eba60dc5800caf68d70a3e3160a0";
+      sha256 = "432aac4bbaa20a8cdb94978dcade325895b2ad902e5cdaf576c3081237458fd9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/skr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/skr/firefox-138.0b9.tar.xz";
       locale = "skr";
       arch = "linux-i686";
-      sha256 = "d61ab175fc31703d24832a266f3cf99e15e1aff426dd632a7ab2654f50f131c6";
+      sha256 = "f0f1b1d95efbefe60565c4417f92d2516ce4e8db33ccb3c9c311ad254ab412e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sl/firefox-138.0b9.tar.xz";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "b3a4ebcc906472edb50681011e9bc1c6d6089d258e055a72aadc53819bb30f8a";
+      sha256 = "b25855ab43daa7c65edba0e078b85fbe7312de07289c4e05b1b5d5ab3c5ccd10";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/son/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/son/firefox-138.0b9.tar.xz";
       locale = "son";
       arch = "linux-i686";
-      sha256 = "5be0c12e0e83bbea7b053b4df51ba7320ff0e214822ce14e5d14c9e44971c9f6";
+      sha256 = "79591504796de1b699a8febe19f038fee6e21c53ced325671b524924d60e1fcd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sq/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sq/firefox-138.0b9.tar.xz";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "e5a6db327af4d67af18065f1a5d18e2be7bf9ddadcb503e8575e101250bcdb66";
+      sha256 = "4aa03570a5770691d44c1b516b07a4fbee49e8b6c7c49b714d5c506ec8f0cca7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sr/firefox-138.0b9.tar.xz";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "07994f4bd7508703b7a5139d5d8477f393456db89cdadb0a51c968f9f464c4cd";
+      sha256 = "6bf3b13861ab008fbd2848638ca8e31f4908b62653750311bd5d04b943df9a60";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/sv-SE/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/sv-SE/firefox-138.0b9.tar.xz";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "82ff6854db693f27657f7debbdbf97f43fc3f60f52da7c8bd3c87534697ff4e7";
+      sha256 = "a5147c697309b8382b3b455f88fac597edb69e9b86bf50fbe82941a643e63077";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/szl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/szl/firefox-138.0b9.tar.xz";
       locale = "szl";
       arch = "linux-i686";
-      sha256 = "9eb87a599a91d17956c3e9c7a7b06a8e7ab9654eea65f71a3d7fa5090a89f117";
+      sha256 = "3eecde28f0d74b81c89784a8382b8585bc71b2e3f668753b0ffb800829794c9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ta/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ta/firefox-138.0b9.tar.xz";
       locale = "ta";
       arch = "linux-i686";
-      sha256 = "c4dbba37fa0a342e8c6088f479f42b3bc8c3d53f236334616bbd14a8dabd8df1";
+      sha256 = "81a448c362b79e99ab5c81992f1c0a898bc568dadccbd8ecb001507d177eeb39";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/te/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/te/firefox-138.0b9.tar.xz";
       locale = "te";
       arch = "linux-i686";
-      sha256 = "909784c8df2dcccd9e00fcc87bb3d6cdcaa95da4654ad978a11a66a645de6d3c";
+      sha256 = "68549f4aa2148b1a0fbccca32dc9ece402940eed6a739017bbe21f6085607e75";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/tg/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/tg/firefox-138.0b9.tar.xz";
       locale = "tg";
       arch = "linux-i686";
-      sha256 = "19ea5484c1f9f99af606a500ac6eeecb12dc4f055a1d01646f1071907a36af46";
+      sha256 = "deab8219a6f0e6fd29366337286a9efd5169f81aa67da43de0dc455ecac94fdb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/th/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/th/firefox-138.0b9.tar.xz";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "673f47e625f03623772ad524381ea0e1a8a602410373b99b4cb71924ad765add";
+      sha256 = "b17593081414d93c346a20455e0fae8c01c3fc1d76ccd604ac64498ac98d3208";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/tl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/tl/firefox-138.0b9.tar.xz";
       locale = "tl";
       arch = "linux-i686";
-      sha256 = "53eb82c341b3c6f47b0c1771399544de8fdef59013a359062ca58016d38378b5";
+      sha256 = "1a5880027e379bfcf6c111b5a71cad5c930e2aac3921d6fb61c11173fdefbdaa";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/tr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/tr/firefox-138.0b9.tar.xz";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "58cf45699c6755973d52bfd383059c9e0136307930aa8ada6898b48269ffe4ee";
+      sha256 = "f009df9f1135d25a99892918ef5a2aa012673cf2934bd81319a98e76aeeda218";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/trs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/trs/firefox-138.0b9.tar.xz";
       locale = "trs";
       arch = "linux-i686";
-      sha256 = "ab33fc658e6d8ffda3a78979a46bdc10b5417aa6895670fb1e9878ae9d87fc6a";
+      sha256 = "bda503e515b051257f797daf5677c4063aac06a29b86b1f8e86f91b1e5dc04df";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/uk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/uk/firefox-138.0b9.tar.xz";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "e2cdc873128c95e7e30fcdb93f13ce8a64d5531508d0d2db8acf1aae604bb697";
+      sha256 = "64fcdbb6dfa902c320f5df52c5e9380c5d092bab18f874cdfd0d953eca7f1021";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/ur/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/ur/firefox-138.0b9.tar.xz";
       locale = "ur";
       arch = "linux-i686";
-      sha256 = "45f67ee0b8275e62b95b8a83f4dac483a0373c374264e8bccc1d24cf72d9be3a";
+      sha256 = "b16eaa083626d390e733298fd17c824967ba71594b61fcfe3fb06fb4b7b20b8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/uz/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/uz/firefox-138.0b9.tar.xz";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "c2dc005b058a65a5d5bcfa2b0b3368e82696b66428a2aa444503afb303b7a73a";
+      sha256 = "fde686b53a4bbb25bc5cb524f259fc57317550197160dc4d05c2158503c68f63";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/vi/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/vi/firefox-138.0b9.tar.xz";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "2b6cb8f3ff3ac076e160bc3c8e477a5281cf78c78242e0a7f7c99c1837c626cc";
+      sha256 = "862e225b537c9942f8066c375f6a266bd10cf30f7995042360025c546ec3ac14";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/xh/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/xh/firefox-138.0b9.tar.xz";
       locale = "xh";
       arch = "linux-i686";
-      sha256 = "4e17e93d6267555f72cb7fbc01c569cdedff5b03327499651062a8b9c3c2e75d";
+      sha256 = "6314a7c898a8a371284f85c75948b1fa17bd71f36a38285810f247ecbd5e835b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/zh-CN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/zh-CN/firefox-138.0b9.tar.xz";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "ed47d919d59e8f6eb6e2b646ba47f7c09dde321b85ffc81589f12fa6d92e9d76";
+      sha256 = "5fcac58db3829a7ab281fb76aa4aae0467ed593d1bee530b42cd2a72e4d305dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-i686/zh-TW/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-i686/zh-TW/firefox-138.0b9.tar.xz";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "16b96c4f8a09e54a9efbef8a230f1dc254982d5eb7ac41c68ab89c34285c02e1";
+      sha256 = "08f41e28c063e2f470138c0be4a9ebee5dcdb57611ebd9a9fc5f923c28410ef9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ach/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ach/firefox-138.0b9.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "3b196277503005df9f969bb1543ff861b6cd42731cbe11bd80eecc7e43c1ade7";
+      sha256 = "b3a5dcdf90048cc49bbe57cfd68e4f210bb30518088e48e480a58902e8563091";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/af/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/af/firefox-138.0b9.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "4c4c1720d79ad857c343f139cb5858b9b762cd57f37ce11cddc551884bc9c046";
+      sha256 = "61616db98577db4d813f3b2712fa1774d5da4dc7255965fcee5a680c264f6f40";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/an/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/an/firefox-138.0b9.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "1591a882a0e01e85d5d6558cd4cc32d2fe83f4d2774fed899b20162801abae9a";
+      sha256 = "3dfc27a2d687c00b48828c9af94b1a97dbeb9d7efd65092794719dea0361c149";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ar/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ar/firefox-138.0b9.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "f401ae073f054e7961898e2002281457a67434283293a2777b8ee55d8e3746a5";
+      sha256 = "014a805ce15b122479c219c07c8dc1d7f0aaab69ee79bd7e3f32066dba41f591";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ast/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ast/firefox-138.0b9.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "c3dd45c3065affbf8c9659d17217e797c305589a5dd45cbc4429dfa7b6278af9";
+      sha256 = "d4e0ddc34e456c1efefd2ede0a73f6b72f4ce2a71b52cf270deef8b947afb153";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/az/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/az/firefox-138.0b9.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "7e6f798ba0bd0498eda602f138c83865046eace972f4dd7f3a2dfc2dcbd68f44";
+      sha256 = "cc96766d10bebe896deadbb7734ce79f43b1d1f5cc031eddcc65b70f1f0bf1b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/be/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/be/firefox-138.0b9.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "b9b7e36c7db06ed69e63206d398fc5383308b4c2fd39924ee79c5162e6441831";
+      sha256 = "aa78deee5a644cc709c0793d7864fe613a8a811a4095978fd700ea83cff53926";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/bg/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/bg/firefox-138.0b9.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "6a2a894f19ac8299838458aa6f29a15ed5018b018e5de3f79b490e18ed54bf4e";
+      sha256 = "a3fac26ec3379387260297a207a3698c74704cb296d2ba52c17ce712dfd6b0a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/bn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/bn/firefox-138.0b9.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "e2551e717cd11894f59d3f0c31f4b29b1e06d559173e8230404baf984f803d7d";
+      sha256 = "bb51c9c58df3fcc342117dcfa52efbe78f5e42e9f4eff42dc30b095563ecc165";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/br/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/br/firefox-138.0b9.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "906b66ff21ae7ce07aac26048b94eab58ce97aa625d5934631c82e4116c41188";
+      sha256 = "a609173876f5ee8aabd2788cfa97a9f10c746c0cb4da45a47c996e85a5e95837";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/bs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/bs/firefox-138.0b9.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "f9195437102901f1064ad147ebbb13b62ad67dffe7ff2f2cfcb1eccd289489da";
+      sha256 = "d4760426b56355bf41a2576938ce69529f7dc3ece3bcb240b3895a747ad7a5e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ca-valencia/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ca-valencia/firefox-138.0b9.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "383b476b71cb2388c89ab67876fcaeb1366706babef769d819e10b87deddc397";
+      sha256 = "431e4ad0950c85baf95a50fa23e545c57ac8ac85f2d429bda9fd7d1fbcb0a350";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ca/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ca/firefox-138.0b9.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "efc0ecefd65385241e3002a94707f798da83062d955262c8e8177c466d8fb6fc";
+      sha256 = "7a45db02f918b511399e2ee8c39a6e35be202308c1131e8532330d02843c3789";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/cak/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/cak/firefox-138.0b9.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "736255656ee54d35d6ec58579c95d638c87746064f4dc3e4fc9ecf70ec830095";
+      sha256 = "58291146a026b5687e2fb8470ebd6973d1de4f65a8a9bfddf03a0477a192d98c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/cs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/cs/firefox-138.0b9.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "42405a06e3546bdeaec8dfaf0a5a946580f5ca2b61b9c2618ee744beb5dd2bcc";
+      sha256 = "ae76e0fbd3eb5fc9ef01898e29da8e8583095257fa10453eefafb84e624389c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/cy/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/cy/firefox-138.0b9.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "fc30088851a876897b0b8c5518e3e43fdad61eec91defec5214644b3fabbc90d";
+      sha256 = "26733d6bc8d8a67f2dbacdea565045f619ecfe2a53bcef17836b1fa5132b3486";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/da/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/da/firefox-138.0b9.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "d26d5e1aca46c34ff6c37436db222671212b921d7f21f403bdae1ab378dca4f0";
+      sha256 = "5fba08c281f591ae5361df0ea1fc5415071228a4d4fe5bd59fdfce2f2ac4af48";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/de/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/de/firefox-138.0b9.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "e2494b123723b573fbace51a39aef7c4bbfc9f3d371d60bd8b21534053dc26c6";
+      sha256 = "9f61e04068005e94a75b412bd5e7f2b098825a8f0b1db65dc3bfe833ba82d042";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/dsb/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/dsb/firefox-138.0b9.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "f3cefb7ab04a7ad3787e326a1f7a25127e285468ea9c29abe91b90bfa2deb192";
+      sha256 = "8e6508d47efa031e918cce5bc12fff6533dc7bd14652079a9f6e5fb8c31277a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/el/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/el/firefox-138.0b9.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "18e759e3dd6a7d64549428ee58cdc5abf99e199dff7e8108bae0d4ec1145323d";
+      sha256 = "6f55e7c404a7b717e8b08026cdf9008e965e0f7c126506dc5d9f3634b9d4ec0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/en-CA/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/en-CA/firefox-138.0b9.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "f59123050424c550e09a40115d61dd3356a6e2c38d975618f96f7f2a1b28eadc";
+      sha256 = "8e9e4f753958ab818c0da70c63083fd48a9b9eb3c223749f033b68e4a6591720";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/en-GB/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/en-GB/firefox-138.0b9.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "5c999fca7a054beb4566d9c7a6322274dec7a77ceb276abbe18784fcd41e54b3";
+      sha256 = "5f0c8566c3bf8a77286066ec9f8c2d5dcbc96a70f7e20c475481ce35f4912445";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/en-US/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/en-US/firefox-138.0b9.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "4dfa71b44101481e2b3c24133753af4fc89ef67f8d78cca03f687e5561e104d5";
+      sha256 = "bd505a4382ac7712d3c3ca078d3a61b0f23aa6ac8524f3c1492f160760f90522";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/eo/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/eo/firefox-138.0b9.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "add402adf44e69a7c70dd5628635a20dae85825d29c6513bde49c0a3713abad8";
+      sha256 = "5603cad76d242acae6fd09b215959733edeb82f3b6dd7584e0c4f8b7a963fc0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/es-AR/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/es-AR/firefox-138.0b9.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "3d061865ae2248b82d48a547bf7a790cc7a3738c8b504f9777c5733ef24f8572";
+      sha256 = "aa55cf4b5c45be8ce73a198dbe95f549940d2e46481c4db12fe12250f56f643f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/es-CL/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/es-CL/firefox-138.0b9.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "83cf44d063db1cbb0500c7db456377eb2511d7b87decc7efe1e0864ef924cc71";
+      sha256 = "34f0b4ce329cb4baeaba6ae6de573083bd7e6f0968a94f4c8f9e01098c19971c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/es-ES/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/es-ES/firefox-138.0b9.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "06997992d5a1de81e5feb78c4259b8aa54ab79f3eda23ec24b620cc1836dab70";
+      sha256 = "1cd37693cdefec97b03f2819188674bc78726d3816a70e0cd516a239d788b12e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/es-MX/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/es-MX/firefox-138.0b9.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "21911f988a6a69eb9cfb1ed67199eb48e35922a1641c290e996a2bd31a534fa5";
+      sha256 = "29aa931f1de67ac4b4629efacd5b87d407ffd32dd178c6742381c70b92dd78e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/et/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/et/firefox-138.0b9.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "986ca26d910b6eb23944c6cea9933b16cf8dbb849f5d5c9394a806293b4d628a";
+      sha256 = "14bc35cbb1361fd4c94796b44f6bb7a49023a7f3b402f9bcf056c96828fa5e6e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/eu/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/eu/firefox-138.0b9.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "c92a2d15ed2643501b20a01ef41c23331214e4f8f973acede13a070c99491e1f";
+      sha256 = "8bb160e6b106bc8cd73c2e5effbadf06098635f26f8a61360a6791697c173829";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/fa/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/fa/firefox-138.0b9.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "dbe2930eefa9ec5de73803d8df25332b50a9ccc463445318e344091d7a37e745";
+      sha256 = "84af9ca5b7f6d1b0bc04c53b97aebff06d9abe5a97763fd44fe9312535f68d7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ff/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ff/firefox-138.0b9.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "b40d33fa1cb6c635f9f32ab353006d1cbecdfeb7cfa9fa409c9e2e5a1e641e3a";
+      sha256 = "122fb1ea611489489315197ac978d9c5611df18963258c904ca314399c65494b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/fi/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/fi/firefox-138.0b9.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "14f31a1c0bc7dcdbddcd0bf8f77fc76e0b07d88063b0aecd192e71350e1ea071";
+      sha256 = "376bdc8270248da5c87013cd77d9745ddf78072955be2d124de1726d9bf84a16";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/fr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/fr/firefox-138.0b9.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "90a857a5ff729f082d9efe2836758a5a9c3657bd903b83f4ff0f31c351452d9d";
+      sha256 = "e29430e6192fbfd9a7b21fda2e7ea97fbc3c22c0ef73ae88852a4f8cbe0a2c35";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/fur/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/fur/firefox-138.0b9.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "46b92c4ac920d55ee56f91962d4ce3950cee6db210c1966b6c2e770c1c4ee254";
+      sha256 = "2379c204e2880d13b1469232599620895e81f014a8cd8b9ca76af48fbb0b36cf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/fy-NL/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/fy-NL/firefox-138.0b9.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "05120cf0443af71dc59429bf17ad3cc6dba34e6327833030b7358cd2e4223b99";
+      sha256 = "2675eee6a02884e89d89dd6f1b890965bbf4b1c9cb6133ffb1859f58a5370aee";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ga-IE/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ga-IE/firefox-138.0b9.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "1831a5f2d1459c59641547d365b3e5580e9507fb212f6ebbe75b3d81559ca958";
+      sha256 = "9e3c2e165a0781ccb07d3df328f825167da645779e666ea00e74af478fa13ce3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/gd/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/gd/firefox-138.0b9.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "970724b0375e8d311bf96c657fab37943e185efb7047e6ace7d8edf96f5949e0";
+      sha256 = "52ed80ce3510e6d64599e23234a0e0bcb223406a65b7ddc35d4afc903b1e1d6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/gl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/gl/firefox-138.0b9.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "9dcb3ff8bd2081947b84c642b0cb950c8166bbbc341ccb437e64b3ae5ed0d03b";
+      sha256 = "e48b93aceb646321799b04ee43fbde6cc863ad99c63f6d6c12f79378672df3dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/gn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/gn/firefox-138.0b9.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "059a2578855b0b54d26e133a936e9aa0fa6d08178397c0a371700aa486e673f2";
+      sha256 = "d377e6f7b97fea0bc0ce80cc2cf7fcf60e4ac3e5601599b471a017bd2e59d525";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/gu-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/gu-IN/firefox-138.0b9.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "8fcb88286518948765b1940152621c29e8a3a68888b1bad20ad3782201d0c073";
+      sha256 = "9240c39ae1ed22715a9eb4179191ff8415a499e70dfe167fb599f425467b1ab3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/he/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/he/firefox-138.0b9.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "40e1193a32f7867ad96e70211f1fffe4be966730ec9e5a2de6f62510bc46ec18";
+      sha256 = "5c867a8a82947d7489e7c57206f49f73476a29c0a519b127584f33a26acb2c8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/hi-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/hi-IN/firefox-138.0b9.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "b4b22f94dac456fbd8a660abffe79c7e7394efc699f0fa9efe64d0ade69a47ef";
+      sha256 = "f49675fe5e4c934485a47deba2646232b7f110a0264b3d072d2ac327293e1e77";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/hr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/hr/firefox-138.0b9.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "5066e48164d76550702532513057746e43b09903a1253a5b21f8a87277f888b7";
+      sha256 = "c9bbaa0acfa79eb9be658b49e8af0e2abd3a7a8840dacd78281fd38ba187925c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/hsb/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/hsb/firefox-138.0b9.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "3f785406522834dedc9382b084c7ce32d12c9fdf37a62a4dc0ce1272f6900e93";
+      sha256 = "02ec3ab3f1ef13d7320143dfeb10c653566c057dc4bc4c18bcd0dd4c89988d40";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/hu/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/hu/firefox-138.0b9.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "299d24c1b80a0ad9f78700d7b3d3f9cb76663acb065bd28565cd2f702695c2b2";
+      sha256 = "963b2a9338dd1d07d9be66ca581eed34448ef67769ea01db327ca38d05ecade6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/hy-AM/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/hy-AM/firefox-138.0b9.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "85a5fe260697ce9d43757942a0066f9dba374b8728761fd5ad1137e0c01b6425";
+      sha256 = "1795ba98bb256743d6cfef5129f702b50408ea9364046e01bd51c906b0bbfad9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ia/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ia/firefox-138.0b9.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "83d85c15764744e8b077c6a06b01b79f5145cdc8425a2325b5270d3ee750b812";
+      sha256 = "46048dcc9202695c89c791690e591f9b5035487b9281dcec47e2985639d4d8de";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/id/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/id/firefox-138.0b9.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "4d86d01fcea88982521d63852799b2a2de37e86acfe1340d49bd7dc53ca08dfc";
+      sha256 = "9f7120fd470a5b94fe141f570ff4f330260bc3ab48065ff3537a6d5b9fc63d67";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/is/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/is/firefox-138.0b9.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "2efc236a034389823e36c7b17232949cb0d02aa85d666e54ab1eac17094d5635";
+      sha256 = "bae7747d465a9cab6feeeb686fad9df3ae02ca3aa295959e510e6b0a8b59f97d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/it/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/it/firefox-138.0b9.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "a6b71e4fb874c35e00ee58e11dc797612248e2f90fbc3ca93ac92a972d03e668";
+      sha256 = "f9119db9309e404a3bc0754529eef7622805a44b45d1bad2f6650e66cdc2dce9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ja/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ja/firefox-138.0b9.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "05e4cd8d61f3db19c2fdc565291de72cfd562a8b681f5eaa26a9cc800ff09660";
+      sha256 = "678d1a867e95585bb80f880f8dfdc7e77559e38fa5df7a19bcc8eb06931948d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ka/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ka/firefox-138.0b9.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "162e1069bfc3f67a77117bdd24068f013a661c03c1358740f9cace954b4de6a8";
+      sha256 = "045f9c26d36ed832caab5453324d7383dab8b4bf02d8d37e00aace412abbcbbd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/kab/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/kab/firefox-138.0b9.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "532502d6b0ad9b1bd07cae59bf180f6f048591cee3ebc933b28b890d7fc3bdd3";
+      sha256 = "be2fa3225ce3d124f92dd54d01e4e0a278eabd38d9204b650cc80393cc8ddf79";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/kk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/kk/firefox-138.0b9.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "cbdd8ea2f73dc6713b46b2dc0c0308ecad5d0b89d5198d4de2a0431419d4fff6";
+      sha256 = "3327b59d11dada324c5a520be43b33308981c4f95dbc8cbe1b8482aa2d2327bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/km/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/km/firefox-138.0b9.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "877882f3ad72e7b84882221db20a820a50bb535fd72e670899f25de44f4ff7c8";
+      sha256 = "b924d50652b15b215776138ace620651589f83765b4968287b56400c0f11b638";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/kn/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/kn/firefox-138.0b9.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "32213f3ed05dcf7724d35d3a61deda6cff9bf73878ca489cb22b32e992916279";
+      sha256 = "679115c2a945256af04c0eb58f43613c9a3264498b8588128575684b6756dff8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ko/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ko/firefox-138.0b9.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "55e5a8581d2c33508fed7c0429c66f5ff4c9dca439a8528c08cd84c6765cec6e";
+      sha256 = "6abcb8fecaab5e40ca52f52c7cbd83c27a7dd5b7baf7bc29c8ad5337e678b024";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/lij/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/lij/firefox-138.0b9.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "bad6c22ad94060bed5dca45502b0471be6537cc39a728709eda238618ea49464";
+      sha256 = "9635e07ff9d90b64de6467171693c59e353be6ec61adf4c2f48dc2657373e285";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/lt/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/lt/firefox-138.0b9.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "093b2db2967d5c0c8e6c1b99d0ce0413bdc9cf7d6791cf3cd67a30a149db62cc";
+      sha256 = "8ceb7a07a87bae1e69ed16651d1226c530ed58339b3f5c4cc9f3930b8bb35ecb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/lv/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/lv/firefox-138.0b9.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "b27a9ac8b9742388fc532cca20cd9277a54c0648e7c2d8ceed2609ac6d984aa2";
+      sha256 = "1964406e0e6651ef2fc8bbd87fcd5981c6fab2a07cdbaec02228ae69561da551";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/mk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/mk/firefox-138.0b9.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "fc9a5de9be288315f26fec91d48be673cc8c622da85e1408e2e2a6eb382c55ca";
+      sha256 = "d2a17fda49006d15fd1e0c160b0a165e3ab0b5b0707913754a699d96ae9ac6ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/mr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/mr/firefox-138.0b9.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "577d6953dd6d6ca5515cb085d66f46f9f8360b99a52bbfed302d098745dee03d";
+      sha256 = "43db65397b767b0b51e067ae721787369c25e7669169234a76ce1e9587fb7643";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ms/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ms/firefox-138.0b9.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "e019304641d77b7ce4f13a392014575764b297eb05f17b520aa81c03f4439e5a";
+      sha256 = "d93b2cdf1e7ef6e293503ca4cca93c363e07d820827fdf4f7f9296096c2bf416";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/my/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/my/firefox-138.0b9.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "23280f7ba14f2b845646ed0baccf2fc77d03dd4822775d9f184003b7f06be094";
+      sha256 = "86a890cfc60f6688f71149136dc8e013b1aaab3aaee05ac0abcad220363a2f71";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/nb-NO/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/nb-NO/firefox-138.0b9.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "acb68b82ee7d04d9992bfb0e688d2d3245ce04ca90825fd7bf2f1e218ffda227";
+      sha256 = "f02dff85efe2df1a74b6a94f9cab6652d896c0bd8502a726d4c432f2b761b39d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ne-NP/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ne-NP/firefox-138.0b9.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "ae8d2d6d50ea13dfc5436fe32b839594f5b2e6184beccc325d452eb6152a9d15";
+      sha256 = "9a2479d11d4a920b20f232f01a1e4edcffbb92fd9750c3fd436f94530c8f4c00";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/nl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/nl/firefox-138.0b9.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "8dc3ac4511ee746803c8242085dccc64db983e84553154c50dac8a8bd79010ed";
+      sha256 = "b5faddbb954f0de75128bf1c2c291fca9e35ff27e106960ff479f320f2397283";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/nn-NO/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/nn-NO/firefox-138.0b9.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "20a4e45dd710ecf86abb69adf1833a7e99d3ff91f43170300fae0b3747df56b4";
+      sha256 = "ea432a5d3d36a5ab2fb3f873f98e72748cc1e9b67703ccb7bf4dd83b21f146eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/oc/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/oc/firefox-138.0b9.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "2775cdd62550deb832c8d5f4c0bfa2fdd26da6fe64d5602ec1b22709c4d3abc9";
+      sha256 = "4722cd4ea6298d9eddfe51c7d4e86c5532f12926707b7437f262547becac514f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/pa-IN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/pa-IN/firefox-138.0b9.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "ad81fb9bdc397a9b43f8024092117cd57c70f5e83c9d658b6cbb4b61e34efe0b";
+      sha256 = "f3d596b36c35fb0bead0ab8706086543115b0b982e1fe34e41f3da02d3cb8c65";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/pl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/pl/firefox-138.0b9.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "02d9cbbaed272187a403adf80670e59bc752b090235d752e49202fd2ca80be67";
+      sha256 = "0e2f4a3da5549c45169c1bfa59c3de69ccb50b4c2423c5888596e67f2f880f95";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/pt-BR/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/pt-BR/firefox-138.0b9.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "8b02a569ead2a0ebe711e43504c328a2389016a81bb407b3e19d5da8cbfe1d6d";
+      sha256 = "153b9ac626d7f6ea196f0fbbd7a75aea514eb43e367d345f40f6a59a5b2cdb88";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/pt-PT/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/pt-PT/firefox-138.0b9.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "9dca92b6b691f5ddcdee0980678932cf308152787f00e0080a6efd6faa7f87e6";
+      sha256 = "2a14831dfe8d975e6791d9175bf138166d830943058b9dda12148b492d53b3f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/rm/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/rm/firefox-138.0b9.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "26c27b3f6d4cc1107202802da71ffa89e597333285d236712a5e2a979d9d77d9";
+      sha256 = "2300ff2ef21cc24d54d62e73eca0e696e3cd8b638f8eed701528a332cfb1c36d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ro/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ro/firefox-138.0b9.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "cae8fb5ac0a106ae2d3d297a46006641d3e6276df80606ecde9cee48583d1df2";
+      sha256 = "ecf8c132a50f70cfa47037370e21e8d1b3ec20b26b7e83cca741acc80cde1519";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ru/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ru/firefox-138.0b9.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "980cc3556767d66b5e9d5575b0d500645868e6196ee5c666fa2486a3173f3e20";
+      sha256 = "96fd4dd88a55fad60031b76247a0bcb4a8ccd2321f2d77a90b79d65588a080a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sat/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sat/firefox-138.0b9.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "fd101a85ace561a7917c400fe9a93332416c253f5b055439ecf2ee3357214ca2";
+      sha256 = "48457e19f2d041545c6bb991a6504814f84176962ec262a85834505551438c2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sc/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sc/firefox-138.0b9.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "220984510ef0586360b034884fb1399a35da86cea1468bfa9d1133733af5380c";
+      sha256 = "59e1b805484c3db70d002b58fee09a0c5b062558c36635bc73df99c84beb3f3b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sco/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sco/firefox-138.0b9.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "5c98e111ca6cae248ab4a5cecf94e85f0be4df39dd02ad23fbe1c98015681a9e";
+      sha256 = "0e11d0746ab91b2a49398e3ef5cae1928cd119ed9bb29862025534af6e292945";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/si/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/si/firefox-138.0b9.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "75c848fe0c4373b46267ad06207f9d2605268d8f1a0f5d802ed7da3275595bfb";
+      sha256 = "7f9005fb73d6bc79a459b9296447cf51e5d7f32919377613642f0439f4469a84";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sk/firefox-138.0b9.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "ce4a35a22c3f99fd4baa4e2c3109211f8e0543b8a39b136ae5ed2b6e21f7ac91";
+      sha256 = "7f907c90e416f4538067853e3ba6877aa9e8ac6720fc4b1fc708980d8fadee1a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/skr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/skr/firefox-138.0b9.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "568945d795198946504ea118d85f195b802e7fd08a9ba9fcecc57cb401f35517";
+      sha256 = "a72da3fd15ed45d33a697e41a8e2469bac5cdc097b1b6003ab7b9297302c2b75";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sl/firefox-138.0b9.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "7ebfbbeecdf1bc04fbf5b31ce0f91109e3412378ead61414a6306697bdd03110";
+      sha256 = "46173b2890ad67d51d159206b99af9df09508303b10e0e89510cc50f319d5f9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/son/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/son/firefox-138.0b9.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "a094289528d2f1b31e174cbe3551c5744747a955d3341c1b0fac38672fd21e2f";
+      sha256 = "8062d7eb1d41995eabb13df2166b91a1fb6490b1d69b349c47e5d0eeafcac3c4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sq/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sq/firefox-138.0b9.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "88a50d4a29fc8ce3b30e60c0ff3bfd3e504e611056833bf84a4aea8048157220";
+      sha256 = "635a912bb9eb191570b4fd72236555bf8e4756c4d51fc957b42746f07c418b07";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sr/firefox-138.0b9.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "4b1407e1fd2bf6d91e239ffb4fe1dd809148f1332dc9bda76e1d379020d53320";
+      sha256 = "6bcddcd3690c970fd1d2a1681384eb6a5ccfe91db46ef14ba404ea44ecd069f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/sv-SE/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/sv-SE/firefox-138.0b9.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "23b4e53da67d41f863679210d741e7eec588a5874506b8e06193e2f46ebbafc1";
+      sha256 = "33ae8f77d6c641fff24f81c6f52e1fbb002b978e9efc0c4749f3970f8d893d30";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/szl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/szl/firefox-138.0b9.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "f3c1ad7a5bb6ac5b7ce711995728bb32f6c1b8226e79f9e14aa037e2709c37ac";
+      sha256 = "35de5f3c2245996b9b782092a442ac8ae9d862386b51e61df5515ff1337a0805";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ta/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ta/firefox-138.0b9.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "9de6e29250da5f1fbc982c30dedf05710e5c1f01be5e5c137c53604294e14f1a";
+      sha256 = "7b10692fb923dc7639270ce26f1821f87c068c56ae52d486ddc3620eac807a5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/te/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/te/firefox-138.0b9.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "999795333abea2bfd2d4b12b3a7a04659f9e297d9b038ec90ab056d5bea6b325";
+      sha256 = "b2c3dafa4a9b2a21c77dc97569c15b0c17159dde8d534d7a0cfd981cb748e249";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/tg/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/tg/firefox-138.0b9.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "96ddc227ecf61c666a2a46800582992cdc4dcf4730d5495cf95b6952bf2fc032";
+      sha256 = "844e601560c6d8fc2a9139bb9f3000f3685a82fa51d49e56ccd743b77a8f501a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/th/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/th/firefox-138.0b9.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "6b6dab8bd8a146cda141b544c66b5bedbcd03c00ecc0668a80a689a4a4b3a42e";
+      sha256 = "7de1e10d58696ec64446d44aa372dbc1cf685379e37258b951ece720b375c435";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/tl/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/tl/firefox-138.0b9.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "87e18e3fb92be33fa6abdcf55604b050e6e1f616499a375a11e8d26381bd3313";
+      sha256 = "1faa389eb1eec33db30a1a2faf91adf7e21a9a625231d55b7312a3d4e5d340af";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/tr/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/tr/firefox-138.0b9.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "c67fe64d226a4677b1d1850f7eac39933145874172780e48b02c37357fd3131e";
+      sha256 = "3739faaaa71f287b2b9f092dd8a0e8854a801aa457741a28c6c97cfb28f54c3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/trs/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/trs/firefox-138.0b9.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "914e05cd142834c79213901acbc88bbf04f0f7d4e3383be880e05c8e3e6cf001";
+      sha256 = "92b65b41479f11698e22a84d0a0a0baed2c165ff3ab554c1c22f861ba00f573a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/uk/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/uk/firefox-138.0b9.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "7aa6e8d978e08ffe357be73c375c187c92a3e3ea36ca6f605190fec97854f035";
+      sha256 = "a3b14065f7d2edaa7231053251c3457586e1a3950332fed04ba6b0642be5b4fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/ur/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/ur/firefox-138.0b9.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "7bb715ebd55b803b01472049f1ac3877983f834b35197e5a3e013955d5b444aa";
+      sha256 = "8abaedd96efcfa46166e4d6856213104be938d33bba80ba2a1f47fd8fb70d2a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/uz/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/uz/firefox-138.0b9.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "ccfb7abc2394b4930596c8292c4c9360cb3262e285609c68545ff49aaa1363eb";
+      sha256 = "445157c2c60542d012d33bf409ed8d498ae55f01a69d51437d44387defac62c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/vi/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/vi/firefox-138.0b9.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "cad04e1b861f11e3dba7e3ef011c202436be3d17f5721d8ca59efc9150e0e444";
+      sha256 = "08993658fa19a360374bd5fb0fd6c2d22967a7e75d5914f1668fa6277c851b6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/xh/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/xh/firefox-138.0b9.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "86e748b9f8cb09e56ceb4474efe989edd0cc798ca1244243a30b316eb67c2e96";
+      sha256 = "3b324f18ce85aeaba1fc11d92680e2a2ccbadd8b7149a50330a56092902f17fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/zh-CN/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/zh-CN/firefox-138.0b9.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "f2040156cc69a5e848a9b5e5dd6b6b13ceca9dc7add672794dfd80149d845a64";
+      sha256 = "6f4e9410c342f0fcd2dcb1823cdbda770e445e2f420ded3d4b445c6cb2f5441b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b7/linux-aarch64/zh-TW/firefox-138.0b7.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/138.0b9/linux-aarch64/zh-TW/firefox-138.0b9.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "7df10de9a1115b96040a123793f2119f63a12da18dde27acd6ffe6e2caf8aa0b";
+      sha256 = "cddd4934d1ecc6e20fa82ec79d7c9d7846956aacb51e5a8d8e3b4283558a1bb1";
     }
   ];
 }
