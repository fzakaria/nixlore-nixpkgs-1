From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-bin-unwrapped: 134.0b10 -> 136.0b9
Date: Mon, 17 Feb 2025 08:47:20 +0000
Message-ID: <382781.patch.ccc68c702b02@nixpkgs.nixlore.dev>
In-Reply-To: <382781@nixpkgs.nixlore.dev>
References: <382781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382781/commits/ccc68c702b02e304b10b923a4e3017bd1e8214e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firefox-bin/developer-edition_sources.nix | 826 +++++++++---------
 1 file changed, 413 insertions(+), 413 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
index 7f91eaf5a6fe..85578335622e 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
@@ -1,1241 +1,1241 @@
 {
-  version = "134.0b10";
+  version = "136.0b9";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ach/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ach/firefox-136.0b9.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "64295111af2d640cae75371394d73059c21ddd23cae98894943fd12d04ff24f2";
+      sha256 = "f9354016d607fa16ad384bb1988cf9693eacc52878e405bc772a6c4946c5b49f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/af/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/af/firefox-136.0b9.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "f43de388713f3f5dc6a54195a65b9acfc07c5605a9f8652ee7c7ce312eb93ae3";
+      sha256 = "c47bd845b85f27964f47d0e66b6009134a44f2a6dba964b34e04245ceaad609c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/an/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/an/firefox-136.0b9.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "36398a737fbae1821669158b37790c87bddf90531c0a7eb5d8ddc627130198b5";
+      sha256 = "a7304b8a187fad74276a193fec0285810601d44042b7fa24f3923dee5aba22fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ar/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ar/firefox-136.0b9.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "79ebbb6d69bd01ae11bac78c82599862520a1ccb05d5cd3c7dd28d75d243fd25";
+      sha256 = "70453ddcfd9a158ded07ac0375a6900213112ba61408b7103eb879983d561c41";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ast/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ast/firefox-136.0b9.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "b022da9d7084529e8008a1fafe21af231e759f3684a594621452b4044f251edb";
+      sha256 = "c47738a05e9cd8de271e56da17d39367ac1dc9c661e4aac7138899818bdab766";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/az/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/az/firefox-136.0b9.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "5236ee9ef2b776124adae8cbfb4ae67aead2edac3af00af48eaea8cc841c2860";
+      sha256 = "1368cf9d4a563052bc9209528880905bd9061c995e9569685a4ab7c44bc93cb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/be/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/be/firefox-136.0b9.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "68b269e2dc5b21f31a5d834b08df69c97774fc87e648cc00318fb37e2d1d4943";
+      sha256 = "0f47bf9a18e724dc26f5ad057ecd9ba137e5041dc209728b32ec43310a602e7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/bg/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/bg/firefox-136.0b9.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "a823288989fbe0f332a96b93da2e9acc665b85d4ecd97d3381b2be732bc2bd1b";
+      sha256 = "8030b4c14dc8bbb7848c7da5738ecdf1ccdaff5f610a44ec318f91ddc57cfc85";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/bn/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/bn/firefox-136.0b9.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "719cd8c367d235cb9ac831a80cf8dc9e5c1f8c26f45f293f9f9e7dd8a59fed1b";
+      sha256 = "42e6aacd135729e791eff26cf519f4d74d8fce6340b39cf3dc33fb8629f84437";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/br/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/br/firefox-136.0b9.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "364c799243e10091e21ecdf709550b97aabeb964b621335eb139c4f3237659d0";
+      sha256 = "049199354b33689295e8f9e59dfc23496edc6242fafaf994a3277722d56105a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/bs/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/bs/firefox-136.0b9.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "223d21b7a1358d07d8a5d44262fbef2a9d3399ff9e6461f183575db4ebbe90ba";
+      sha256 = "c4cf8eee74cfdff4667637c1bf8c3dc889a2b0ac7f3acaafb4574c3f540fd770";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ca-valencia/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ca-valencia/firefox-136.0b9.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "0c9dcfc78388e243d6bb9dcdd7f13e228f53b499c99311417be6c049aa807506";
+      sha256 = "7b7b6cc908780b19a37184c1c3a7f15da25cd54a89378926ffda0bf7ea774a51";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ca/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ca/firefox-136.0b9.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "2ccb9cb15cd8d9919fcce3b1911522339218a9427b00f398cf0356d2190a3f09";
+      sha256 = "1c999838ab85a9534440a7ddc40d02422521e5b0927b5833f6d05275e5584288";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/cak/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/cak/firefox-136.0b9.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "52fb793f52d7f6583e811c0fd6607f92143895ad2be0373370e5212cc3b8511d";
+      sha256 = "ead99df6f0ebd977a2d9f6be95f074e6e7b6376d99e2b04af3ea03b72c7cda84";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/cs/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/cs/firefox-136.0b9.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "30fece527991ef57e5feb3aa084ce097b770ee448ffc6e6b24f82dcaddd860a6";
+      sha256 = "9e54a52dc380ea285e4c885e07438a49cf5fc122b6286f563aab51ed9949b353";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/cy/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/cy/firefox-136.0b9.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "02376954692f824f58d4c24ef627df55b3493add7cacc33c1d799410294c4a59";
+      sha256 = "a402edd2749a1595c91e3d93f719ca7fa25b79028e975a0f2322fadbb44fd269";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/da/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/da/firefox-136.0b9.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "9d8d4bfa393dd5901c2404193505cd53b8f09db576f3dc8d793f208d516a4340";
+      sha256 = "4cb91ff2139fb2cd73a77c3e75c36b1dd42e61429a928fbebff4911c12100adf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/de/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/de/firefox-136.0b9.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "cea0e7b7fdabf478cb2a7a2b049da854f53b8f9c1622d8c8a8e46217848a4198";
+      sha256 = "164594085c015f36f56f6f8a496bfed2d065ed153c24b2c6b2c6852973fe7fc4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/dsb/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/dsb/firefox-136.0b9.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "0f020ccec67035d746c5a957182a22b99931a4edf29adf2731105e8d30204f31";
+      sha256 = "b7777caa9821ccc5fee33717f8f150869d95a043ec4d39edb1adeba6ac3ec3cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/el/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/el/firefox-136.0b9.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "ed892db9affa318b2d714e07a790ede97b74eb925aaa77d9cc74ebb1ede48cbe";
+      sha256 = "3637d0e7b731c1c2b4d4abfe2f6859c68ee95c0aa7339ae45b24d3691579dedb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/en-CA/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/en-CA/firefox-136.0b9.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "5ba5b07f1d1920ba834c00e04f3266f0dd893e1071e5e951f3b7759165faed80";
+      sha256 = "1bc4f28bec3f8baec5957d99fb4c593bb0102d3acb6762e65a53b13aa92fd299";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/en-GB/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/en-GB/firefox-136.0b9.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "b6f6257a8c5ebba7e3ddd98f8b21ffcace067b98e3763bcdea708834dcda8437";
+      sha256 = "6f7cd865c88672f0cb95da2d1e816c0c31687f94a0796fed47d41e31206ae91c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/en-US/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/en-US/firefox-136.0b9.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "0cf77d12b5114128dc279ef627a9877031d0ef397124828c2d3315785b6ce1e9";
+      sha256 = "f08464be1771f8febb62df74e4dacd5d49977148d336f2e218c69736a957f5b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/eo/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/eo/firefox-136.0b9.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "1dc01c655d4970cc4d2492fc73c477a602712b2017dc8c1c71e8f79c779ea90c";
+      sha256 = "af1e10174360e580177f0751160c45586d2a38a036797e323e9c8dd34d55ce9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/es-AR/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/es-AR/firefox-136.0b9.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "9435af427d4a5cc4775f35ea6b7387c2c24799b2502ee1be9cb9de53a705f417";
+      sha256 = "4bf940f76d2432af772e04ccb22455ac023e9818cbd2cd239da58ab8a3bc395b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/es-CL/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/es-CL/firefox-136.0b9.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "501ceb57e66b905e582a8a7c68a67fdd66b74e4b4d7c32a514361ef79e3b70f4";
+      sha256 = "2540793028e45d6c29eca756e62c35d369a9e79c85f71727b0989ecf69d77b93";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/es-ES/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/es-ES/firefox-136.0b9.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "5ed3fec5215e1e20ce7dc835fdc4d68318e63559e02d177c8cf6cd09be0a6bcc";
+      sha256 = "229998409b28399ea7bb0b47d51a75433d780ee9b93dc38547d97312cb33abfc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/es-MX/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/es-MX/firefox-136.0b9.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "a72d73cc7b522863be5f83860d6357a1f225513b2bc0494297c5b390625cf646";
+      sha256 = "485349dfb37ba9e73256de6d45202a998665463382ae0431826c1c037ca8cf48";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/et/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/et/firefox-136.0b9.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "56bcaeca3386caabd18e02c19cf5f1ba1d5c8e8a8540d9cce7ed4daa128a8d86";
+      sha256 = "463ef94554f002b532cada5c1fbdac8cbf20d0a2a972768ce8fa5e6b1ddabaa3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/eu/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/eu/firefox-136.0b9.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "e3169b63cb9eed85a43adb16807ab16338f9c88e1a2918b72d5c691c43dea28b";
+      sha256 = "a5470797b81ff3cb144acfb24c09a8f697ae7c09e28d2c6dcb2d19a84f3a9d76";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/fa/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/fa/firefox-136.0b9.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "3786b2f7931b889646a06d6203479d7b36df95c7795e940a6a6f18ee2cb19b27";
+      sha256 = "3a5acff8e722f5c8fd8842dbe1bc66f70c7f201d773fc0ec54a9d2e510c0f897";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ff/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ff/firefox-136.0b9.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "812890c4b1e1c0f3d6e371f94e52d1abb1a074ef2d9a6a0164cbc4b0453545c8";
+      sha256 = "30378225c96372daee727663e1ef008e4cf071b59a3b424c42db98e838f50cd9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/fi/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/fi/firefox-136.0b9.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "c2c4c5aba626249f5a00072c2cf9d3513a1726ea53c9eb73a63dacbc7cc69eee";
+      sha256 = "cd8e6d86552cbfcf579c7737a38492d75e80b35f21a1841d6cd348a2f1f9e4aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/fr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/fr/firefox-136.0b9.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "a137321c0ce17a5f0df0ca537d922bf564934effdce203a38f4e48601e09e2fc";
+      sha256 = "32309ceb33fcdb3598a84212988a6dbfe248df06474cc7b888fd72115a06da06";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/fur/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/fur/firefox-136.0b9.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "0da4a8fd10cd396a5425a7c07bf8e649cef7f9d83d6aff4cb78aad1a2cc34961";
+      sha256 = "efed6c72add3ed4ec88cb1d5098ab7885ce50b7b5346ee0665e1ab51d762276e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/fy-NL/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/fy-NL/firefox-136.0b9.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "91704f3ea89243a9e9f4f42299a108440f6f3159693ca018db6f7e0d2debca34";
+      sha256 = "f90ea39abcbd6bb5a3e32dd3dfeb1149aabf36755ac20592fbc56afd34378a0e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ga-IE/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ga-IE/firefox-136.0b9.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "7a135bce0aa5f99f16ceddf8aa5755bd909316293722677e3bdb3a42b4f86de7";
+      sha256 = "1ca0a177221b5046ae61390e244c1c63c17db889817ed135c0ee9f610fd33ddd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/gd/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/gd/firefox-136.0b9.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "5d87ad62ade52e0dcb3d33b8414363a8829db9a3718535919f1738eff118fb2e";
+      sha256 = "10a568017707db9770f9f56f1b53f989d34617b277e320af544d8f88e9c12d48";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/gl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/gl/firefox-136.0b9.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "fa0620ba1d3ec20eb0acfb4b2da319671b7e05b1e7e93c430be06fb3e42a7f8c";
+      sha256 = "edd560c9e6e21682bfb9d9dc4442b6f6e8067781803046664833c6482de1eaf9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/gn/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/gn/firefox-136.0b9.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "73fe42d2d9a21e7d085746a73f4446b5c60cef365e0197f478890e42cf355290";
+      sha256 = "2475c3cf71edfe3b32148c8d07df44e659db1970326e4543ef11b1d4e53f941c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/gu-IN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/gu-IN/firefox-136.0b9.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "6400d99b93a021b6eeb246bb3533f2044c7e5176b650ccb80927debf572bd8ff";
+      sha256 = "6513d9d8e1ee89ca33ad23b53fafd1889f80fcdfc5fa5faec875bb751dceb13d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/he/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/he/firefox-136.0b9.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "fe2a31bb4a546604078568ebae538f737d477b95332e27b4bf31d6d3a3b17bbf";
+      sha256 = "4e5505351cb7b6a85a149089a0fc3cb2c1c6b978695b0da7aa59992ef37a0844";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/hi-IN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/hi-IN/firefox-136.0b9.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "b3045f43df106c3a75748dd9dbed0f0fe850fa4afb28b28f9ee4d6152275b32e";
+      sha256 = "6d2163915226fb202f16b0dc249a87d5cdc377153f40c3816e8f4816825790eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/hr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/hr/firefox-136.0b9.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "4c79411587e2dd69930c2a2be0a187b7faa1400a1003086ef812dadbda2bdfaf";
+      sha256 = "a3b8df27319851d59e4705cdf8f76399037d2fa57ad0488e753aaac7a221a4a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/hsb/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/hsb/firefox-136.0b9.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "e8112505c2723f1da370450abcccdfadf53094a8d3d251a9bd9d8ba816152f1d";
+      sha256 = "08fb89818b42fb6eadf942744274cd36cd02ceabbf3fed3c1ce102896ed47a99";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/hu/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/hu/firefox-136.0b9.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "f43d99f8e919700f07b44b2460117765d5c3e4551d5e6ddff4ffb2f6f763298c";
+      sha256 = "8d27754cb0553b342492caa9a0254fa0918a6ac000c4df2f288d896b63a9094e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/hy-AM/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/hy-AM/firefox-136.0b9.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "5ee8bb89b6148df9372107f19260d9f425b74584ee50d22b14f271d592b2e627";
+      sha256 = "5b0b2be7468aa170a5a2bfb9312b57dc7fe3979a33bbfd27ce9379600f6a142f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ia/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ia/firefox-136.0b9.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "60b9deb96409cce100c16a03a35b70050f05d8b984931af699d46c8982655a48";
+      sha256 = "fb8f87fe73a1d93bdf7b92487d09058f97abac7f5046bbc413a2439bf86c2de2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/id/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/id/firefox-136.0b9.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "74e78f90883fcf4f93da09631fafd6153c58bfceaf57d9f805cbd7811d004311";
+      sha256 = "136749dabb32efdbc4ae04fccf0d7e7b58f9881c817b4835575040997d5141ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/is/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/is/firefox-136.0b9.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "fe3cc68f9f5043c51761de9b38b903137fd66a1ac08aa8b9a107a467e347928a";
+      sha256 = "df8f28182436e4e045eb8e6b271a9815bb0d31a7c53f3f2c747d97c772a743e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/it/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/it/firefox-136.0b9.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "56a342dee58ab92b210b7f469c5efcb3d4027e4607b506e66312ad91a81fa608";
+      sha256 = "ca33234a70063a49425ead380cb8ff3cbfa741223cbe535fba341cbeb15e7092";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ja/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ja/firefox-136.0b9.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "2e2ad43ae9d5c7e5852425cc227df60375ac743f419f1ba9b618de88115b645b";
+      sha256 = "2e1aa04049bec74ff00fa3966d2399da3530ec336411b35982463a22446f2853";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ka/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ka/firefox-136.0b9.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "a73f132577632049b990262d0427179e153b693e63d8139db0a976f18988f691";
+      sha256 = "f2965e0f470f8262a024ab8bc1ff75983f5024ec9354f9b90952896a5142c9e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/kab/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/kab/firefox-136.0b9.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "c88c099b38af1806bc7600a04d1595f82d450cb56c4e3eba0f22893746296163";
+      sha256 = "812e99c9d084f0007d416e4a151be75529a2669fc008b2f66b88e4529cb1f93d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/kk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/kk/firefox-136.0b9.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "ba9e29fb8c8e948ae5b40825818a979d00fe055f3b82c9e75f2467d1eef01eb1";
+      sha256 = "af276e115460636a0d7a8749490cfa2e38aa379046dbcd23aa1da0268694727d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/km/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/km/firefox-136.0b9.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "6ec991adefbf4ec20dfd838411e9e03f125ce4219e5f224c157d8e49b154b000";
+      sha256 = "6ee0ec7fbeb9e2730a9a28284721070b92571676589b61884ba47cba11a2d4ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/kn/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/kn/firefox-136.0b9.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "dac9166aba68ddd6a1a70c81d9d002e215e9eb7d48010cef0a3b28104b1df400";
+      sha256 = "00b6faf0bb73337374cb057453d50990c62fe019fd1650940e1d95b0cbd4ae8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ko/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ko/firefox-136.0b9.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "954f5d6c1d6be95f84b2ac70a90de1de0890321751e9e3134b898961b02ae28d";
+      sha256 = "a56915156c55c362b8445e329aff50b1399dfe16358535fa5831afbbd7fb33cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/lij/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/lij/firefox-136.0b9.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "413bd6faff0d794d2bf314283ec3cb2d84a02fc0a864cefe0634c2ed3d674123";
+      sha256 = "0a5b5a1370ea8cd14a912a6090952500b30291eb4bdb12ae5f17973f7aa5f5f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/lt/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/lt/firefox-136.0b9.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "ea95b60d29a5415601f67d654ece1f2847987dcd03795dc697bb2ea8790c444d";
+      sha256 = "e0e3ee9bf5b474657b50886a3b19aee5b3045a97a65faba5e5e4571b71184217";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/lv/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/lv/firefox-136.0b9.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "ad74ee260bd2a05973025da8b904c9f6e026ce33f5ae1796dcf8c2989d683c44";
+      sha256 = "bdf57a69134d451f3bc8aa9eb95f0b0ecbdd758626f28ff8fc12b2418c56b35a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/mk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/mk/firefox-136.0b9.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "4c302de3933ffbd50142a024e2a217918b01a08cbc813e5278842162e4deff29";
+      sha256 = "0f07a771835774c154286049a44cfeeb3a42910204f91065e4160fa166d77156";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/mr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/mr/firefox-136.0b9.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "029ad1ac48869eae3e676210e1bc5fc5c4189e248f35115ca5f44a7290c510e7";
+      sha256 = "531a65a1b3200a81b713af8b69269193e711934b97aeabc1dd484d73290376ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ms/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ms/firefox-136.0b9.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "46391a9b747e37de057c887b65bd9a2f45ee39c8f58680473c2b5e427cab44d3";
+      sha256 = "4d85deafd239a38c95e401347d641ca0dcb6e18019c9e50e3764767ba84f6e92";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/my/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/my/firefox-136.0b9.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "05fcd3eff351f510bf6184c6a858c8e3c0fdbd391fbe7a535864ad2132b123f2";
+      sha256 = "694d880cdb26317fc398230fa22bfadcbf80502291f2acfb0ab6a5640db68eba";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/nb-NO/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/nb-NO/firefox-136.0b9.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "3658b77b5426365295cd6140a5cf3b70503bfd228de1f9ffcc8520ebec61300f";
+      sha256 = "fa5806380183fae0b76d1ece2dfddb5b2eb5d2e49d02debd17456212eb6faf68";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ne-NP/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ne-NP/firefox-136.0b9.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "38baf35e30cf8b1dd6aa5199365f20cec75b0862952a990a2a7320144cb3c0ef";
+      sha256 = "fcbde6dfb4874526778e45e974f8e80318b0787da4175e8ca3496f188f833ced";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/nl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/nl/firefox-136.0b9.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "7c3a4c0dab440bcaa27e2e0099ac74b71f6576218fe01d90c07c8220868a1d0c";
+      sha256 = "2d521559ed9ffb2be5811adcddbb7882aed3276d1c9af30fa3d123a4ae993cae";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/nn-NO/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/nn-NO/firefox-136.0b9.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "769a042cbb0860583d3af8a0a8a68686173950ff09c4b9b6f9720cdb4f899d82";
+      sha256 = "28b0c5aa292c5293c7c094745a0d03a8b6a55c3e2c150218f7029ae1d6b75e15";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/oc/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/oc/firefox-136.0b9.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "0be49f589837b969b40f8ab92de38786fbf43f697603f281068f614e27666678";
+      sha256 = "1bdd6aa03c480dcc900e5c4ca66266e9264e674d04de5e51c1d09f3f78d97732";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/pa-IN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/pa-IN/firefox-136.0b9.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "a0392847fb3185ea406b879b890697bb8406a2de1fb11da92149c0a86e4c1bd9";
+      sha256 = "9583eb24431c58c339c0537d6db482142c03626b16dc8652fca5dc602dcb64da";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/pl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/pl/firefox-136.0b9.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "697ecf93cc535204c90c01c88307cb2ca325d0aab3976147aad4dc610de3b399";
+      sha256 = "fc33febc2549a8b351fbb8af80db4022d7bd114cb0cffc6712a6008c2468cf30";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/pt-BR/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/pt-BR/firefox-136.0b9.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "6de5352250376da1439c08aac7d794bc854c722ab7e5f7ea3a68d96d015745de";
+      sha256 = "6b645569920161015cf2281dba15b600a442bd841a2f58d0b68055acf424e949";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/pt-PT/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/pt-PT/firefox-136.0b9.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "e27cb121fa0fef8b35533b1d054583b0e2b57e26208240ab59672d770c770355";
+      sha256 = "90da52538ea08f8ed647172e341713d0a2478390d611f166cd480b204c30fa8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/rm/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/rm/firefox-136.0b9.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "57e0c086dbc777fa88c7dc7b5c13f2923815eff529634e576aaafaf1a5edce0e";
+      sha256 = "78a665c303c2a01f4b2d3d06ad1207a2d12b33ba555fadba4d00d39ef1cd5b04";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ro/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ro/firefox-136.0b9.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "770026eee94d8dd925348b0ddafcf793b5d33d3827873a765e6c192cb6b739c7";
+      sha256 = "1fafa555069b81dc4aebfb09187dd6eee5e83e03960b96a34b5fb66c2e69347c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ru/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ru/firefox-136.0b9.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "4d3080a028ea8fac77b0622ee4deb06494c58f41c2840b2e217c9c14fe6f8019";
+      sha256 = "ad038ef519b762d3fa50a6ee849cae03ee4caaf2688ac699eb60ee6225f0eb37";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sat/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sat/firefox-136.0b9.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "3da72050b2f8761f0d7b30c9cbeb58edf1dd77d1b21b9a5ba3b46c29ebf96f85";
+      sha256 = "06157f97fcf4a6fccb6624781aafb2b38fbe66066b60ab295834e3d6fdd0db39";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sc/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sc/firefox-136.0b9.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "3c9e1d2b5a6337280bf8beada92ba4815ff4b1884fd0fe0d67b4cda41c187562";
+      sha256 = "4e10ed23100001d39ac4ff90bcc32689bece6e28d9dad35b2604e9c95e8ceafd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sco/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sco/firefox-136.0b9.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "d036cb64adba44c2e40d9433aeb1bbd19f794c406ac0667ca30f0bd21f4a1152";
+      sha256 = "ec22f95cc18b31f67fcc729adfc720d22a72dea6c2f1c37cdf6644c17f5358de";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/si/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/si/firefox-136.0b9.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "6546cb1c6d414aedd458a1d95cdf8fe61566880001cdd2331fea0457e0c11b27";
+      sha256 = "2f26e9d512890297daa3e078207396a03a7afb0946e6df47c1cc6d52a621f145";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sk/firefox-136.0b9.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "65cdf39ea5928936ffcd5fca73f30c2d66843c0c705cd014fef1cf4654211405";
+      sha256 = "26ec6f4e2622b89d03262e0d1934c48814fa111038010141d16f6d7cbab75d39";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/skr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/skr/firefox-136.0b9.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "e2f5a0e9488c7f357b52e037fa288bb9014e57023affdc34d09422b327c91a3f";
+      sha256 = "d57f99de04d97810c5dbc04c37c906adcb7b3f84fed6b9594f229acd01c41cfe";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sl/firefox-136.0b9.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "97c934344bb0eefb0c0825de23cf89e22fbe297bad2ceefe1b6b102b24e67903";
+      sha256 = "32dcfdee81082f23a8ff5eecdf5c03090662a8b82f36eff90c7c79b3b9423e13";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/son/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/son/firefox-136.0b9.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "be63d91f137427441819e00317577f3c7358a8983d8feb1e0fdbbb2b6a9f30cd";
+      sha256 = "3a6621cd1216cb9f295fe8912a1567783890475584cb9751108990e7ebf46b01";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sq/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sq/firefox-136.0b9.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "cdeb6dc7bfa56fb264ade56102fab0d3312c1d3eec29677a210a91aa1caa6b50";
+      sha256 = "624c2a2ef86ed904740d6e0401dc33cbcae13e98b50acbc7b8924ea90ccb2ff9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sr/firefox-136.0b9.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "6ee8f9cb3ed092301b6452a4b6b769d356df2ae04d1497a8f7d941b08d7857ff";
+      sha256 = "50b8086e7b54f8d463037496763a4c072cd2e7f17d473dff7f096ffd722d1edf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/sv-SE/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/sv-SE/firefox-136.0b9.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "2eabe7f1e7e73b97cf94883431bdd9748e1ea3ec56a0de7a9980b24f06313bc8";
+      sha256 = "688710e5b06e4a9f0af65acd598628eee1b2dc7c8f69e785d23d996c72866985";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/szl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/szl/firefox-136.0b9.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "8b5a15f6433ece263704e5afdaff03534594854592a373ca3695b3ae59bf88a8";
+      sha256 = "406a683fcd6e4c27fb5fc79b6b967aaa848ae4a107302e464daf1a5bcf051e91";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ta/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ta/firefox-136.0b9.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "da425abb96d53053740f36350b7ae1625b72cba7ed40278c2d74d4fb74887268";
+      sha256 = "6833e13018a781556da4ed2d43164df2b8cb914a2f2e75e85abc5c0e694d73d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/te/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/te/firefox-136.0b9.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "7b0932efff9f4473f1cb1b72519ca96fd031fceb005f34cea4f0444f7d213316";
+      sha256 = "8ab5dbb49b5b9a64edbde0c5cd58c4faed17aa0ae745680a1a9f817f30ca6aaf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/tg/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/tg/firefox-136.0b9.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "eefa019916371f37a7baef90e689b485f08bf93c38ea0043b7931c4a6ad5ccbb";
+      sha256 = "c301c0b54380411f1c62a986f9cea6689cfb21a3d3e16f80cbc19d7ff26e77ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/th/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/th/firefox-136.0b9.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "61cc01239bc7ad092aaa6e9d8f1ee675f1584383cbc34c5f25e9022dbba8601f";
+      sha256 = "f894418311013f5f92cd76cda8da6085159ed74432909ceb59176a911c07b814";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/tl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/tl/firefox-136.0b9.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "b75250a2ff0972217dd8ecc5b6f14385ef458d59e8ed85c47275636c5dc1aa1c";
+      sha256 = "ada9e647e3dfe626c5c6298d18fee7649887747564a780666b98fab9e4583df3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/tr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/tr/firefox-136.0b9.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "b8d9e41095a71969731d49c8e829986606aebcd2f13ca914041cfd1b424861b0";
+      sha256 = "2b16e85c6a98ef668008c31c45c9c4afd4b5b8c270b57f6e980b9ae0e39a9554";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/trs/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/trs/firefox-136.0b9.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "4266ce59a4938d9b8bc06d4e7f8489889f1ecf621a7131797d95a3f52ce39dec";
+      sha256 = "06d092460af137f1983596419ac7e7890b902b5813bcfe8d1d058e5556a2c9da";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/uk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/uk/firefox-136.0b9.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "439961e039c2a57176612331bdac794eb7d64718c2e700d6f8923ac766fbd087";
+      sha256 = "abf8e0c110e0c0a62c6ecb5f8bd825436ab8c8201110efbcd7c13ee826fbbeec";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/ur/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/ur/firefox-136.0b9.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "288d9dd6dbaa322dcbeb0947ad39a5b97e0415adde763fc55307afce2407f26b";
+      sha256 = "c5a0dd8c58c73d6aa666c58c33eefe778ba3654c5bb1ce083016a54c6b4b208c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/uz/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/uz/firefox-136.0b9.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "fdd85e5730cb81046a0c5fd2ad893cda89dddb7cc2a2e30b3289e6efa6f4286a";
+      sha256 = "6c3128bd8b56a696b2ab1384bc0ff38075ac2ef0988f8deb06de8114f3edef84";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/vi/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/vi/firefox-136.0b9.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "8028388865ae79d59a512e6bbdb802de5564bf412bfa02a30f8d995a24e0d56b";
+      sha256 = "ebab003fb1a330f151751de924580a02ed8a9e21fa78131bf1644dfb30759b55";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/xh/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/xh/firefox-136.0b9.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "4aef70bd7fab9aa855a69ac49ae16496c160b94289e09556218a2c5b65831fd5";
+      sha256 = "01cf88ab512757d48afa03502d2b70aa7ca8e75b03ca1b745bae21636fcaf3e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/zh-CN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/zh-CN/firefox-136.0b9.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "dd8c7d6b978d3520519e1182cd81350d654f2e7a1719491fb2f95597aa0a98ab";
+      sha256 = "fdc30f2a5c59252baa6ae7fd44fdcc171fac4addbb384fd1cf65276ce32a2cc9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-x86_64/zh-TW/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-x86_64/zh-TW/firefox-136.0b9.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "14f232eee31a5bf1362158c9bcefa778b150e68372fe7fd043a6b83611d6bca2";
+      sha256 = "49fb498869081e9e3f04f79b8f7b784ff4934c2fc5d803548d6b41398c91054e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ach/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ach/firefox-136.0b9.tar.xz";
       locale = "ach";
       arch = "linux-i686";
-      sha256 = "01458d59d44281cbee503fdb467dea1e0e5f6f916d69e4fb062bc970785d7508";
+      sha256 = "a9ee97f43b0a88fceb790a20d98041cd311522cf1c9115451fb434f498e3960c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/af/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/af/firefox-136.0b9.tar.xz";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "b470de6e6a39b2a43139a2ca822e4b08c6dd767b0995f59d982c3487bb2e5394";
+      sha256 = "2350d101c60fca8cc33e3e4af656aa7b43616bf83abe7b4b3a9aaaa5a645ba95";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/an/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/an/firefox-136.0b9.tar.xz";
       locale = "an";
       arch = "linux-i686";
-      sha256 = "4abeec548c7f7b76bbb32351425534a17702fcfff64011716a53cd8c7ebd6b2f";
+      sha256 = "58e85eaa6c0c4045992c034072a5bd2c71de88407fed6c37383901a2198b6a29";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ar/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ar/firefox-136.0b9.tar.xz";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "7a18866af612b1d05c308c08f031a5097d89d922bf162e3defe720693018ccde";
+      sha256 = "d268f0f23b18d504f1b74bd163b6531ecdea623a7387c058fde6e042a269132e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ast/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ast/firefox-136.0b9.tar.xz";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "867a16a33e03fec2462ba5d2282afe557a8195d6a1229bfa90e5941e1e853189";
+      sha256 = "406ab6dd7186f3ab644af0d7285b3ffdcfe6ff0d92d42a851147a87d052336ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/az/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/az/firefox-136.0b9.tar.xz";
       locale = "az";
       arch = "linux-i686";
-      sha256 = "b1c1c986bef412f9e66f27fb62dfeb39f9eecc39994a76b97b04f45e00f1fb1f";
+      sha256 = "873b010dfc2cb14abf5113075fd3d29ecd6b9663a93ea342c5fe65ade56341a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/be/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/be/firefox-136.0b9.tar.xz";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "9946223d7f68a7662644ec0da32acc29d9a5293ea893b30b21752ff3cd8ea0a9";
+      sha256 = "590907f1306af48391afbee8eba743a6b87eb75e17206f668751d54ddf84c508";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/bg/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/bg/firefox-136.0b9.tar.xz";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "7110ed2f53af3094299b4ac0eaad70d5fd028c97e3cec7cd24973bb488ad0c91";
+      sha256 = "5a767043e1846aab30f2f16686f314314bc474b698fc26acba2dbc1792ceff96";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/bn/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/bn/firefox-136.0b9.tar.xz";
       locale = "bn";
       arch = "linux-i686";
-      sha256 = "a71a416aaee07a030f42b28ee8e4b77fcee9e92aeb7a430e81a026851aa00a5b";
+      sha256 = "9d6b4ecdfcc9f435dab1ffda92a4c42d0faf9a664095736c1a96009cf8eb5830";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/br/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/br/firefox-136.0b9.tar.xz";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "0d938c255f63c88ec62f6d8164a93458e603b6105b63d44cc710454de9fbbf24";
+      sha256 = "138ceab8fa302b9ce51d72e424cab9084f62b4cc24b7bc06a237a7d9ec3acc62";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/bs/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/bs/firefox-136.0b9.tar.xz";
       locale = "bs";
       arch = "linux-i686";
-      sha256 = "6ee6a89cf040f56343e8fd14bfcf31fe3215a47ef8da0639646957344f76b53d";
+      sha256 = "6909fc80a90d08470c39ff6b3b7cb966b33af24685e0c85e14e637270e8006a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ca-valencia/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ca-valencia/firefox-136.0b9.tar.xz";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha256 = "b838c6d9540532986060da14564076194246aa0b818661e08415e02ec996267f";
+      sha256 = "234782ddb2054e8d3d978121f490b5480e7fa45f47d8161b9565e6afebfc1bc1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ca/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ca/firefox-136.0b9.tar.xz";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "a2ef52a36f15cce3ee6bf3bb66b1d761f78ae6f42162f7626e8b7eb5a75add26";
+      sha256 = "c9b1a0dbfab58e81218d9a50c491f84b02c81e3807ab8f2794699af521581465";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/cak/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/cak/firefox-136.0b9.tar.xz";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "aa59ce6785d662626c588d33207adc30efcd26a058f2f09c765c8dbffcfa3b3f";
+      sha256 = "2cf3cc090a45b99f1c94dc85db40f5c12670020ed9c2050ca7c9c27418a4fa82";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/cs/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/cs/firefox-136.0b9.tar.xz";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "63a7d9ac793634cfa5591359f7590d3774afddc658fe1849a21497dadd163ef5";
+      sha256 = "495e448e94a1be9307577a6d6d30d53a1aa769b91a66086bb8900f6482cfde82";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/cy/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/cy/firefox-136.0b9.tar.xz";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "8da1629dd358ba5be3c8fb251665bfa844e414a230f8ec0779cda40b4ac9e57a";
+      sha256 = "eb4b3e7b820768b646fa7aebc2bd24480806926b6c4ab6359ce7189f0b36cd42";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/da/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/da/firefox-136.0b9.tar.xz";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "e9306381c864087c9e994c9fb62c4875668e032acb1b04d6239f66a88db21be0";
+      sha256 = "7fd1778dbb2473ac2a96898bf100269bcea0a92e9a03ac117dff701a7aa647ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/de/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/de/firefox-136.0b9.tar.xz";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "adfd50758f5ba1cc83b8fee21931320450d993bca05f8a2a26c6c94cd895a05b";
+      sha256 = "99f5db878a383fe5011bc259807fcb4dba7b5ef19e84d0317792868e673ee24e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/dsb/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/dsb/firefox-136.0b9.tar.xz";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "6fe33daa4c092740623496fd8b751ddc1c8965a1e0e839d9ddb7c8fc3eb1b4bd";
+      sha256 = "4914915d2dc8010f0345e3f0d8482873ade6042a245a05a53cb53a925b3aa56b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/el/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/el/firefox-136.0b9.tar.xz";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "34df668ae820f8ba0f8e01b7eaa5d0280ac500f9be2f51021691f54a2c91792c";
+      sha256 = "3cff431a060682df9a9967e8bf3793fcc26b8409952fdc46f00f2cff2509c240";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/en-CA/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/en-CA/firefox-136.0b9.tar.xz";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "94f74a9a96cfdc5435a216ffb334953402aafa54ed7560a7e94b4888c63b2c9c";
+      sha256 = "2c4f886d8b8ead472c728d9c7055f1d74cb1d531e154f0ff5d0166c6cbbdaa52";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/en-GB/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/en-GB/firefox-136.0b9.tar.xz";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "a6fc6981497c5e7b11372277bfbb4a3c8289b48094a5e4ea6e306380124d1ccf";
+      sha256 = "72fedd4eba00a94e3f31ffdea9e0671d987393ded0346f5f11d2f55bf0aa8b33";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/en-US/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/en-US/firefox-136.0b9.tar.xz";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "846d5023bddf6a93dfee63e8b9c53a9583baf800d83ef5996147f32ee4f78794";
+      sha256 = "e84b035ff6b3884db0918c7590e5f58a9ebbefaa6f40dbe4c5cb58ec8e712723";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/eo/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/eo/firefox-136.0b9.tar.xz";
       locale = "eo";
       arch = "linux-i686";
-      sha256 = "4975f9dac019e063181410fbd62de9cc79f784979ea016cb415030a8e4870757";
+      sha256 = "ce09255e9d4817b091699bdaaeda3f40ec89bcac64659b49404005c93d655d74";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/es-AR/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/es-AR/firefox-136.0b9.tar.xz";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "e5e076b953c1d07340b0511a3b0628b6a3320a00acbe8643745542365f601702";
+      sha256 = "63d2f3c599817f0a49f30195f5a17d624eb2d08e881b6ede51dac266153e1012";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/es-CL/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/es-CL/firefox-136.0b9.tar.xz";
       locale = "es-CL";
       arch = "linux-i686";
-      sha256 = "b22779a0efc9d807a6a9dc311aff26e114660b14e60b5e483481e8031749ccf6";
+      sha256 = "04c11e1383b2c61f4d220ae4941737653e623dbb06c738817480e5c240e2a12d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/es-ES/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/es-ES/firefox-136.0b9.tar.xz";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "e005f11975d0c7dc621800d7e1f6fb0e35c58bda4739de521db226f61eb48fc1";
+      sha256 = "9f82438548c4a46885b6b78947e6fefc50b17aef783258357765016a34f4b19c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/es-MX/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/es-MX/firefox-136.0b9.tar.xz";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "f020ad658e21302276feb0867c7f38c371cde705f1d0f4c0e94473dd2d96d546";
+      sha256 = "8969540a12518ecd8a6875ad378961516970af838c8cd3491b7a8650fbfa2718";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/et/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/et/firefox-136.0b9.tar.xz";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "c578748c977645efc5f7bc26c0e3a180a353ec07305be9e30ad45df8e759f119";
+      sha256 = "f7714cf337ff0e4ec4c692806b1dc6ce5feba5399115d5a32d83012c02420cab";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/eu/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/eu/firefox-136.0b9.tar.xz";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "04ea820d64c01fd19a3c83702392e67342a37db0839495e8a5e8f50f3cd0d223";
+      sha256 = "13126b6d43940d93efa273fd94f5cf0dda214269362a7d181d4dbea8655c0c94";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/fa/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/fa/firefox-136.0b9.tar.xz";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "64b0e4ca0875834bae085a1a11cff9e412579a4e17fd21a0ba996c458f216e20";
+      sha256 = "7103dcf1872d4fcd966396cecf7599c99a10dace3c98bea0be1288d39b97ea19";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ff/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ff/firefox-136.0b9.tar.xz";
       locale = "ff";
       arch = "linux-i686";
-      sha256 = "f86c390912e4cd4cfe1fdf646c24f5bf88c61dbe2791a73f1fa14978e8868c89";
+      sha256 = "431ab3606474bc214611ef410f387e3f1cd3ece1a083f74f26e776e229aefb3c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/fi/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/fi/firefox-136.0b9.tar.xz";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "2b977f1b5088a08469f46f50fd48e426e41a254c2211a34391f0c1b75e80fe1a";
+      sha256 = "8ed73063f805c5f8f5fd2d0ba14c311412f1f0975eb87b2f07f47a1fd7d7ab89";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/fr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/fr/firefox-136.0b9.tar.xz";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "9840bd871b647fdbce704d0ac7ba89d4b1a64506c88bd317e6f1e6dd4bf17a27";
+      sha256 = "f8b0c62bdaf335542659b7bbce0b91309723872ea0a89dcca893adaef65727e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/fur/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/fur/firefox-136.0b9.tar.xz";
       locale = "fur";
       arch = "linux-i686";
-      sha256 = "66bdd5f24954848862f6374c899be8ba119793afe024ec8b842aa0b047b1618a";
+      sha256 = "22773c7bc999ab80ce279a4fcded0c194bf148d1417751aa3af4dce5c8dcae26";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/fy-NL/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/fy-NL/firefox-136.0b9.tar.xz";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "cee2385b0cfeea2679a1542219bba1992b8886d04fc37b00df85d662805e9a2c";
+      sha256 = "b884923888f80779234be89d1172bd5118986f62f074cccfc90a185912aed725";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ga-IE/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ga-IE/firefox-136.0b9.tar.xz";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "1511d313e5c4e3fc4be707116d4fe0108d1e7188cfb22610de539ced5b32fe12";
+      sha256 = "8f97901605f4f9c16bd592a2af0e781db034958ccf226b085bc98410413c9b40";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/gd/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/gd/firefox-136.0b9.tar.xz";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "0761c6f643f1e5b46562e9d569269831576e52ddc7094427bb50e2854af19134";
+      sha256 = "1297cf1be92b5f3086dcd4dc8785003f6aad0ecff5b89181998b9cf9c34bd58b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/gl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/gl/firefox-136.0b9.tar.xz";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "c4ef2c16d7164a588f983d8d8cc10024efe40ec5978ce7e4efd8a8e491f974e5";
+      sha256 = "45d0a44de89b08c2198dd8f40670df7aa4a6de73ae44dbf53a2d1226b1f0c385";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/gn/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/gn/firefox-136.0b9.tar.xz";
       locale = "gn";
       arch = "linux-i686";
-      sha256 = "372bad96979b54d478b422d3b8efb509489e5ebeb424e00f00cfb04f4758dcea";
+      sha256 = "f5a67dbebd66803fc52d8a940768f5fdade8748e205aff752834fcbf1d9a2e97";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/gu-IN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/gu-IN/firefox-136.0b9.tar.xz";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha256 = "2aa5879f78f71429ef698e577be8ad25fa13c846ca05ac4c861d0c542c23163d";
+      sha256 = "2c236a6cba5be9f49796161e987b4711a90cf4c1212254c1b861649d042234f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/he/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/he/firefox-136.0b9.tar.xz";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "a730642e32adf89034c639d3b2bead629fc9135c65597db8f552b3d65b67947c";
+      sha256 = "afe8dfbc527a248ea6b77b5f2ccc1e7c44b4633c05011fba2fa6e8cd417268f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/hi-IN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/hi-IN/firefox-136.0b9.tar.xz";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha256 = "eb3215b4fbe70543ca89b2d9ae267131c5668bf8ea2fafb0daa327eb4ff55309";
+      sha256 = "a33b9ddd0f66e41d40b3d2f66ea70ab8eb8666b8909cf84050279d97a27796e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/hr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/hr/firefox-136.0b9.tar.xz";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "e8d97b6568dd68b940cf4fe806650b48fb8d37e28f86e34e38ea8436f8c2231f";
+      sha256 = "52d2741850c7e2ef75fc374cb886c0c01307729b4ee57670af5e2ee87ec7ad23";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/hsb/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/hsb/firefox-136.0b9.tar.xz";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "41f3cfba0abab6848a12552b86a63fa0ec684cb13604a3816f891b875b6bc180";
+      sha256 = "b109cff5909665c860d82898aa83b23b733bd2a25c84e16a0b2c21e8a93dc6c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/hu/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/hu/firefox-136.0b9.tar.xz";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "dac61175055e2b4e75b1e6060d863e635110a193ae028e7c1c052374a8da832f";
+      sha256 = "5c3a88cd4194e952ce34f8d1ec0ea2a131153c0d7e8eb61254999604e94c9713";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/hy-AM/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/hy-AM/firefox-136.0b9.tar.xz";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "d3b25273b10a1c0248b9e6d4f8b3177db75baeffc04c59c7a94757064f214bae";
+      sha256 = "a60d012710fa5d410bd20a989d89c77b647c6864805d158fa824ce007097ad84";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ia/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ia/firefox-136.0b9.tar.xz";
       locale = "ia";
       arch = "linux-i686";
-      sha256 = "cd32fa28ad3304dc7db01b862018ecfea7b0dbeeb3fbd3987c390df8f034f19e";
+      sha256 = "d2ba8b4752632d217c7c4159bf4f258934c61c6e81138f174fd8c55c16c7a817";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/id/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/id/firefox-136.0b9.tar.xz";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "e06a06211fe3f0acb992975b1c872d080892742220376ecae72fb0da7acb2267";
+      sha256 = "1001902617634661a6de5c909f702a99a8db9925207181144c46346b487eb5e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/is/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/is/firefox-136.0b9.tar.xz";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "208f0114f57fa21c8d073a27a93e51527d24804d5a9caae1cb2f422fc99da906";
+      sha256 = "89fdb5c468df3ba91ffdaf0a707734e35e4d1d21067c217dab0437bcd948a1c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/it/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/it/firefox-136.0b9.tar.xz";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "6f1fd665854e912d5abea1f5898d8ad596a9886931fe46c67a121752eadee62d";
+      sha256 = "d0c48fd3ac3a2c8dc41e9e6ea5090e65f365d323d9bb20cb578d69edffcb7d38";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ja/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ja/firefox-136.0b9.tar.xz";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "a27912521791d6ceec6965cb58e80a37574ddd7cddf2e5604ab28d9572ff637a";
+      sha256 = "841967dbbbba16651afd2c0d6967a99a82648d707bb43c255e14e73865817752";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ka/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ka/firefox-136.0b9.tar.xz";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "bf77d1a1c85e1f422ef497a4472f697bc286524746e2d20038e825803322905c";
+      sha256 = "ffdae5fcf86a2f57ad7668cd2a224aa6b180e520fc2c5615d8700b03e68b26ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/kab/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/kab/firefox-136.0b9.tar.xz";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "331e27f84724b5cf5f83d92c71f2af014d0cdbb2808e85d43c54e3f4fcfe117b";
+      sha256 = "c9fc339a71d6a3dfe59c0170e0e2dbf47e939ecd798aa841abc7f46f7c87e756";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/kk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/kk/firefox-136.0b9.tar.xz";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "c39e5cafe9a2e9665e8c359c4e78a38414aba39d43a4b1f99992c2efef36de86";
+      sha256 = "58714cfb29b9993d0e925d260b3490ff2d3e17c55ad3189159db97c243ae4192";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/km/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/km/firefox-136.0b9.tar.xz";
       locale = "km";
       arch = "linux-i686";
-      sha256 = "e396f67ecb89c3f385b00c39ce3fb32561b987e799c4f4f64a8a0206833ff021";
+      sha256 = "dddb09f23cca5eec066d5cf86e3e38ac3335bdd477be9d97b271294916f33248";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/kn/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/kn/firefox-136.0b9.tar.xz";
       locale = "kn";
       arch = "linux-i686";
-      sha256 = "6e2dba8f7a8b5614f6132e51cbb6c0ddd3a1d1a467dfe1bc5352bf8dd3df3fdb";
+      sha256 = "8b85555b09539ef36717d5560c40ec2eeed1f54033dd011a4caa7421f475808f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ko/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ko/firefox-136.0b9.tar.xz";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "432498e7817217b58cf74efd47874f07b89b16a07acbef81b35f889791bcebd9";
+      sha256 = "6a021bcf556b9e714176b31a39030ca171c412baf9f6f1a0faa520f7dd7ca57d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/lij/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/lij/firefox-136.0b9.tar.xz";
       locale = "lij";
       arch = "linux-i686";
-      sha256 = "d6b339d8b74753e5128b3d2f7df4661096468a6482861d7b13f84adb30e112cc";
+      sha256 = "c0017a39c769b758fe5430336c0d3499b33d5ab00f728b966700811adbd72cb3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/lt/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/lt/firefox-136.0b9.tar.xz";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "5e6d0bfa31a0f29c16a903533be6a74469a0072d5a8cbe4da10230cf5b80eeab";
+      sha256 = "d4759b47796f202263e192d7c63bb085f47a526fd22cfc693982830b8f40f5a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/lv/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/lv/firefox-136.0b9.tar.xz";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "8722919e93e8ec31fee0367040907271103fda3911837fc821884762bee0a4e0";
+      sha256 = "30c167bdcf7a12515bf1becd23aa17b9c6555ee884e7c978482fa5be9648062b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/mk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/mk/firefox-136.0b9.tar.xz";
       locale = "mk";
       arch = "linux-i686";
-      sha256 = "9d030d68ae2409c28670bfdcfdcccaacfc143f1b963fb034e272b7f092df394e";
+      sha256 = "9096d0d7a56c30655c1ed41c66236648287361f3f5176fe9d0bf6a3b84b7b460";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/mr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/mr/firefox-136.0b9.tar.xz";
       locale = "mr";
       arch = "linux-i686";
-      sha256 = "e3aefc14b6666c9375ed9ff1ebdd1edc17839cde70edf7fcb143c1d2b289e464";
+      sha256 = "0629ffd38a94ef07b0a34a4004797f5117d8a1bfc6fd65ed27369d1865222a04";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ms/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ms/firefox-136.0b9.tar.xz";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "bcabde2f504825e47c3753a7fcfba236afaa3c166bf11f8a07eb73b74434a025";
+      sha256 = "c1967550fc79ecde9e47212e5dcf36d37802ef53a6d92a386051759978bb988b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/my/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/my/firefox-136.0b9.tar.xz";
       locale = "my";
       arch = "linux-i686";
-      sha256 = "38ea139e9d5c0fd8b4bd0e89d55e02767d188884d9dd24a859ac8dc4e4803b68";
+      sha256 = "690654daf8ffcc25545d707722fc279f05690e32e6fe4d61c3520edd4a3624f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/nb-NO/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/nb-NO/firefox-136.0b9.tar.xz";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "a64588c9e38e1bea7a8dea4d07bee18172f0130acf914d06c978ff25aaa2a0b9";
+      sha256 = "1d891e5c9f6ab629ce5d5b8136c0b2ea645f2adec52f8fd9ed999bea156c6df0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ne-NP/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ne-NP/firefox-136.0b9.tar.xz";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha256 = "a8b8e3823d30928abf81e6f77f7e33eb714dd5191097722dee2e8897c5e64bf4";
+      sha256 = "c24f22cd877e507fadef9a6bb3924a80717e461e1934461821d11a2da4548ae2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/nl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/nl/firefox-136.0b9.tar.xz";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "7b7860dea0516d682f43a4d064a78b89a9505d114d4b71984c90af54269b8ee3";
+      sha256 = "76e1097e90e0095b633b014fa78582793cf8f99e3e06aee1a79af760b1afb537";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/nn-NO/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/nn-NO/firefox-136.0b9.tar.xz";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "4ed45c8fb85797f68796f855214320fae2c163f84d059b81b70f564e6b6d9445";
+      sha256 = "fe26d32ed34cc6950b503c44432d40197c54e6a9e5d31882b7d1b71214ec5455";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/oc/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/oc/firefox-136.0b9.tar.xz";
       locale = "oc";
       arch = "linux-i686";
-      sha256 = "d774071797147cf076c896835014a193ccbbc264a032779aa7e8ba5743bbd771";
+      sha256 = "6a396f452930ab38ebe102a63129b3d5009c3aa699329651774a4472e7e30f4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/pa-IN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/pa-IN/firefox-136.0b9.tar.xz";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "40be4fcb2ae7d192e2bf16165b07076a52ccc703cc628ff4748d6e9ab20b8160";
+      sha256 = "4825e06a212337865dad68aca09e411eb307f552e028563f3a3cb7d8ae917ad4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/pl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/pl/firefox-136.0b9.tar.xz";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "7c7f8fadff95d9c1b7a4e7f77bfb1c014d15776b4a5301c113b03396fdd5f568";
+      sha256 = "b92573f9a32b4e95833323928e10266865b6ad167324cd6affde7fc43e21d7ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/pt-BR/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/pt-BR/firefox-136.0b9.tar.xz";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "f746e8d6369f752a837f6240160c4c8124a7a667807730fa760223bb1ad1c88d";
+      sha256 = "a353c8ee5ab13a9f64ab64aa2539245633a770f86d1e98acf6f845fe95e0651b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/pt-PT/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/pt-PT/firefox-136.0b9.tar.xz";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "fd5176f664a4628029139bacb02bec186f1b1d92ffcab15d1add8a858d45e5fb";
+      sha256 = "79be8a12ea69f061a2db3ece68cc6d32769afda794d24956378827fc7f374f47";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/rm/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/rm/firefox-136.0b9.tar.xz";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "64e24fb0c49b06a46e0ca62f847339ee6c4850ce1186cd41789e139ec4a9c796";
+      sha256 = "b03d812295284e9496babd53791288400ec6219f43b9cf7b7f27e66e32ab746f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ro/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ro/firefox-136.0b9.tar.xz";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "4e1b973be31d32c015c7bb5b5a1044f1cd2d3b8d84aa50ac4c8444d8df391bfd";
+      sha256 = "bc7dcfc40beddc7c394376fac44970fcef63ed5865efd50a6f5888f55547ef2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ru/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ru/firefox-136.0b9.tar.xz";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "1db764af3b09b8e30dd164b77c3e3c80d5273a0e85ba550c23b23a1a6ea2e79f";
+      sha256 = "5d1a67caf2a8241aa295c6867f8393025507e4eee84ffed1e64fd9077c9c8a80";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sat/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sat/firefox-136.0b9.tar.xz";
       locale = "sat";
       arch = "linux-i686";
-      sha256 = "ff10d7bd2ef07cf747f6956764230486c3bee4f291b723133222fe4621673997";
+      sha256 = "ef0101f52e6f0b44d366f25df7bfc2e1ce25ad00a86eeeee9a42642dd46689f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sc/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sc/firefox-136.0b9.tar.xz";
       locale = "sc";
       arch = "linux-i686";
-      sha256 = "6bfc2ef465870ca73dd54d06d7cf852268ad76e7ffd465653efe71aab57756a6";
+      sha256 = "564fdc28c99df18e6b4627b818eeebfdecfc727fb80b3bed9844e8070169b50f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sco/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sco/firefox-136.0b9.tar.xz";
       locale = "sco";
       arch = "linux-i686";
-      sha256 = "cb3007578283da42d29085e1594cac9d75e8ede06ba814217741ac0b2cd9ba68";
+      sha256 = "ac39be291e24fa5fa77d48b26a6a466dcdb6681133c4b8f27572ce19d448497f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/si/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/si/firefox-136.0b9.tar.xz";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "90daf10c793e4a8da893bf4c9f815839744c4c05c2e8fde2a718ed149e6dee13";
+      sha256 = "65e3cb1ea59702071be55fb9f58766e5741bceeaf172bf2356a8afa07e0df862";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sk/firefox-136.0b9.tar.xz";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "e527fda4bbe42ff0ee2d4063ca928d64aec6a809b261dc1a30ded1f078f39fef";
+      sha256 = "c45848c2d32554ac57019358d9244c1dbaeeff70c3e8b3333677c37fa8e35e49";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/skr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/skr/firefox-136.0b9.tar.xz";
       locale = "skr";
       arch = "linux-i686";
-      sha256 = "360b72cbcf185dd1ad3643cdb54ffe32ab83601382d6088dfec3aafe6b007d29";
+      sha256 = "38cff02af652bce8777980f66701eff9932a30c1190c7961fdd51af209b78953";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sl/firefox-136.0b9.tar.xz";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "c7bcfda26a4a117aea1afc0f95bd3ca03464a6835feabb2d7eaa597683f674f6";
+      sha256 = "8ef007efe8d6db5bfa53056c4d91c21a47d10bf9a3c1853b15a0d1b315b362b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/son/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/son/firefox-136.0b9.tar.xz";
       locale = "son";
       arch = "linux-i686";
-      sha256 = "d95a835580d6ca64e361091079e150d595963f8c1b01b513711875c672e68bb2";
+      sha256 = "6c002d6ba98b4ae56b0aa66bcbc7c9b7d3a1d292a8d731fa33f4f84128658003";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sq/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sq/firefox-136.0b9.tar.xz";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "3e1b64a36bf9f1bfcc0d8a45c123baf5b3b991a261fde893249e94a913dd853c";
+      sha256 = "95d60ea27cffbf032e00821aa29acdc5b7ed199ae37f5a5e647da170f840d44a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sr/firefox-136.0b9.tar.xz";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "2f4ae5600c28f8daee99675875c0134640f93fda1b7a28f231579c1505a0035a";
+      sha256 = "efbf0abdd2b8ddaf50be5fee4114ee67d80e065e1bcc1ea787cc6830b03a2386";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/sv-SE/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/sv-SE/firefox-136.0b9.tar.xz";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "6778ffa56b47efe8a132c34e52b3c5ed7c89f1c77d8434443f9009f5368d0082";
+      sha256 = "566029a8dd0d66c4572a227825820e03cd3e4ddd79fb6ee63bc0f528669ec41a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/szl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/szl/firefox-136.0b9.tar.xz";
       locale = "szl";
       arch = "linux-i686";
-      sha256 = "8c8a8766d6645e8d5e2c74d7160e54d90c07ef6478170cfb5d9d4dd84e71a8cc";
+      sha256 = "c1c5b272bfb8805c68b76554ffda2ff4d3a854ac63de994a26859154cbd9ec95";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ta/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ta/firefox-136.0b9.tar.xz";
       locale = "ta";
       arch = "linux-i686";
-      sha256 = "9778dbd5624ca6a2928886ff113fc1888a3d7eb8092cdd680730d47a83f3a211";
+      sha256 = "68075037b844e635e25297cc3b7ea05fa8f91ec932c30bd21c0eab6382f637ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/te/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/te/firefox-136.0b9.tar.xz";
       locale = "te";
       arch = "linux-i686";
-      sha256 = "766ff228020fb1a24c871f0098a1e7b2177db160f15d2983bc243d3774f4c6f6";
+      sha256 = "bb4336daa1c268adc959e45875edbde55676c8ee67dbef51023dd9f01ba01c8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/tg/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/tg/firefox-136.0b9.tar.xz";
       locale = "tg";
       arch = "linux-i686";
-      sha256 = "975d3f27e8cd1f38be010cccabbb7b2637b7ae9ea862d52b09ede6979129af10";
+      sha256 = "7b6db13de05866002d1476e512ddf64eadf968aed811eb46ba7a8dce6501978c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/th/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/th/firefox-136.0b9.tar.xz";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "a0d23f0e0cdd8e800fceda14fad3283198d135b8d5f6a22494be238f87aa4ca1";
+      sha256 = "d28184e6dc7061b04fff5a0ee82787f9188bdf184245750f884cd23f6b91188b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/tl/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/tl/firefox-136.0b9.tar.xz";
       locale = "tl";
       arch = "linux-i686";
-      sha256 = "df11e1ae2921fafc078ff83f1c0d755f625d93dd4aacec9175e606cca307a07d";
+      sha256 = "509b24bfd62515a6de98d06842f3f102cb2a969360037389a3d7dd24a679e506";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/tr/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/tr/firefox-136.0b9.tar.xz";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "51af79046a555ebcdc6061fe420f65d3253b41e9b91f49d35db06094f410d45d";
+      sha256 = "c584a0cafd43ae2a14b562445d99cdca824fda011dbf8779d7276ade73625c69";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/trs/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/trs/firefox-136.0b9.tar.xz";
       locale = "trs";
       arch = "linux-i686";
-      sha256 = "3ac1b0a551216aaa01614e0d9520f0bd6017883fc11f8d278b338ffe016a3ac5";
+      sha256 = "d5606d1508f108a97b789ec508b5f6826cde2c2ce006e94896e2b711ca60424b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/uk/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/uk/firefox-136.0b9.tar.xz";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "95fd92fc496302ffdab6642679ea4b2e61243e2da7ee5199899aa7932df03b40";
+      sha256 = "09804976a8c37a1dfb6fbe8c22aef721b39c84b048d63818a362353260f52f98";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/ur/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/ur/firefox-136.0b9.tar.xz";
       locale = "ur";
       arch = "linux-i686";
-      sha256 = "3fcccc198c369bfc08b2c58b28671164ece9d17894766aa5c9a6d9a878c90e5d";
+      sha256 = "97e64453940143df9c12e2c42d766672b66033d8cb205be09c61760b1ef14457";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/uz/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/uz/firefox-136.0b9.tar.xz";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "74eda06a75ea0a4f0ad804295324a1ab937d74f4916cba9621032c7c8568b50c";
+      sha256 = "35d1fca8233562a378880dd4c5c7c1739f226287c3ba22ef5df54da1628b13c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/vi/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/vi/firefox-136.0b9.tar.xz";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "281fa436310e3a1c055c69ee51f535c106477c33144857b0fa390d0e16b31c2b";
+      sha256 = "50d4e6ceb3a056f0835fa941e5ae3af6802367d1a02d11137d2ca562ed7d7f1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/xh/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/xh/firefox-136.0b9.tar.xz";
       locale = "xh";
       arch = "linux-i686";
-      sha256 = "552360a3c0bb7511645a9ae08003c4ea7f5b0308e327418a28b88dbe690103cf";
+      sha256 = "0a58e98cef4b777a9e2d8ba864d44b4ece37297a7bee628a9782a58e2bca0167";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/zh-CN/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/zh-CN/firefox-136.0b9.tar.xz";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "5dd4c80ccc3ef2aebd5eb4ed07a7e4f042b5fb530c318a2e7a25e8e33cd7dabe";
+      sha256 = "6f6f5ba68bc084b18814f2985e1bff5dcc6b08700ab2f1ff08d73862bc0061c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/134.0b10/linux-i686/zh-TW/firefox-134.0b10.tar.bz2";
+      url = "https://archive.mozilla.org/pub/devedition/releases/136.0b9/linux-i686/zh-TW/firefox-136.0b9.tar.xz";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "ab9790f609f88546a56c4705ce6177583d3255b71c82d22f1ca2b5d4e6ab0d71";
+      sha256 = "2a46d2740dcbf7becb6cf82e4601996454a053082dd667c31bf8c612857b734f";
     }
   ];
 }
