From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] firefox-devedition-bin-unwrapped: 118.0b9 -> 122.0b6
Date: Sat, 06 Jan 2024 12:34:12 +0000
Message-ID: <279153.patch.b58de221cad3@nixpkgs.nixlore.dev>
In-Reply-To: <279153@nixpkgs.nixlore.dev>
References: <279153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279153/commits/b58de221cad38548bcd95908ea51c38391798e95
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firefox-bin/developer-edition_sources.nix | 820 +++++++++---------
 1 file changed, 415 insertions(+), 405 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
index bc59c44618ac..4c6a15b90fe3 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
@@ -1,1015 +1,1025 @@
 {
-  version = "118.0b9";
+  version = "122.0b6";
   sources = [
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ach/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ach/firefox-122.0b6.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "5acd7d6ddf79c3d6399c9e59a9dbe47e9aa23d6071528ea2ca9bfa3b836518a0";
+      sha256 = "11028eb18921f390009f843a809955d597ae4f4224ce6f9d9861e3cc34c0e438";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/af/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/af/firefox-122.0b6.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "dfb8567a0b2376d25c84f640fe2d54afccb35c681f4b03b9b2c265a1b3726247";
+      sha256 = "93848d5943c904ebdf94b5f0d2862b7cdfa72151c5b8a8c7a35c52c9886863b9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/an/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/an/firefox-122.0b6.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "ca3a0f0ef0920f911d71a8c91897b59d6056ad3979d1674e01f8d7efe078a54d";
+      sha256 = "0db3e5cfe0bfd848d1f7fdd6518a20459e28bf511cbad3c41814625e832dd8ee";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ar/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ar/firefox-122.0b6.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "d42b9d642e9f62fac2c5c608851ee012260770d3a120b73501c76f5a8ae8e879";
+      sha256 = "9d4c767f61f4313e196ca61f1930e2538d61cc6defdd362119dde6ae5639cd97";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ast/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ast/firefox-122.0b6.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "cbde843e9fa68df97d67d8f2fa30a32b1acfd1cf2d721ef9279a094aa4d67fb2";
+      sha256 = "4b0ec19d7307094fe5d1bc0859fb7e8374adee6b89c0c4f99c52be31a96e4dcb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/az/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/az/firefox-122.0b6.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "0f4a8343202eaf372d053453654afd399b85fe670935bc700fa344ccfebeaee4";
+      sha256 = "4c0175d0f41704021a2a53c5c4be33e53aac60d8a9c394a4b4c2a1e4ff152711";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/be/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/be/firefox-122.0b6.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "ae6a0e66076aebdfddcfc3d2c4defcc2d681fbd69b54c024d5677ecf5e24b6a0";
+      sha256 = "b82ca13e59b3603dd5ad918e590f43b06a196c02b51d838d86d7d8903d749632";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/bg/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/bg/firefox-122.0b6.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "10fad3cb1a614deaf6169d6ea1574010172e73037c36e5caa19ccad41d347164";
+      sha256 = "070366891426475cbe9f889b7a42ba50a2be61c50dd6c5d4789b925f70c3f58e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/bn/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/bn/firefox-122.0b6.tar.bz2";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "313ca09b833065db9bcfa270fae044af1961fb8c777d54a0f6fc0d5908c4703a";
+      sha256 = "410b15bfe930265f9fde89e88c599a5a0948b0717e578baf3272a4668baedce6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/br/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/br/firefox-122.0b6.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "98be142d1b61a37cfc6d2d47fc8ecadb128b7b464c3c62a4a76b372260c7aec6";
+      sha256 = "b5457264b86e71a1406de62a7bcdcb9d0d7d3e040fbd4ad16396fd2ca59913ca";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/bs/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/bs/firefox-122.0b6.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "622ed1af0985ef2ebc4c9cf897a0157b9c933e55f46313b44ca976b156479a6f";
+      sha256 = "88599a65096baed019347fde959f1000594c62432407170ec3c8a0f63f3f8ff8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ca-valencia/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ca-valencia/firefox-122.0b6.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "f07b40f3ed624eecdeb45b79e9a52dc4204d5fec713001a4b33259ba77b61908";
+      sha256 = "07b529d2792a5f70181134e6d9af06f46f2bc18224e692e4f6608702ecc5325d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ca/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ca/firefox-122.0b6.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "90d11280471491175188b4244634d3a604057c6bddbf047917b3a374c97c4053";
+      sha256 = "7081147243e3234bb12c0698da4ff8b541a1ed21785c942c0b7c54fbe83e8ed7";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/cak/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/cak/firefox-122.0b6.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "94e9141892331ac3f9fcec1264be65661ceae6234635aa9bb44b4b97be8efb3e";
+      sha256 = "c930b74c237724304223643ba2459c27808b5004d8ca627dd80e3a6a3b519ee4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/cs/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/cs/firefox-122.0b6.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "b1a976da8655601bc98f1bf33fb8731cf7ae1db6ab068beadaa741e896b3e0b3";
+      sha256 = "af122c069b747bbbef865480ed437d9c5fce8421cea172ec439d41149fe8adad";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/cy/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/cy/firefox-122.0b6.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "3dec7296441f4154db622bf3cf3c3af45b6cef1aa4db454c18b76474d4c46475";
+      sha256 = "5cc055a4d1f95682075b5ff8f937594064d3a4a932c8875ea358093c8fc273dc";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/da/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/da/firefox-122.0b6.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "1b9d4d7f38e7edbbbf165d5f07c826793834c57b098980bae018614503a4d10f";
+      sha256 = "8e2fcdaa21873ec6ec830189d394bfc54933b821cac0a21bcc4ff9f2b34b8896";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/de/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/de/firefox-122.0b6.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "23790fde6591ed8da815d343cdaa2d220d7b764d53de29cf64ca379d3569668a";
+      sha256 = "29856f0e740ab46c144592a67583efe123996481f7d171368075733305e5a3aa";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/dsb/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/dsb/firefox-122.0b6.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "7d2b8f361397d64d6daf41e8e62d9527fa8fcfe089a3d67d0c2cb8f20aab2d0b";
+      sha256 = "a8b28459eb9afa0f59d90d2c98012127b20bcdfc80ede253a12a7b1f843cf3a2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/el/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/el/firefox-122.0b6.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "7abb4568eb97c2a18e1dbee9854494bf77d2ca8c3d657803304a36da50b1b533";
+      sha256 = "ee223d9511351bc0b012cbed6c4529cae877d6ee447b9cab4c7cc7b8de0cddcc";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/en-CA/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/en-CA/firefox-122.0b6.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "3fdee20918067d944825c465744fdf2138770a2fb8943c13c3ced16b1f682adc";
+      sha256 = "a56394cffa11a0797b90f35a92439410fa6d82d5bb2028d17a3ef0100f65ebf3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/en-GB/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/en-GB/firefox-122.0b6.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "12001f0d7bb53972b731bf1915bb5c0adcfd173fdddfb3d1a95024bc083f8f25";
+      sha256 = "b2ddf8ea88b27176e0762932933949603ec55b36b87969c0f802c753796d668b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/en-US/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/en-US/firefox-122.0b6.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "efab41ad6173533258aebc346f8c08e380603c2e9be139ccf3ac0c9e36c64f18";
+      sha256 = "3f03c4991bc35d6c465cfb54b9b45ad5dfe7f6482940e6fb6e9755cffc2d2207";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/eo/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/eo/firefox-122.0b6.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "9440354ab7ff9c8f6d597667f9826a6ebf14e2ee05fc442844692727e343d6c3";
+      sha256 = "025f2498b742724f38418b4bbb9e510c1388e33448c3d877128fc32b48054487";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/es-AR/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/es-AR/firefox-122.0b6.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "2e879fe58cf49cb2705f7fe422fb1d220afd485dd2a71a4ea5a142f0190abeec";
+      sha256 = "68133d6520cf04ac2f9b3c684950d53961d8d485acfef66f7fe9703d2ff302de";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/es-CL/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/es-CL/firefox-122.0b6.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "6b6d5f82c141828eddf1cef087efd08945adbcf43be9ce5bfff6fc9c309b4b7f";
+      sha256 = "a18c2455114b7e38a11c271977861ea78190fce7ce9a61f895939a194b17f620";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/es-ES/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/es-ES/firefox-122.0b6.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "a7105ef1a00786ba489707481c59dea1e7f6f4b9692de03e9d04298e5d189a0e";
+      sha256 = "be951dc431eb6315a4eda41eadd9dfa6c0e15b3b772332f3d87a8a793b92a167";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/es-MX/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/es-MX/firefox-122.0b6.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "d5087e0339ef052e81b13835c4fd2a151f9ff45ba917083f137b5ca62c356a3c";
+      sha256 = "4e7b7f9390d7273508908128b330fc6513c7b64910a207789914b917ada974d9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/et/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/et/firefox-122.0b6.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "3b364c886030729b2c52befc0377abcdd0069825d3c26a73d16ac0672ca5e0cf";
+      sha256 = "da686039bf6734611298f8e7f4024cf9af724bbb735078c4b8fd8209b5143847";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/eu/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/eu/firefox-122.0b6.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "28a7c3f7211c260c76e8b4c473c9a9eaafa2beaa480d26cb1e31e6a888a3d092";
+      sha256 = "04b81da432e87b1ef2d873c44f2b12a7bb4ea1924dae9b9cce16cc2d1cea8fcb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/fa/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/fa/firefox-122.0b6.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "0b2fdea90167e8a44659a6f9a69ab467e4256c203b2ddb7fc736c3d62ccb544a";
+      sha256 = "4779e51d4d7610fd8a3c203518b16a53973169e17b7c973050664d56112be0b9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ff/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ff/firefox-122.0b6.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "0e9b071e8d0ba7a741f9d7b2b3e1bb9c805f305eb29524a67f840c12835baacb";
+      sha256 = "76f36bf6a8faee2d7025b0f80d6b36687c7e0d8e9a98a72e92bb72d5a88038a3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/fi/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/fi/firefox-122.0b6.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "e5fe1ef5c106d12624b2998c64144449cd49cd81c32b6a63d8941723f9245f97";
+      sha256 = "8a331eea7abb0013122e61f4f64885e36cb8c0dc9f3f480d2da92afec0e95ed1";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/fr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/fr/firefox-122.0b6.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "ea89e51f4fe8feb7cc8a3ad64a8690af93621798463c4c019c689daf45d36789";
+      sha256 = "3212e16b66da2d5939736295d47e43ea465aa50e3de3da766770b5d924f34035";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/fur/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/fur/firefox-122.0b6.tar.bz2";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "e5f3f105bafd410c2d2153012c593f6150518927e960e680b6991af92bfb548c";
+      sha256 = "16abb20114588bd478ea8374875ca87c55eea0e4a2793fd6005200b6f6bd2ba4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/fy-NL/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/fy-NL/firefox-122.0b6.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "38e335c7fdfa89768ba321edda2bd154811f292e8e95d9138618de6f166e751a";
+      sha256 = "16432ebbfffbfcaccb4b7f50d43f0444e31631592f0f822c755dec8394af669e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ga-IE/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ga-IE/firefox-122.0b6.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "0d3c32a94982bdb7989005a3245ca7afa7a5f96336474b5dd4af707ca11382f9";
+      sha256 = "df8436152018bdc9aa794177fa3a24b23327ae59cf338214453e791044a44a23";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/gd/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/gd/firefox-122.0b6.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "1e702f7f0feb04443ed2ee5b4b17c406546e1592ba51fa632a2ddc7171cb8306";
+      sha256 = "a205e9ff302a92fa55db0a924353ab40ea4bc051c251899f430b21ca8f1dd110";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/gl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/gl/firefox-122.0b6.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "2b37d2e8106072c709030c12652a0293dc26d058e4c761644dceeab9100ab37a";
+      sha256 = "b57c477323fa7294d37ccd486fb962c165ec17b6cb3a8c2cf9f7d85ae441e3eb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/gn/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/gn/firefox-122.0b6.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "e8d83f36e7a5ad7aa452078bb8b289ece91057567ed90ae70de27f0cd8bebc68";
+      sha256 = "3f6f73841ec90a15a62d6f8c7154a6cc9c413731e1be0178ab051c31568a7ced";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/gu-IN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/gu-IN/firefox-122.0b6.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "c515ab07a28ea34ba177b2c71f1890db8116c6ffbda2a08a9ddcd7b3c6a93871";
+      sha256 = "809975ba4710985ca6748d199dcbb640514a01a54ac32b788e4fc6dca6531b40";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/he/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/he/firefox-122.0b6.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "ed38173b1d7493de3810972349f1e576f80495d91a552d94febe6febdbb6945c";
+      sha256 = "a4c018a8cd55896c8db3a906f26bd3f220db1980bda7cc34705531a0fa0a323c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/hi-IN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/hi-IN/firefox-122.0b6.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "f7f3c1fc855276817673771c30df8f1f175be7f18c1de0c51158b87dd9620734";
+      sha256 = "5b765e4e61ee2635951d783a4e289d8e1806a4019eb4e9a66f2812fa8a361cfb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/hr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/hr/firefox-122.0b6.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "3aeb4da195c933afd2f0ea0f60050d8f4f84f4f50261ac894e4e8eb7eaae93d8";
+      sha256 = "d5a8e7009d8d4945240e271f138526263a7bbaac5cc6fa1451eb49c8b9c715d3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/hsb/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/hsb/firefox-122.0b6.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "ae0be38cf74813b6d1d5339712e05582441956934fafcca452a0016920f43a38";
+      sha256 = "eb9d39018a4d3ae5cf4a02d9e36ec04f33c649d26589ad1c6bebf3b8999e58ff";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/hu/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/hu/firefox-122.0b6.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "5b9223dbc3490ac458898d3305a0064ff5aa9015c7fa828596a4a81b7ca67fe3";
+      sha256 = "8ca8b5179e884e16deec384e826a04a5083c94444dfcd3976b1212582d19ef0f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/hy-AM/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/hy-AM/firefox-122.0b6.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "a20abd777fee3aa4b5866d9246dea27015dca40f56e7722c833275eab61971d1";
+      sha256 = "22cabe806d07480dea3f08e1c5acae00b6d5e1930ac1b085b31a02c427500633";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ia/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ia/firefox-122.0b6.tar.bz2";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "8f001a2f83b93850af4f05ce5b5aef4561ab0e9c64a2e1b4f767a898ad514279";
+      sha256 = "edf23c4dfab79ad1475f8da9791001ce4e8517fb6c94d11ea368e815398a35a4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/id/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/id/firefox-122.0b6.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "5373f02b1bdb82d2adb70bf8ae83dbd847446b381d79f2398d4997b2871cf2bf";
+      sha256 = "7834e415219493d54bffb38f1baa5c5af61c4789d920657898e4e33a9b8d16b5";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/is/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/is/firefox-122.0b6.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "abf81429df6142b154d43ec5738cce2e37e6d2d7c5400abd608035ca79730220";
+      sha256 = "0d9a065802c6ff452bdb596574b01e72859ca58ba1b45df00ba5e52c394352ad";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/it/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/it/firefox-122.0b6.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "15073bf85562036f526ad6c1aa63ce113b9f2de27745020f255fb825706aeb0b";
+      sha256 = "5f572b70586caef210ceef0b1fcf095409b21c5c3674f113d8bb1134232036d0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ja/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ja/firefox-122.0b6.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "7a556d1d55c06a91fdaeee5af51e8907edf891020c66c5d31484a8e450cbed5c";
+      sha256 = "f94b0f4f95e56d0fdb82f6645b05e30fc37ef88006a6b5c4ede13742159db5e8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ka/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ka/firefox-122.0b6.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "0f5528182492b1f256a39bb2aea38502e37c61c25719534499d8b81143287356";
+      sha256 = "c82c3331de7854200a02da8d2bd4e7490d25231d4219e1e7f07e7fa82df23f37";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/kab/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/kab/firefox-122.0b6.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "6b51e8cf3a5781802bac7c66d9091b84c538de040e5a658ffe0f2b8bb1e9659a";
+      sha256 = "924eed9f2c24d36c5bb0e113d545f2830bf8a83e507419c01c4c088c70618da4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/kk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/kk/firefox-122.0b6.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "f9d8d2906874947df31a9b568babc0f0f4470d442f3296ca744c45c0d7c214e5";
+      sha256 = "210fe43e2422d2908a21bb53d3eba4056a5c5d27f0cb9a26472092e7b8bd5ae4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/km/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/km/firefox-122.0b6.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "afd9c675a86d6d043534c070344d6614831e4abcafd24a98e8d6664da3b853d0";
+      sha256 = "bdc1902b938a56bb782fa7ac12481db696f9caa56468ae1d221dff346d21c622";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/kn/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/kn/firefox-122.0b6.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "fe93e6dcca7fcb014c53ebc94a9e3d81f5104cf3af22aad1e59c90b75fc3b838";
+      sha256 = "25c27734dc5daaab1774ea215482ad4a5a1c6ed687b98a6b71e41263408e76de";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ko/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ko/firefox-122.0b6.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "0ad8b6273fc217d1e1d9975c1b496f9f1416346417bfe5ea2d2a98f60f8f1186";
+      sha256 = "6f5f896d07d97043058795f7e5a1a715a5d17d23db433e05dda2ea3f2905afd0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/lij/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/lij/firefox-122.0b6.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "cb7981d47db571e7490dcfbffa337987dfe51ed243744d95c957be665c505804";
+      sha256 = "9baeb58d603980dc5deb5c0c70285bcdba3856129264d7f77c20689e0dd095f9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/lt/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/lt/firefox-122.0b6.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "a5249de84d87e71c729cbf986bb064f61a88839021740bd799e159bb550b1175";
+      sha256 = "42c171e81d6638c3470fa40716eef245cfd258865c97bb300be91b64728cc24e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/lv/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/lv/firefox-122.0b6.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "c835237ad71ed561ff882afcc7f4350bc942a44ec65c3eaadc5716a0664a6b93";
+      sha256 = "52fc38df72ce2bd19af7aaf44817483bf778e108885318ea7602db2808c11f30";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/mk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/mk/firefox-122.0b6.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "178dd017f2770e7770639a2a128411d5ac8dd7d1a46172453598285f714a8132";
+      sha256 = "e708e86352521be910f7ef11689deca8e9d08c22e834cedf49f5d7e1fd82f297";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/mr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/mr/firefox-122.0b6.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "876fb7dfbbfbdd991b42059b95a562f2b3d2e713cdfd30a195bd3606ad79c4e5";
+      sha256 = "d77738aa350a435290ad705aeae31ddfc8715f5de8aaa0d692b9c10d652e48d7";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ms/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ms/firefox-122.0b6.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "2bdeb6b26779eee615ef2ee3fcdf79c50d3098dfb5a0a6e71721c21964b18ec0";
+      sha256 = "53016dd4bce64bf8ae14d4d3b5def20daac9bbdde0862e2ba83be8b542a6bcee";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/my/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/my/firefox-122.0b6.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "50dfce52b2ed41dd399369efb944c2890f1987ddf07e7c7136ee745b9a6cd7cc";
+      sha256 = "673fc48b250d8754b4b722204e0224f2ea06000dec04cc9a19704539013b8723";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/nb-NO/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/nb-NO/firefox-122.0b6.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "6f69c9df74f3e13009469ebeb6d9b4e9a26065cb9cf92b9d9ce71c8243de864c";
+      sha256 = "cf8d53594e7fbde1b8623809792eefab2a2035dadba015bf8edef024c83e4d33";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ne-NP/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ne-NP/firefox-122.0b6.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "6170a932880dc5cc86a5e7f78048e7e3248ff3bd11368c0e6d1c49fcdd7deb6e";
+      sha256 = "ca68b1dca7936ca7f2d95abe3ec76943723084203bd1369eeb27ed96be862251";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/nl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/nl/firefox-122.0b6.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "c47de0754f87bf698c0848f7f9207795cfdfc74a0187dcdcc829a38013bf3fcc";
+      sha256 = "f36eb4062132d20cd332f44f49a30f2947672ba0e8f531c65daf8cc317707f9c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/nn-NO/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/nn-NO/firefox-122.0b6.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "953ffba4bdf5148162ffb1e3cf3766168c82d73948bd528c88f045b315f051c2";
+      sha256 = "4f31aea5d2ceb4ce1600a58f82cb6baf514ed86c6717dd8e077b082d5fe54295";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/oc/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/oc/firefox-122.0b6.tar.bz2";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "a094a3823ae328761228e1e91b9da5fad4cec83b7e50c2b9cf5c9418fda73c12";
+      sha256 = "8d6151d4d570ccf8c32e6669e70ef4646db626e2c1bdc009328354557225695a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/pa-IN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/pa-IN/firefox-122.0b6.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "03185fbdd8df2d3d931801be0fc45b151684cb6816866a7551b22af1a646f722";
+      sha256 = "5488543d2047f9118b9704ff65d34c274d5692c9f24ccd6f7c787f9687c0f686";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/pl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/pl/firefox-122.0b6.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "ee4f3e2d56e84bd30e6bf1f28fa98a8a70ac9b2ced98a76e0bddcc151b2683c2";
+      sha256 = "048f5a153bb2c94364e0a77363e0f49b19ad723848cda48bda7bcb2be16c5b55";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/pt-BR/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/pt-BR/firefox-122.0b6.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "8df58218e900df226188582aef2c278dcfd30c3f36552bb041fff712681b8df1";
+      sha256 = "500e8f80122ce773f99ab518b7f65911ba93da987d091a90a31ca247d9375b05";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/pt-PT/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/pt-PT/firefox-122.0b6.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "6bcebcfda5ac9f1bbed03566caf548218dca309829481e4ee37075ec1a617de0";
+      sha256 = "f6547641a38fc0a371677321d02a7733b9efcadcbd0d1d261d66693bd4ad9dde";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/rm/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/rm/firefox-122.0b6.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "506ff87af0f0c8c933182b03a29560dc68e623cfd136b683b8469e6d11e34275";
+      sha256 = "189e6898b65240d33c08c729c1e901f0bcd4636fd9322c66f872be10442af7d6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ro/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ro/firefox-122.0b6.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "11e0d4010e80366863f3897476c26511bac41e4c68e85bcc20044d6a958414ff";
+      sha256 = "bd92d045f50e9c1cec75eab37ad9a678de439ce9f35dac34156ccd6581e85607";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ru/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ru/firefox-122.0b6.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "e9f56d75d908f26fed24edf78000912dc897960e2d25aab9df1d7547ce4c8d8c";
+      sha256 = "6da4f7ade968277aa24c47f9d8b3070a7f19122cea932fb807e7f39ae991cf67";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/sc/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sat/firefox-122.0b6.tar.bz2";
+      locale = "sat";
+      arch = "linux-x86_64";
+      sha256 = "bd387c4e385d340e40c2b113e3ddd27c3f5f0738c05aaf98e43b845f32fb33a6";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sc/firefox-122.0b6.tar.bz2";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "48adfd528e80ebcc01632c3d3313e5418510d3d72d99a945844e00d247cb60fc";
+      sha256 = "e81702cc416ca4d5485f1599c0ee4ba1dfb21b72ada29dc684dedeef6065557a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/sco/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sco/firefox-122.0b6.tar.bz2";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "1ed5371e3a04eb40cc6b75097135985586ab26000a1600c28939d424df5f2450";
+      sha256 = "f9d340abd2a8670098acdf7bfc7e46cbcd84733704aeb4bbf9221de6252e5821";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/si/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/si/firefox-122.0b6.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "aab2fdeda2ccf3605d51857ecd7005da043b471ef3de91211111c6c04f0a81ed";
+      sha256 = "2b6a8c90f7ee5a3ceb28b036e96122964825b18e7f1bd68571822b110bd04cd3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/sk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sk/firefox-122.0b6.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "b3251ba76819d35b26da24080c049f005d43e63ceb863254a61f4f5feefdaf88";
+      sha256 = "2729d5ca2df71490ae85bb73ba1b2c0d56dbca5035928d8fda33a2847e474151";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/sl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sl/firefox-122.0b6.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "b40d690aeece4a09d994597879a5625568a8dce44f8c87835256c555acfc40b5";
+      sha256 = "c652a129048cd918cf1e3f1f6f682ed03bd1130cbeb60c0b5cc24347e7828178";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/son/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/son/firefox-122.0b6.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "06272721d3e81d27ab3cca0845786ac22dfdd70cf695730ff56c3749b7f94431";
+      sha256 = "7c5b38f1f4eac448a02687838f91fced49e2a8fc79327fd72229f9f0d3da740e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/sq/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sq/firefox-122.0b6.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "29da477b4af2a4e22129331ee8a231bf6104085ecc0918d0fc7870dab0d4a56d";
+      sha256 = "3b82eea9afe917c8ee0b05f62011efb8e074473205c2e23e44ee67dbaa37c7c2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/sr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sr/firefox-122.0b6.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "ab7d20c85ed8b79d86042839d0929098882a075db3aef476fab155f2e00723f3";
+      sha256 = "b9fc6bb06155c6a4c08d82f910e061c6ee490af076fd31140b7a01f629fa3a78";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/sv-SE/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/sv-SE/firefox-122.0b6.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "7ad161e52d3902f6991946457b373c576bef6c8e57576a3858f22da6b4d9d961";
+      sha256 = "3858906cc77ed17270a131503b2c2c3764c412523982785b6b62146fce47ce61";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/szl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/szl/firefox-122.0b6.tar.bz2";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "6ddd10980890a1d718fc11dc884080573f7e0bd177dc2434c0d62bc653568315";
+      sha256 = "4dcde859333d827fd57eefac302df7c05d181f65091fbab084ce28c04eaff305";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ta/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ta/firefox-122.0b6.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "9bff70db3a4e82d1c88ac484269db863db91bdc9acbbc623d421f578df78a173";
+      sha256 = "5e4084e2a5ad42ff208d16385a07750f31194ab7bf9ece7605f7947ee0345ee0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/te/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/te/firefox-122.0b6.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "fb56f9d843379c08a7093c83ffff1d203f6c4893280fe3a61c392ac498a717b4";
+      sha256 = "01129c38dcc682e119e64d7a281f428a25fa747d24f445d855a9cc5cfe7ab306";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/tg/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/tg/firefox-122.0b6.tar.bz2";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "5feec8a1ba01e1201301d51a1b55b5a4e77d79511d9a701674fda4e733eb8db9";
+      sha256 = "3fd26937a62aced03542e9b54a1fdd0382ee93baebba42c3c46eca5747b07c66";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/th/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/th/firefox-122.0b6.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "5dcac416794969756ea403f6ef76ba8414a43a2f3b8601c5171b12c27597585b";
+      sha256 = "c3b27e12ac156814135b29ca11376d2fc9961abfc6652a6436d49dee1eb620cc";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/tl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/tl/firefox-122.0b6.tar.bz2";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "9a734be40c279c8327df76c91cb1e5c81558c06de63962d8604c4091439440cb";
+      sha256 = "b83adc0c96d74664caf96a9e9a8f99359d579fc62f5272c37c337925a1923942";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/tr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/tr/firefox-122.0b6.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "6679603f9baffaab9b5ed34f20d41f9094a764e879d9a6c76bd45857798b4ee4";
+      sha256 = "9dad78cb294a1bcd53f68f314e2559351a3a3331d40b8690bbc9066519414183";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/trs/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/trs/firefox-122.0b6.tar.bz2";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "2c61bc81bee412abcd4de08287f36e3326c196513e97cce9be9cf75ec7fb5189";
+      sha256 = "be6a9df1b43797f265e489c037b06d076c04f5034ccabb48c72ad20bcda7974c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/uk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/uk/firefox-122.0b6.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "3ced0aa2e9a142ee441d798a47ec9a08e3fa741cbfe9d3f124088ccd05a3d64b";
+      sha256 = "5a0c690af4ba31a44564385dae05727033858899cf8151e594a332e2f8d62951";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/ur/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/ur/firefox-122.0b6.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "e48e0fb6d5fd25fe3cfbeec26ad1196465c77e699977adaf4d71e19fbe83ff0a";
+      sha256 = "ddffb11eff2428c5ecb541eaa198376aa4400f9fd1cfecf6289c02c23b7269da";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/uz/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/uz/firefox-122.0b6.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "ea0458ae76e50dddd4bb5966846e5cfcabfb2d4cc8884c9a00d234ecda6aef6a";
+      sha256 = "6e8289409af8511f690fbcb3584a5dd9e85bed1f1faacccfcf1c9adea6e5b7de";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/vi/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/vi/firefox-122.0b6.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "7f67f1a6fd898710900a1b9e1bcd04aa8730249257472265766c5424a1865607";
+      sha256 = "3a8edf77d60134cee649d74adb10999a6c118d8ee08d82ee5aa8d3af45a11d75";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/xh/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/xh/firefox-122.0b6.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "5db4ee24e2c2646b7b61e8a453953558e84ff59c51cd70d5937ae3e114d3d8d2";
+      sha256 = "5d72cb2c0bfcb7dd6b535e7110687bf749d319759a2802f8c61eb84225aee214";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/zh-CN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/zh-CN/firefox-122.0b6.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "632595f56ec4cfc803ae94e98f7961823f496553038261800d9d89a344039788";
+      sha256 = "56db8d043fa5100ff955d9d08152b6f3d505e84d2b94e72a7294fd905e7e308c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-x86_64/zh-TW/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-x86_64/zh-TW/firefox-122.0b6.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "f3ba20b6488df608275882b037de062efe5a69290e1ecd96536caaea0477c871";
+      sha256 = "911437ddf951d07b5dc041f7f9c10cf184a59a08f61caaa34ef18b4c65fd1237";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ach/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ach/firefox-122.0b6.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha256 = "e53aca0cdb3d26a83047e5af4f3d522fa5b7dd3ac6352ac19a0de638d7ba0bd5";
+      sha256 = "5ae7d86f64389946e38b61c2a5f9c3a2c28469ddb59cfc2de1bef7470cdf256f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/af/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/af/firefox-122.0b6.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "39f804678212819ff35bfa34ef6c06eebf10c033d72f2cbd272a95d7c05e74ba";
+      sha256 = "d69a9ef4f50e1c64db1611e0ca92c5007b587b2f77b00f847ff30dec9fb340ba";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/an/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/an/firefox-122.0b6.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha256 = "ab1d0ff00c249ca13f2f2404f580604c00b1cddba1190d07c3daac2ca11e747e";
+      sha256 = "d4c038a684c67361319de886299797bfdcb610916900bb947b5c495ce37f0660";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ar/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ar/firefox-122.0b6.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "a9e20580dad651b5f5516d6c62636a25a2d3b5d18152c6fa3e6a139cb68eb8e6";
+      sha256 = "83bbe61304b99fedf03d6be90a682bcb9638cb46a178e05bc5fe616264ac5335";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ast/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ast/firefox-122.0b6.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "234c6a23011440288f389287c048552df3e2757e38b3aa3b4a8eef2d65d13cd0";
+      sha256 = "e4261106a7b407ac37464459ade3265435cafe22ccb1441f13d2a98bb9b139ea";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/az/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/az/firefox-122.0b6.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha256 = "c4e8561139014ea6d1a633858c2dc0c503c919634ec435895a87ec53794b9931";
+      sha256 = "9f1b5e19a8d1324f8a93671d1086b24b39a1526f6eb23f81dafe1a1fcbb97833";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/be/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/be/firefox-122.0b6.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "972ff1a80a47ff5e743d09b96a8baad7a12742a554d10503880b0f4cf887d033";
+      sha256 = "434a70d27ce358e538c051d16affc680c75f9a5be84fef370686c4323b944f79";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/bg/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/bg/firefox-122.0b6.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "782e776efead868840d137e524b66811db8942354cb690d062c5d2fac19fc20a";
+      sha256 = "fa8f451892ea64f8079126b7fb68a2a84517b8456880a14f3044bd9ab4c83f2f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/bn/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/bn/firefox-122.0b6.tar.bz2";
       locale = "bn";
       arch = "linux-i686";
-      sha256 = "d30f3ef788be926fb4e89ae167fda01351ca7643ab2b0870edce061ec731cec2";
+      sha256 = "854f9d913882a64a5395fc0698f00db75ede0c9212605c8c55f161611bbb3bb1";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/br/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/br/firefox-122.0b6.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "3c9ea3db020b08495449df487711b98601e39cd983a2f0e3f7661371654ce7fe";
+      sha256 = "94a0398c564da7b4d739163ab2e51633d8c06dc38a389c64ab43623b947c43f6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/bs/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/bs/firefox-122.0b6.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha256 = "8ec9d497c5c1aa8032bfd6eb3b4619716935d67d4054363d1b14f5dac5da832c";
+      sha256 = "cfa13f76041da1a99e09e5284bd888c650a182188fbb91b29b78f918dd03ee8a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ca-valencia/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ca-valencia/firefox-122.0b6.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha256 = "ab80b0b8cd657917135b7d44b0033daab60827bec9e65661fb9e9a02d4e4225d";
+      sha256 = "2977c373ee45959e1777cf69ac9e7b281f16c5d67ba6678bf177b48d154e7df8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ca/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ca/firefox-122.0b6.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "0f5517aa454bf7307ebb2015375f96f56f59e9c24cf7f9735cb6c7619aade466";
+      sha256 = "8e1a50b513a6cf3368984debec43705719c01b1c847d3bc17abd421801e4549f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/cak/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/cak/firefox-122.0b6.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "f18dc8b6977293f6a82246f34d455567b857edb937fae5109754e780c1991407";
+      sha256 = "e3dd4e2455fef73c68721eeb4baae2f8a5fda9068f583b9ed45cb7f68770800b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/cs/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/cs/firefox-122.0b6.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "ff20177ebf601903556239f6a2b4414f9f209912f0f6bbf7320e63a09b8c31f6";
+      sha256 = "835ebdef76be05afc25147e719dcb19cd06b8c2736e05070e65a03f2d09d45d0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/cy/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/cy/firefox-122.0b6.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "6afb79342ddb53e568598e0dea754e67135ce3cc1eb3f7f4cc5c8f9269218933";
+      sha256 = "b5d77c03b63f415d1821a422a4da2e4b60753b4511dbff3917ee8b57d6c61e87";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/da/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/da/firefox-122.0b6.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "2d56583c30fab008ff132164af35f43d9578bfc1b13e6fa17cd0954e1a480844";
+      sha256 = "33c2b978795c336f120aa6bac07b36c6f32e81ec926f801ea138e39cba15b80a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/de/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/de/firefox-122.0b6.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "6f7f12168bfabe787d36a8ec4d7d5f05c5679543e2f909ae4f4fd0c311ef7c66";
+      sha256 = "4136b8d648fb004999ae66c85bee08b284a07feea293aa5e6aeb5b09a2fb476d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/dsb/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/dsb/firefox-122.0b6.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "abcd8efd958fb4cd07d7b6f163851630fccff3abf2e0cbe40430e48ef9c3df2d";
+      sha256 = "a31be3f87b8321623ad620818943b7e4819edecfdaab8ab915445318c8906a52";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/el/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/el/firefox-122.0b6.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "f5f2ff34cdfd9cabefd3f068d8086db804b045b242ebea4ad416510e031551e9";
+      sha256 = "64d167d90b69e67c2415adc8f976cc6a22e51573f0f77e7cf593100677622786";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/en-CA/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/en-CA/firefox-122.0b6.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "1645f59cc9db80ed34dbb45c5e1ff9b270160c38b50548b34b580c7e68f45497";
+      sha256 = "283e7745f1d1ca28842d1e13a31de3780ddbedfc93db8db1e8dbc6ee2dd80c86";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/en-GB/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/en-GB/firefox-122.0b6.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "5c5b1872e5965fb6c7c52e70af233d1cb39b6b9845129ed6bed19f5a716f69c9";
+      sha256 = "9364476604a448b63c558c66ada916da538487a7f7c661527b06cbe8ed69aa2c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/en-US/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/en-US/firefox-122.0b6.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "a7b405ad4f8d60519efc6f5433318f2f4cac6a898300dd9e06ec9a38a00e7d9f";
+      sha256 = "3fa21d6454d69da259fd874ce965634e9b9dcbd8b43d637506d862f0577ccc0d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/eo/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/eo/firefox-122.0b6.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha256 = "f88898bf1efcdce421e7f8ab0389ee257d588b7a93362f685cebdf24f2e460b7";
+      sha256 = "e6477310aa46167c52ac9b651afd0afebdd632118166d8301d10216a66d8da4f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/es-AR/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/es-AR/firefox-122.0b6.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "50dbdd2d36387e51bf7534a4e661c4b62381ceb2a727e35e2a88bda96679209f";
+      sha256 = "beaf4be9a84f0d5f5e71b1cd3c2caad96958be3f8f6a96a6727e6162c17f49c5";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/es-CL/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/es-CL/firefox-122.0b6.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha256 = "8796f21f065495a93f853133a208acd2aa91d58e2c9029fb1f8262ed1ee09014";
+      sha256 = "d324da1971520c6b74102062f80137bf3ffeec856ca8f98df4182c11125b1272";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/es-ES/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/es-ES/firefox-122.0b6.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "a551586853ad5923ca09e7d77b69b220779dca77c36e37f5176a4393c65a0032";
+      sha256 = "fb307ceb6b86dee92c8e0e006f66d1de7ff22a221d687e7bcf627f40bb99d2c3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/es-MX/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/es-MX/firefox-122.0b6.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "f7a442484fd8396d7480f2f1b719deac03bac92bd7bfa23692e6590dc6db7cf9";
+      sha256 = "3e948d0523bddd589af84d6a90998121f2edd80a9d1ea0fb1b3254ba131e07b7";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/et/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/et/firefox-122.0b6.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "0eb1aad68e73481e6dd4948c3d691aba69d698a9819f4eba8e7e7dfbe9c436ae";
+      sha256 = "e9c9be0b80d190ebe2bbd15406e1738b6656cd8c293d8d43799f46bd9378f736";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/eu/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/eu/firefox-122.0b6.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "b19858b2e0654bc88489cce8a10e6ed31f701ef8aa515390d8c5865315bd81f7";
+      sha256 = "a6334b93f432ce294707a00ae350abfaef4729fe419264d3d61bae64bb356d0a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/fa/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/fa/firefox-122.0b6.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "292424afc766be9006b594ce777cf5f710a445c38410350aabe3e7bb4ce7bca1";
+      sha256 = "68d8bd28c8ef9f3076c827765db95add5555e0c1ab67a2f2ba536143ad04c2e3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ff/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ff/firefox-122.0b6.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha256 = "e6e69e6d7f8bccb2f4b3d32c5b48c3b1a677a92e0792a31527543bd234169103";
+      sha256 = "c9db5c567de6d93246468a8fe44193a3229a6c941c6476753e0897a07a3cb384";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/fi/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/fi/firefox-122.0b6.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "02f5d399cc2e14f08ca2e323b38915aadd686eaf7d5f33a23eaeeae40b864631";
+      sha256 = "fcaa67233b496f0cab967cfc42ccc5f90200c659fda991eb3e61d22103937074";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/fr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/fr/firefox-122.0b6.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "1b587b32e2d5095907fc8d392f82973075453d9b830de5b28266eba34694d305";
+      sha256 = "d94024e29b91ff88eef614774c6edbc15827fd116d0ed3c5d113d43d158bdd1e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/fur/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/fur/firefox-122.0b6.tar.bz2";
       locale = "fur";
       arch = "linux-i686";
-      sha256 = "e9104d5c05c2728a9027f81d7709401b14d0d3f681b9c917448c5d28fe19c1d8";
+      sha256 = "df8417035e25f60af9106c16ff3c605b7db44d5dd202f46b808c5c190efcf158";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/fy-NL/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/fy-NL/firefox-122.0b6.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "0bffc1fc0b09c9b4c260e0195f1eb8ec8d0bc198598e1903262c9dbe955d91c0";
+      sha256 = "24cfa28b2db2857570be70115ed2c3cbc8f1ff9377dd2116818d5a05305b9946";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ga-IE/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ga-IE/firefox-122.0b6.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "019b3602f776f2e56f477be73e9f68297fdc63feea906c95c20ec64f008474df";
+      sha256 = "b88ab79feaea4f627395cc9c45cd45bd988fd45a58078e85ee439b546173b064";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/gd/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/gd/firefox-122.0b6.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "cd96ce395bd3f288052bfa02f13e61c2ea26daee744b255d5ce1c7542244ef7b";
+      sha256 = "ba11670106ad67f944ce2c1d3ee3e6c218ab2083d0a36de58900fa0da5aa6272";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/gl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/gl/firefox-122.0b6.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "1d16b36daee3ba95477edf934f44ea52ae4f02edc554a42d6614d1d0b919d695";
+      sha256 = "654c8b48df3fab43ed93edd5c74f1cd2558c37807af0487eba379c8b9bbc03c6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/gn/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/gn/firefox-122.0b6.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha256 = "0074d580db405791504448fc006848c7ff9530fc1895f8dd95dc69c0c06baae7";
+      sha256 = "443768a92d4e672213a827b222992ddac534e9bebd5795694023c9f8edce9c98";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/gu-IN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/gu-IN/firefox-122.0b6.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha256 = "86f21ca517c89fab3e1a5703cf880a1a9b79fa0bef16e810f13746e9a59ac698";
+      sha256 = "d5e36d1a0150088ee66e70f4549c316a5fd6fbd1a33ae52696d0d3a85db77d1b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/he/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/he/firefox-122.0b6.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "704c8c1b12ca2227e4dbd89f51c9fac7a2769f7f0d81ddc11b40e2a8fa869681";
+      sha256 = "0d3f06e7e3c297dfcbaf91abf2bccd663b9cc8009e814581e1556813eaa52587";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/hi-IN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/hi-IN/firefox-122.0b6.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha256 = "3a2fc246b14ee2d712e7c37e568024bf314ee1dfeef8cdb0f668acc1a9aa7ca9";
+      sha256 = "646886ffdbb9d375600b494fa09eef716dbd9f1a1ae018ead3cf8edad0720126";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/hr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/hr/firefox-122.0b6.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "bb4b8af71da2fb4ee21c9ae79cab7c76f06cb2a2aa63dde5412f905eeda02902";
+      sha256 = "f94fde44a744ce6c3bddf5adc540c2aafb29462c1860176e503690bd17dce9ba";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/hsb/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/hsb/firefox-122.0b6.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "2cfc44287cadc041419c487a2dc4809676d54703fd7526b2478f1769cf7295bf";
+      sha256 = "d5591872f73e5801f0d2d6f371df45a30d6de9e79861fdaf3ea9d8733616d98a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/hu/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/hu/firefox-122.0b6.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "3ce46f795d287ec4a8dba73dc3f154fbdbf49e36458bf8f44b8fa889ee8e9f25";
+      sha256 = "4721d36df920a2abaf45da837d14f0bf7e28dc91f219e7d3fce3cd029b398520";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/hy-AM/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/hy-AM/firefox-122.0b6.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "b5d4b2bf65501a2a062d6d33cb8ec79fa3b1ea96d3dee8276fcfe90466b75f9f";
+      sha256 = "2b2087d78aabdc3981314a9e269a61db853538a9d5b397c9d7e9a627bd62dbc8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ia/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ia/firefox-122.0b6.tar.bz2";
       locale = "ia";
       arch = "linux-i686";
-      sha256 = "57a39b1ee524b64b3fc02bd6022b18b9ccb78c188b6a00c175a9591a9f34cb4c";
+      sha256 = "4ad9bf813541edcd66952b23d6fc17dedc41ee389bcbeb88d9e0828dc9c44267";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/id/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/id/firefox-122.0b6.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "0e21bec921bca716fac98ac7372bbd0f4e08730038527dd1a3f8d2368649affb";
+      sha256 = "48e29493e8a6bf9ed72b027c420a555e4a592fc885d33388492b1b36409201ee";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/is/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/is/firefox-122.0b6.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "cfec6f29a76b1fdbc24fb2b62878bf219bc62d4ba49b84ac74644d32d663ff40";
+      sha256 = "4b5c39bf53d2688766776046aa47147d0bfa54b383ff7a02679876d8ed21cf12";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/it/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/it/firefox-122.0b6.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "8de32508ec96dfb9aeee42b3ddf165d39347af836328dd327fc085ab63ab629e";
+      sha256 = "fa5f34ac0272bd1a5c3a86f1a02502c27455126a8cf02a587d9b34632b72257e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ja/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ja/firefox-122.0b6.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "da471e323d0788b4f9469064231c1a30121e0c372109b4ceefb293f360837c1d";
+      sha256 = "7661800c8feae2cf3c6ea7c5489b7c2ecdc32484f3a47c4d8e163381ecf94f21";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ka/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ka/firefox-122.0b6.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "48f04b5e1e955ba528e4d31e51dd407e115ccf83da381f22ab6f592232fb1ffd";
+      sha256 = "7f0688c1ecec37856102b3215629f89fa0990981d7f151d81841f023907bfa16";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/kab/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/kab/firefox-122.0b6.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "23e6959f1f8c5de089ea4dcccbe366d383eff584dd1b5a76ff5c27e58626ea9f";
+      sha256 = "91a34e8a429376534ccd132b109a1953f6c64d4be2a6bd74a2e8869d86c3dbae";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/kk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/kk/firefox-122.0b6.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "d999fa29de25472206bc07d6696e60c6c43d214427cd98bf8a1bb07a063fa550";
+      sha256 = "a0b1b87a2e7c8eddf6800c2064291b82257fb277b37f02dd889b2d3131d25365";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/km/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/km/firefox-122.0b6.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha256 = "f8d483c51e862cbc5b79672224fc534adad16875bca2ca2b3cbf56a43acc9114";
+      sha256 = "ec24c709dfb430029cdc5e8db545719846872894ce8e1c43afd481920b63cce8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/kn/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/kn/firefox-122.0b6.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha256 = "23c8e223d4285020c2eedbff9a21259c3363b4e36491f628e83b182cf2d359d0";
+      sha256 = "c26df5800a4daad798176106ae1dddf32ebd0637b4e44539566716a337836079";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ko/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ko/firefox-122.0b6.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "452de5fd6c913659f988ea8e8b8ca10fa3e8738bab9d26bb0452bdbcb56dd81e";
+      sha256 = "6d24c6dde0c7808f9a7f513927ba4e18925295d92eef3c6f8d5bd49ce30e476a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/lij/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/lij/firefox-122.0b6.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha256 = "71007a608ebfb0f2937e149123ae1204ceef85d8a129b57d1b89f6cdaacdc7e7";
+      sha256 = "696b24617ab74a7a43244b82c0716a73182e2de1de89dea05a3b44024144a538";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/lt/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/lt/firefox-122.0b6.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "5f82e611188581d38c8db1d03a253ab10c3e4805451276e4714635d0fd509fdc";
+      sha256 = "5da853b5e55374741daf7fcf2e3e670790cebebded82ab00c7edd0d34fe3044f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/lv/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/lv/firefox-122.0b6.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "f7df8dbad4c91aa2d5c402487bc8a266ccd3477b44fc58f860f509aac9e0d78b";
+      sha256 = "f93e1a2f73bfa529269189ac578cc530adbba390d9d6e16ef6812909d356a5fd";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/mk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/mk/firefox-122.0b6.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha256 = "ab8b6a5f9ef8bced0591968dc123c89bee4d9a7be29e0387255cb716a460c491";
+      sha256 = "f9e4e84d74fb1f1534dc0f35c2b6fd81841f03ba7d5e43b36ceacc8ad88bca70";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/mr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/mr/firefox-122.0b6.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha256 = "74d9e514e9f6086b30a843b11cd02e872c5d10bb9e991d2e00e67581bd2ca0c7";
+      sha256 = "a744b63ed55ef583d6dd90aab8585e300c4f806f0b5e1e610733f57d05006300";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ms/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ms/firefox-122.0b6.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "515d770951d7b112be8980b5482b3cac9c1f6b085c6c67056d6310334313a17e";
+      sha256 = "b668231607118232149932d53bdb5fb1c9eb5e0664ab04ad99a7d3184e5645ad";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/my/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/my/firefox-122.0b6.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha256 = "70bc3a89af01cb7fe91a3c8d3e2b51ee8711f205399d829fba0c5f67bdb13259";
+      sha256 = "3bc3b8811b485fdebb2a3d9e61d84290bd59250452067c525ff52a9f3cba10fa";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/nb-NO/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/nb-NO/firefox-122.0b6.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "0d7497ce372be43951963a7708e580476ad9606bd577cfd6b84613ac16ff1ad6";
+      sha256 = "abb6e57b99d4951ffbd49b896c9190ed10550c2c76c9f740591ee67c4c1d61e2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ne-NP/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ne-NP/firefox-122.0b6.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha256 = "c3ed492f8a4fdfa5c6765003c07654da9d9efeabaaca15f67c84518ba10d04fd";
+      sha256 = "4d793ff139508a51d3ba018d2a64e44335af7b9876d5edf7e0642af25fc3cfb3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/nl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/nl/firefox-122.0b6.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "24077f05377cfbc11521c88f96d81f344b1d83a6dab4103fb2ef0acbe684f2eb";
+      sha256 = "4713f57be4050e68e05650de9c2d2c6d0b5c2367e601eebdad507a0bf571dbeb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/nn-NO/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/nn-NO/firefox-122.0b6.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "eabc24681261270677c622be6f4feb412e889fee7e7909e7b1c213f2b5d5f074";
+      sha256 = "23c0515987c77819f84caf32033a65c5512194c67967ed6410af3d9c9e67022b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/oc/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/oc/firefox-122.0b6.tar.bz2";
       locale = "oc";
       arch = "linux-i686";
-      sha256 = "84249450442b0784f5c1d9ef80148733697fa76a7b7cbd6fff826b17cd587d34";
+      sha256 = "167109a7c1677a7f9a60d9bf18ec4830a5f7dddb9d09c472b0e64986c75085c2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/pa-IN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/pa-IN/firefox-122.0b6.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "a9a4d9d541a875fcbdf641520f78cbd6a7e195499b860c2b90a24151777af518";
+      sha256 = "a6525ab577c6b9ed7a790bec7d9a0b5737dfb2d63077865ae3169f7473cfb46a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/pl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/pl/firefox-122.0b6.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "f25078cfc1564938d322dfcf4caa7d53aba151779441058b8d0eac9c24cf36b8";
+      sha256 = "e5918d16c728b1b2af8ada2237ac3b0c79b09361c9c2ed84369bcd906e2c663a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/pt-BR/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/pt-BR/firefox-122.0b6.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "c257c77acbfacd8d6e665510ebd819d04af274794f7c4279d7a5ae5376548740";
+      sha256 = "21500a921868dc00f0e6ce7aae8e8b47a5c7eb2a3202800713bd4b4aed6b898a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/pt-PT/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/pt-PT/firefox-122.0b6.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "8a95dc319c5dd036ba1ed46c51306c2d72e1183b8b9495d2a7a04f2160037262";
+      sha256 = "643f2bb926e7f3a1c9295b158e3a2231c92e0239aaf383e19fb2be2eee3de35e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/rm/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/rm/firefox-122.0b6.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "213173775951d23ba7ca90d4f5f0e972970f5e70a94797dcfb3a4c431ddb3461";
+      sha256 = "23f94267c43fc45d29d8f059098bdb84fe0888038ebc96b17d3de506711abc3b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ro/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ro/firefox-122.0b6.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "fd8149548cc99a603565406e0bf18af072406587b8c99a2791e9794db45b37be";
+      sha256 = "dc14bd21c5b1dbdf2ac5d6eaeac445559d66519aeb6cce1c229fc101fb4bd6ea";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ru/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ru/firefox-122.0b6.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "ad6ede7fa8d2492dc282672e1fe650e480282f0383e5bf972fa3079d032e7fd4";
+      sha256 = "04b6521af4b8f3fe59c98bd5bb474fa3ed1599085607be74b31076895066cdcc";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sat/firefox-122.0b6.tar.bz2";
+      locale = "sat";
+      arch = "linux-i686";
+      sha256 = "8ba2b861a49b512dc123da29d667f466a897196046ce77fb31dffe10bdb26e31";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/sc/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sc/firefox-122.0b6.tar.bz2";
       locale = "sc";
       arch = "linux-i686";
-      sha256 = "4165fa28ec0395c4c73440d6ac5ccf507fd59170eb69c56d73c58cb194a18b8e";
+      sha256 = "1f952409027d43dd5717beed94b7a23b75bcbf9f5217400d8dd91cebcb4c2cb9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/sco/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sco/firefox-122.0b6.tar.bz2";
       locale = "sco";
       arch = "linux-i686";
-      sha256 = "0d6b08f75cfcad251ecc4e5057ff6ea36e889607e4073b593e11099ab060e6ad";
+      sha256 = "1da901816822286f4eeb76f52d22e2b43d5e886c1046e72e9795984440b8ba90";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/si/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/si/firefox-122.0b6.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "f13f8fed792e28048d2069fc70373811c520bf21db0404e3a24245f4fc8308db";
+      sha256 = "6b6a48e119363ee1fb8e03000b5639b349756f0bd280fb0acf6c353656e35b9c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/sk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sk/firefox-122.0b6.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "b4cc004d195f2afd25fc4adffd322a6e969533ec80b4ddaae51f05334968f40e";
+      sha256 = "ccd5c1d9e9b988f13d4e0ba47014a3be653d19d7a19e5d5148587f303b4e0735";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/sl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sl/firefox-122.0b6.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "4d67c69958e4582af0b94dcf9e2c31d83bebae6fa5b0b8679d51ac6c43d7c795";
+      sha256 = "db42b8bdc9bbbd6462020cefccbfc9bd6e21978154d74cd521a47b6a1932c339";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/son/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/son/firefox-122.0b6.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha256 = "bf2485df2689593243794df95d676a6fcdfb9f1d4ce364c84ba9f101b2264eea";
+      sha256 = "1f8e3410bc435819044167b0652bf4654eb23245850f3dfdb4ac415413e47556";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/sq/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sq/firefox-122.0b6.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "33bf4a96adb0535524c4e9283d54c9b811eab476562cd56f699ab6ff0579ec0e";
+      sha256 = "c94ab33721fe15ef0b8780ba732e4b977d76b140d049ee2b2bec41526b1fe002";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/sr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sr/firefox-122.0b6.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "6730e09e523b515d81977e9d4036b04f0b90ce5523f221775cdae222b926ae0a";
+      sha256 = "9b3e5980973637bd27d3cafaa574f63dfcb2adddf62dd3c1eda3ed9f63adbbaa";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/sv-SE/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/sv-SE/firefox-122.0b6.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "637f7691325f447569973e2a9beaa6be4b2dab8bf5b6422e90a158edff00ee92";
+      sha256 = "d106a4cfd363bce2ede7fd55c318df9da69564cc4d975bb232eafc87aa8e221f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/szl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/szl/firefox-122.0b6.tar.bz2";
       locale = "szl";
       arch = "linux-i686";
-      sha256 = "a23fc0c34fdf64176dca5f8b23a9a381f71dbae2d8573a0d286f39a61deb94cf";
+      sha256 = "bca32508939b7188162893268d63edd253405e962c733a313d3e91d169095582";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ta/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ta/firefox-122.0b6.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha256 = "065602a04ff6d4fde955dac629f8495c3b4a7dbe5a05fd2b75b00095ad88f438";
+      sha256 = "e5c73b72dcb5bfd06336d8e6f36e3bba595ad079655b583bb53d512bbecd634a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/te/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/te/firefox-122.0b6.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha256 = "ddff23965ef7bf5430d79a6e9d0c83f420ba7967b4b92729724b74632cb51992";
+      sha256 = "6cada94c97648581855bc52bf39245bf56ae7d18170abfe30826323de5d72b29";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/tg/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/tg/firefox-122.0b6.tar.bz2";
       locale = "tg";
       arch = "linux-i686";
-      sha256 = "377906226c488a24a229aedcdd75d128a413e0b6ca70215507b306ecbe2c93d5";
+      sha256 = "d73ac9f4e53fb7cf52bd4318783c6c2b41cfdb49597279d6f1c767ad82667e12";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/th/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/th/firefox-122.0b6.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "9bc4881b5994d938dfda2574b8209f683896aa99d09231163f2500057047c2e3";
+      sha256 = "94cb37f8d96753b589710ab233f4a1070ae5da65324a5d4cb025dc482c83f87b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/tl/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/tl/firefox-122.0b6.tar.bz2";
       locale = "tl";
       arch = "linux-i686";
-      sha256 = "5173d2b13807be2303ea11e5d32d1c504bc81b8c8db7c74de9f4388ef67f9d53";
+      sha256 = "ad1e1c8fdd9bad472d2e4b498fec1f3f99b263645b3a2672e5cf7e0c438d80c2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/tr/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/tr/firefox-122.0b6.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "c12a8c580fc75e6827ee94b30f50b66478fa672eb6821f2280589f5afd3c7cd6";
+      sha256 = "4f605f551205270e8b7668c5f4ae621a39d93c08ef084a19d28ac73c584f77b8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/trs/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/trs/firefox-122.0b6.tar.bz2";
       locale = "trs";
       arch = "linux-i686";
-      sha256 = "f3a63164cb755674c63fe76c86bd7edb075dabacbbb078a96ce2afa36dcaf1dc";
+      sha256 = "86904fb45c8146fd7a3b398c6a6482613763b03e900273a661949db4a47fc5dd";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/uk/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/uk/firefox-122.0b6.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "f815ef8bcc95eeb3f5ebc7fe7a92406f8f9499b8a691ca07ae69e4fef6a4a051";
+      sha256 = "9310acd5d771b56cf2d9af5c44d27e2e98eabf46ba00877b660b3ae9d20ea20d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/ur/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/ur/firefox-122.0b6.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha256 = "21665a39565e990ebdd369c88a684b247ccd5a2ff7268d9827c4cced5a1d44cb";
+      sha256 = "2e9bb2727391ad0424bae30f735652dfdb100a4386ceb9eef365f9dcaf2873ce";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/uz/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/uz/firefox-122.0b6.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "e3527a83c2ef6f7fce248bd3eac7a71b53c95e6531ba66ce16d0886de6b52769";
+      sha256 = "1cd0c51b343ee57b83d0d50f6cccab77fce7d00cbc69debfd5f855317728be6e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/vi/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/vi/firefox-122.0b6.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "6535325b6f1182f0a67039f5c9ace2f1db8d5cae69ea03868828d75dacdc2df2";
+      sha256 = "9a9ae99f4b82c2095e472d6ebe7aa2342a94c6321a52f4fce4d11a9dd5dd91c2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/xh/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/xh/firefox-122.0b6.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha256 = "8e7d67535c19f672b42195327f85737cae24edf5dd96c2b474028b43860b3a34";
+      sha256 = "8fa4510bfa45fcc4ea8b467148ac210a5edf45789aec5eb50aae24bed68e992d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/zh-CN/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/zh-CN/firefox-122.0b6.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "24bddfdda2c7eeeaa1d66783cd4fe0b7b47b99d01250a1f6203f5049142be911";
+      sha256 = "bf6c1c5d6b8a0754ba26fd5a38fc716749dfd00323fa6e2a2993210767284c61";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/118.0b9/linux-i686/zh-TW/firefox-118.0b9.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/122.0b6/linux-i686/zh-TW/firefox-122.0b6.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "6fbd5d7bd31ac65cfe88e393cdab0ddab6d50c9f9e3718971bb16debf04bd10e";
+      sha256 = "439eb10caa3c5f183119a2ffb0e5ddca30c87feb912c4b38cdc187036d557473";
     }
     ];
 }
