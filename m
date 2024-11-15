From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] firefox-devedition-bin-unwrapped: 133.0b1 -> 133.0b8
Date: Fri, 15 Nov 2024 00:16:32 +0000
Message-ID: <356041.patch.5683608cd3f1@nixpkgs.nixlore.dev>
In-Reply-To: <356041@nixpkgs.nixlore.dev>
References: <356041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356041/commits/5683608cd3f1178246f312ba30f978723b479ab3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firefox-bin/developer-edition_sources.nix | 826 +++++++++---------
 1 file changed, 413 insertions(+), 413 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
index 156ab2725eaa..8955f43e27f9 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
@@ -1,1035 +1,1035 @@
 {
-  version = "133.0b1";
+  version = "133.0b8";
   sources = [
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ach/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ach/firefox-133.0b8.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "5c42ebef65493ca583a7f00d22bc1b7f62cc9bd91ae96c08dbd74d7126df38ad";
+      sha256 = "6459c1b5955e735b4b8c73e2162758525a3c65c2c04646d5ce44266af902f309";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/af/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/af/firefox-133.0b8.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "6d1ff31eaf8fe786b9de349314175a1b542b7fbed9510d30795cd7898260580d";
+      sha256 = "2a0a5017e7a137c306f89408acee7e22f10521f0ad595f47323838915fd96ba8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/an/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/an/firefox-133.0b8.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "9e4aee3ae27ce32ef25865d23dd00e62c627e4e1cea5cc71a456aa514b41f8fe";
+      sha256 = "40ccac235c97576dc1ca6c70e564186851679a6a7b6245de84e00e9819f31b55";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ar/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ar/firefox-133.0b8.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "173b9c75fa988e17f85ebaedc81d7f01a47e1cebe9b5705c21b6ebd9b68f870c";
+      sha256 = "8b23c328b74ef18de075783e881803025579f345b0c359c300c2669392137886";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ast/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ast/firefox-133.0b8.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "82322cc9db2fb89267b28b869cc1d3abd9a99f53967bd588e1debd8c7c3d2a44";
+      sha256 = "89d4805c0570880477a8fb803617a8933c56d1c7d10bcb45e1eaaa7ef038c32e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/az/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/az/firefox-133.0b8.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "8eded83bc34d39495ae67333f96efc00e71d3152d842ea8b70ad09303b479af9";
+      sha256 = "9fd2b3d07e009987de7e41bb35c772f962f104dd8f81d8254bf82efdf6eec8b4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/be/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/be/firefox-133.0b8.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "240be57831e1981cbb6fb803e7c269d3e4f880aafefc4a94eb848d8296e511a2";
+      sha256 = "159460fa22992b7a1283195ab6beeb84977c50732684ebf4c40ba407563e9ede";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/bg/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/bg/firefox-133.0b8.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "75181bb251f3a0ed3ee54a59d8336cc5ae1b9275b513c6a251e8f7b61acca0bc";
+      sha256 = "8efd9e63426e381574205c5f0d360f9e87115fd6e02499d483782ef3e90e5bbe";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/bn/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/bn/firefox-133.0b8.tar.bz2";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "b98e1240f7a254de8d11a20081b9b78977ca5fb457a554a59a9898f6a02aa2fd";
+      sha256 = "36138c1b29f9cdf77617c229142c49f12332dac1af7a1320a885dc0879dfb680";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/br/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/br/firefox-133.0b8.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "f9ba2badd98674e657d6cc11a8bb0a9dc40a987fdd9feb6c5c09cc724b15a1c8";
+      sha256 = "c0352113d7bb83a9134cb136827bd43d3405882d942b985372eabb5d41c57931";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/bs/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/bs/firefox-133.0b8.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "7b2bc6c540c69db95777ca8237408bb0c7d9722edbce25a1b0ff768ce401e759";
+      sha256 = "45dac853274b7e62693a2a5316865e0fbaad32b9dced21081bf6608ba6445298";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ca-valencia/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ca-valencia/firefox-133.0b8.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "48f589c0ae08b84600897683d8cc88fa8e0b6b7feb9803a9ac7d0f6eff57e39d";
+      sha256 = "21557566875adaf197b1c56e1d58b086dc76d45587ea4f713e4a5e617e209b97";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ca/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ca/firefox-133.0b8.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "dc9b36d6d4fffd577d793edb4a15e115ca623e7160c3ba122ed5b7b91e6213b9";
+      sha256 = "7bace925bb414c1a4a13ca19b1bf2a7e81f8e107379615857450b0b6062223cd";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/cak/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/cak/firefox-133.0b8.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "d23edc8e857bd65bddd142c9f8d324951e1d8c47ec5457aa5c17db1c1f8abad0";
+      sha256 = "224b20c01ed91413a2746535aeb71cdc0f76c5d85a4c8607c84af9123f3299bf";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/cs/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/cs/firefox-133.0b8.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "aff33a070bde117bc895a9341db21a66e22b81834c4035a7d8d490f276778027";
+      sha256 = "25443bf0ef0508faf40d5108e2816b739e967262eae695f3e246a438c46eab5e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/cy/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/cy/firefox-133.0b8.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "75bcfe33c4d161a64e259112032ade36fb8d02284b3882c948c62e04082caa0b";
+      sha256 = "e12f829e10d388c52e000cd5c486c3883a5156ad0817b9a2f28a8a9303eaea38";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/da/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/da/firefox-133.0b8.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "797573e69ac32c81011e8f627ec2cbf621a5bf189ced7514e3fc125ecc889f7d";
+      sha256 = "f8afd00ccc85a3a8350b4ef840cb13eab9e5afa61483761237f3f210ecf8624d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/de/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/de/firefox-133.0b8.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "414afe0dc658893cce23a21ddd4f879e8402a1eea60d62ce591e483da657b48b";
+      sha256 = "d6f4bbea3ec71fdd120c9d77e843f8d286040060efa40ba20d7d6a2388b45f06";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/dsb/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/dsb/firefox-133.0b8.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "4ca0de6888fdf03640b2d25eb46a88ed8b43eef26a71e2aceadd8c22341ce1fb";
+      sha256 = "9b51e27b84f2a09ba0687c0c23b570a5b56e67c509306759ed12f80b16cde069";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/el/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/el/firefox-133.0b8.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "9eb42c8323ac9f05f157a36265b3cffc3b8c20f9730018912db76e9bb511a023";
+      sha256 = "6d6e9326863f4e5552da839bc32dbd27648f6e78a304131f455770238f61c012";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/en-CA/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/en-CA/firefox-133.0b8.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "54a05bcd08463251bd62b5e1b43e2a063d6a757f66855cac981c19482c171205";
+      sha256 = "359785e817b4eddde6ff073d731eccf6dcacc08bc680c018cb3d7b525132e865";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/en-GB/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/en-GB/firefox-133.0b8.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "8d6070c9e4d20aa11aec0b1b89963c103c665035f6a315adf5c1321a8f84c03d";
+      sha256 = "679bfddefd33f8bf8f5ed7427d5e64ffc791aea57b48e7767c1561f377f39e21";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/en-US/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/en-US/firefox-133.0b8.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "bd60365443d1063aaabf555df4fb11411fd29ea31ac2aa1c80c9ada0e363e087";
+      sha256 = "c86d126c7e6ee621706177f1ee5d52afe894570a485d40abf1fc261e640af8dc";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/eo/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/eo/firefox-133.0b8.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "c145076111c58985e25d4ca937ca51a92e1359b8b87d117c1ccdd8aeda58bb83";
+      sha256 = "a314d68d16be090cb6a3bb0150293cb375799088087b2726e9c2fbc7157f4892";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/es-AR/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/es-AR/firefox-133.0b8.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "aadd10fa5e2c58b77caef30e59d4ba6f6d0c7502387bc6e96921b3308383f065";
+      sha256 = "31b4122c8eb9263b0b0e079edc9f191a9d6682b11df67600f364006e97c232ea";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/es-CL/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/es-CL/firefox-133.0b8.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "5635b30ca049a62e7ae2bd2ddb5a5d0bd3a89ddc4fbaebb9aa8069d55c28b6ea";
+      sha256 = "15e77c6830bce174bfffe6f6c702362df9502bf896658e72ec6f394c8c0e731a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/es-ES/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/es-ES/firefox-133.0b8.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "cb65652cc54501185be04b33c2f89d29ae118f84d30149f747270551fb1a1b9b";
+      sha256 = "76a0993b3e7b2394bd7ea6c3b9b2f2789acd6ba91ab505206c7c15a64720815d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/es-MX/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/es-MX/firefox-133.0b8.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "2a9ed3f17448c7c2158bb13c757fa42a473bab4208e17879f7be7f45d2b3e532";
+      sha256 = "88367f2ec87cd999d769b291b5efe887b9d488dd9b7d6e6338b32d03203b2fcb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/et/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/et/firefox-133.0b8.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "edaef66989d1641d2854dc2766d99ed46764b2d769093094b3dfe15a31f52d4c";
+      sha256 = "4f9ac4d74cc18cebeb6f715a7daf978b3a16c4c71a6cf07282d5e5799a02b903";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/eu/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/eu/firefox-133.0b8.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "92f713be50d333f4a09eacf4ae63d3031fef13893ec96d4e5fc1f6a8085cfc7f";
+      sha256 = "da9c9fa34c6ab9162d1286d8ee5a66205b1407c126c60e26b89c6cbad3170af4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/fa/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/fa/firefox-133.0b8.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "d67cb179bb6ab763867a0c3e37f4a60c0374343a5c3832ebd515bc22e10db74b";
+      sha256 = "4b80744bdee8ab056431b50b3d41b8efd5a48fd3207922bb0df81a0fa4c50abd";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ff/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ff/firefox-133.0b8.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "a3a2453735601d5ff84214061bd0a13c34d0c77c186fb224565573bddf27fff6";
+      sha256 = "30f87bae50dcd318bb60ccc0192114ffedbe27d39570da6c815b9ea1758173c0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/fi/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/fi/firefox-133.0b8.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "0be6d6b66280b352783a276eda0bd4895f05d27b0012528c1d1c73ab15326585";
+      sha256 = "1573ed0500c797fcf73b43d670fbd2506a97252145845a542032aca4ef017ff6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/fr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/fr/firefox-133.0b8.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "2ebeaab8ca0e53240e8ba2858b7a161a7725336be452c8deb643f36b4398e619";
+      sha256 = "de5d5deb8bfc6cc869e7e9826a22355c2ecc0e4b4d73c7d31c8f013d52957678";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/fur/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/fur/firefox-133.0b8.tar.bz2";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "a5bf8c850244ac685fcdc21e988398bfe740b4b7cf8bb871e9966b12f73cd1f9";
+      sha256 = "380c18ad05a508051ed6c5d882a018d7a355893c5c087e3b3e5f4bfc326a3733";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/fy-NL/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/fy-NL/firefox-133.0b8.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "09db11c5eda2a8b3b0f456fb5dcd35dc794d0793d5b48c33cb3c045ff6ac7ab3";
+      sha256 = "c82d0053ca69e89064fb9f8959a4c82f1134f36e39756de4fc82ddfc1c087543";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ga-IE/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ga-IE/firefox-133.0b8.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "9f3b087ad1193a637173b912139750acc0c06a52e11326fcebdc8371b74602e5";
+      sha256 = "b1afcde00da0f210e59315a41f0a89f196fd65c629e500f7d83b0900ab6ee786";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/gd/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/gd/firefox-133.0b8.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "8989162bb822f5a9a9f51eda496022066e232e93f97fc0a4c3a533c37f688090";
+      sha256 = "2c2b081fbe3731bbe74037e5e09514a9d6ac7b0c270021899768561a5007c9e9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/gl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/gl/firefox-133.0b8.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "84a82790c373b0b70410fa06df2e63d776ac709345eb11a6464143371c9e7dd8";
+      sha256 = "e233a51914d8775debdcf9401d68f3bfd7be19f58d14c53da23c49db7a8dd018";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/gn/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/gn/firefox-133.0b8.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "409c4d33cd7120e9e6b81c245f6b704052644c262b7417316d02c965e3127ab2";
+      sha256 = "f3cff9f98ba01d344c0993b0a6e85bfe45d3ba6cba6df8006909a6e376f19dd8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/gu-IN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/gu-IN/firefox-133.0b8.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "dda2b37db9e0913d4bff59671eca21479e6e64b41f41ea9879c98d42864eb4fa";
+      sha256 = "b5c40b3cef34b389bb7a096a72758f20409024f3794cca283623bba546925321";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/he/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/he/firefox-133.0b8.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "1b7b0eda7e646daff52964f619fe9c463127aba76a4dcc472c75af25ce412927";
+      sha256 = "2fbe9e97111a8dae39df2f1694f96e27c3ea8788b1f531e44bcafcef530da6ff";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/hi-IN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/hi-IN/firefox-133.0b8.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "8a0858bdfb74aeb3fb5dc7f6f58de97ba72b1a7280f23a7261c838cdc3f3b4c3";
+      sha256 = "1e96b89a5fc7e3789baed16b57b88d391e1f590fd797badb6dcd46b74d0f96d3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/hr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/hr/firefox-133.0b8.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "666c22ef6c63393fcfadc106e5d9e45f9045871d7320084bb27bea2bc940a4dd";
+      sha256 = "6af2516e8ad6eb96eed441b0b23a99cbf3323b2b0b4b4036d6368a28530307ce";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/hsb/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/hsb/firefox-133.0b8.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "3687f58291699a0998156e17384da66cafab51834d7c5dbe8a4b6a106173b32c";
+      sha256 = "1d1bfe5e9cd7169d68a56524158c997f6399989770703c4ec3354a144cd06eee";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/hu/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/hu/firefox-133.0b8.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "96809520bad15744ac0882acadcce7b5bcf5fa0bc4b352a0d4ed2577ff625750";
+      sha256 = "d1ab62c6bfa16f0335aed9afcd049c60e4261e6157712d23f28c7fd429acf552";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/hy-AM/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/hy-AM/firefox-133.0b8.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "c8ceac8c1d97cb6526b4d5010762afe6a4259f02e7e0bb7e237f811ebdf73eab";
+      sha256 = "84dfbe728bb8413522e74b18e9e3916fb109d6eb9f8dcaa41a60e4d72647ceb9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ia/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ia/firefox-133.0b8.tar.bz2";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "114b0c25121b47a83b6614e7e1c7d4f267b38033b4d9ba1da0299cc2e64c9388";
+      sha256 = "22d412f888b5e2d4564504842140e2c4c76a7813a2c9e945f451c8b55d044d26";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/id/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/id/firefox-133.0b8.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "67aac95105b980657b01eddd19fe36febb3bbd085be505695a1addb7681d0e4c";
+      sha256 = "ad3a9727ff1f2ec058d1fd5d7d184cc66cca7be94002770c5824792e002f2098";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/is/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/is/firefox-133.0b8.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "6e712498fdab6993e70245a81a3dd34ef28743d08222637963028efff80ce076";
+      sha256 = "1c124800733f2a8feaff559c896ed6a878fb7b2b725179a7537084bf8dddd81d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/it/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/it/firefox-133.0b8.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "b17a924b15c6fa4f2b894557d596d7e9e44829fbd1aee36ad8923bbb183dd2f4";
+      sha256 = "080c34b224599cc3dfdc6f099f477d6721868361efc4691ea33066feed12b753";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ja/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ja/firefox-133.0b8.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "fba05f5aed261d17be91fd8b244decbd376d9a99d845c14d9a233a6e480cf7ec";
+      sha256 = "1c81f948c79cb14bd7178227715fdc6f31c2444858b4baa0758fcb38c09562c2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ka/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ka/firefox-133.0b8.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "7d6ec78930a4d530f4dbdb471e870c0b9ec4b908d83100edaf1eec5a4c1a69fb";
+      sha256 = "eb239fd283b01dbde21a523a5c70167954935799f8cc9b88a916c5863aa0de88";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/kab/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/kab/firefox-133.0b8.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "f819c92656b1d7a11e73ed35d5bfc443ef5af0468935dbd783788e48cb07ae40";
+      sha256 = "bd5eee461eba0e3e51d4b3de0a54a7c7ab506e442e6be6607dc1ed8a66a7477d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/kk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/kk/firefox-133.0b8.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "616dab450ca82656646018e5718a83b4689e3e51f82a10211c543e39fcbba3a4";
+      sha256 = "0bd250408be833e1328fffe63661d5815d8583ca4dfbe7671409a553b6abd0c0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/km/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/km/firefox-133.0b8.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "946d66dac62726147ffae686410a761b7187c1230a740bee61937fc5acfd3b68";
+      sha256 = "f8a83f7bc09bfecfc11e3293f79cd56bf9fd9eeaa5420ada8c62ddfb7396bd4b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/kn/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/kn/firefox-133.0b8.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "57aa68e667431152b26dce17f52d381daea3bbbd51d20d2d41c282b71506b4d0";
+      sha256 = "bc12675a2892a6005ceb53534cf8e04163ee6827d597539d87b69feed3d5c9a3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ko/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ko/firefox-133.0b8.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "8a8b38085990d15443e819ea087b1b241af99ed843351308d7cd49962e434fb5";
+      sha256 = "d5d19691c0cb7db6b09b6868774fad58a76c6a4a83314302e56eeb9b8fc4b85c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/lij/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/lij/firefox-133.0b8.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "5d88633bc0cc1badd60c32ae3ca597ecbd6f82c8ba17c363ba35504451aa0966";
+      sha256 = "3f65278745258ea06ec2f5c50d258083ffd0ff7e4591d99fd99b0268ff5b3663";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/lt/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/lt/firefox-133.0b8.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "c70d3e92bd3f9027c69589fb17996a8085bb4c74f447f0cd32610988851817ed";
+      sha256 = "5dcdeb9537e11d46ce97e099eac55003e45e1f65d6341a98a35e32f64fbc0711";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/lv/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/lv/firefox-133.0b8.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "066ac178e2e6076f9d15f731e71b0346e30b54be2d896cf00cd78eb6601083db";
+      sha256 = "2df71a4fda55e2a63a07990de060d5606b7743b6c0c3c87a3fa857c292ad2df9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/mk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/mk/firefox-133.0b8.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "31c8eff29a9ebe3b29c683533cad12aa48b3afd5ee7845f3033f70b6c0bc6241";
+      sha256 = "b32827dbb2ab1a5dd098842cc2b9194e618c195a9b28401bd2e134af981bbe93";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/mr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/mr/firefox-133.0b8.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "078da76e4f7b8764593f1701cef1f06d9e77fd607c68be7481948ee2fb4a791a";
+      sha256 = "ae3014bc96ea35b892e12f5f30cc58cfc7570b302e172752a9433ee63e05f829";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ms/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ms/firefox-133.0b8.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "94229a433c2487ac653c82b2daad6503cdf80602b4ded2fb7072c7d0a64afb3d";
+      sha256 = "3081b0f7943ad9852d892fc3bc22b05c9e9e3f0dd4dc5fc00528ce954d841b5a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/my/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/my/firefox-133.0b8.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "317294bf218a0d19f205b908a48a90fbe06cf5c0fa114e8e831d033ddb3e32b4";
+      sha256 = "76637c32e03b76627d13e08f9ded48c928683abebe372f2fd726e3078a5e6f21";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/nb-NO/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/nb-NO/firefox-133.0b8.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "64014f27b7cd516da9f76bea26a2e37729a535740b5c52e1556932fa8e357c82";
+      sha256 = "27693bfa2c0a5652bf9cfbb69ec57ab60e257cf410a17b50439eb049b4ecad25";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ne-NP/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ne-NP/firefox-133.0b8.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "d5c3cd9524e069953305c1a52b8e6a9967f0eb947baedeeff8736ef6a6ac83ca";
+      sha256 = "ef82e31c4e63d07fc9af1ef737bd9ab022b8497cf1f96b2c17d1f915b6da86f3";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/nl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/nl/firefox-133.0b8.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "a575e4899c81ac773d0a40a1a9f89af0c3ad77b8776634abed33fc9fe7511fca";
+      sha256 = "5a1fba48a150a63c17a4641702b5c54c8f0618f9fe848295c23b3ec1a6e03875";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/nn-NO/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/nn-NO/firefox-133.0b8.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "36ad31e105bf6edb37fac55bfd58e50afe32b4a705c74e5c2b6e9db27a869d54";
+      sha256 = "a836c832b11d697e8de694aee59f8259a016a98c4ff117c2f61930977037d102";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/oc/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/oc/firefox-133.0b8.tar.bz2";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "e3fb3a792cb7afc025ce3b4d19f089c80a542a9b91ea0cf8945e69a229ccfe6f";
+      sha256 = "603268db5c73c88fe145614a961f6902c700663129556de26b82a518bf43a59f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/pa-IN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/pa-IN/firefox-133.0b8.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "0c5a828f6c7d42026cf896fba8423d04e094de396bf26dde94621fcff363e975";
+      sha256 = "39c0ac0111af706cf4a94b86e0d6212381e4f5455a2673c73e67ef761621eb46";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/pl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/pl/firefox-133.0b8.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "4b122397e9ccdabccdf7f0f5ddbfc734c5675170d8e32a1059ff42da08fe11e5";
+      sha256 = "773a8da6f8991c36089fb49c6ec963eb48ce6427c542ccb8e23242fd01d461fd";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/pt-BR/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/pt-BR/firefox-133.0b8.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "076a75a158bea4023bd38e4f5a534187ba329b0ddfcf3ab0b97657bf21dccc66";
+      sha256 = "eae0b1ee36dbd2b38c662bf5d808a0c7adc6a2f52e8639525882c15e6e341ebc";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/pt-PT/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/pt-PT/firefox-133.0b8.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "6c254118ee767d71a0203487512ab2411dacea0903074def934581c92d5b5fb3";
+      sha256 = "646131ae73bd27e89639fa84711c18b07c042d6babb44c69c6ea9e470d4a5719";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/rm/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/rm/firefox-133.0b8.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "313917e95e615d934308b127f56a35a69bb516a5e4d6ef5f63fe4a2f7a5fcf2a";
+      sha256 = "aeae599e38648745fedf6ab5ad0a62f221dca7830ff7eca8937594880a834567";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ro/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ro/firefox-133.0b8.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "8ad52f9cd80a2bb1df257f7a3b5c09ebc6abff52eaa5d504a9a45819e2329a85";
+      sha256 = "82a88b37fc16b259e517943a9d1cb1e46ae5d46f805d197838471dd68b4e3536";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ru/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ru/firefox-133.0b8.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "ad91ca54f0b7cde1de770bb57078ba8d891300ea5554aac6e7b1e8fbd750e097";
+      sha256 = "fc38b498d9368f0f09420752f132c8af5f377a631e337df8b8c14cb5a6190372";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sat/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sat/firefox-133.0b8.tar.bz2";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "f8e310b7fde9ba123fdf478038dd9597979dc710491a1fe4316a0759b756e5e6";
+      sha256 = "68599656d3fd73e36a7934f417dfb2a203cf3913d3444f209093872f187a4d29";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sc/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sc/firefox-133.0b8.tar.bz2";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "15b761a6fbb95c47ba6fe2d7bb1d2cedfd522ce43645f070e1403ba6fef74e08";
+      sha256 = "c58242b5823a45ebe83c6fba4dd96d5535e31962592beddb52440ad6f6da13f8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sco/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sco/firefox-133.0b8.tar.bz2";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "bb56b3741ddcfd7d1d3751a364985cd94a59b4b26f18c4502a57687cc269ae1a";
+      sha256 = "649752c6f27b87f83d4059a1059849d72a383b4ebdd77f211a0467c616d3bca6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/si/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/si/firefox-133.0b8.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "4f6011912dd99fbc23e3d764874c1e6e532957c561e79b30252f6dfcccd400f3";
+      sha256 = "5b020e986bd33c9933a50d180cdb14c756df8d031ec5d9a2b5d4e9282597eddc";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sk/firefox-133.0b8.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "82af3e4d39dfa2f5c8f399af21c0f167941a46bd7ad4ca512c652909b45d034a";
+      sha256 = "e50c8df942caa02b6ed364cf96479680c68e21905f6f64c909730c8e97c00f71";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/skr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/skr/firefox-133.0b8.tar.bz2";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "3fd67475eb317ea3f83c0787cac862d8b8725aedfd3f6dc8d0274f368dd1a36a";
+      sha256 = "1ed7b0087f2f5eba3d79e3ddd8ab8f7ebc9a8a740e2aacb2412dacaaabe742e0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sl/firefox-133.0b8.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "5c8991a89e795de0d8c5c6b2a08e1029d7ddbfd25045951b33a0b04223a41bad";
+      sha256 = "78d0a6d0bdfa2e08a09596b3eb06a704c232de9f963f436f3e23f8e175e65f2d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/son/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/son/firefox-133.0b8.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "d9a96931cfeb04cc23bc03954c69934d21bf4c5a5810c94ac961a6088e39054e";
+      sha256 = "7a83254a675697f6d0e784def1bd6a06d145c0fd348ac0ba1e5f25aa6c53c414";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sq/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sq/firefox-133.0b8.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "8d27d21903f512004900cdc7198de4991f22218ce948d5242cda649cc30ccf68";
+      sha256 = "2e391ad6149b492a1b2c59fff7875dff4c193726cf2bbde2f328809e25e0a3ee";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sr/firefox-133.0b8.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "b78db319c021661d41824f2267ae462695745e19345364495c40827e0a5247ca";
+      sha256 = "54e4eeab54f97985c8a0e5f906caf98e4d90d011ea6677afb3648e0eb384c0d7";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/sv-SE/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/sv-SE/firefox-133.0b8.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "1215e48cacd11570a2f3a8914328a472c6167d7810f94953699e5c6f44d2bac3";
+      sha256 = "73e28e192a5a5c4b44846c78a7a957285b3b1c3f6983c5358ac44c5d95aa7050";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/szl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/szl/firefox-133.0b8.tar.bz2";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "2828965807f5b8ec7718cc58eb9ef38452acd6018a89987fb1e07faca47c1c9a";
+      sha256 = "61bd23c6ddb3e9d070f6f365b97061ed7e819de3786ee59b3067aecea12fc775";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ta/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ta/firefox-133.0b8.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "ea30035871e66630a9057c54ca67fa49b94f0c75772a4fc2f1aad486481ed385";
+      sha256 = "bd7044a5b741fdc5a5a05cfd2e0cae5eaba8bd6dc3836b017a2b3cab8d1b57d0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/te/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/te/firefox-133.0b8.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "e878689ad558db568f50baf0803978f2c6fde36fa8020cdcd7706b2f223d4e05";
+      sha256 = "0d0b86d1868ca2ee1949fb74289c1905b5d36a4c173eeaf63d8b7b17d2b80a3a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/tg/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/tg/firefox-133.0b8.tar.bz2";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "4611925af4e593b82f4fbd7517bcb48ba3757093c819af3c5c5b69e0b45672bc";
+      sha256 = "2e6d09c0735b7d7be3d09db3d61558ae8c1eb466c1619a2f78a46ff3d85ce4aa";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/th/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/th/firefox-133.0b8.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "fb6240f394ff58a04557117ed281d28c28abcbb7a37223281e42cba3aba58a8e";
+      sha256 = "a690afd44c76e7ee3edc1b210a06987d95419cbcf4cd5e181bf2e36d7f28f691";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/tl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/tl/firefox-133.0b8.tar.bz2";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "e6233f5f26b5b22aec20cab3c0fa434ca8cdbd301c671650e8a4385f2785517d";
+      sha256 = "4b570de26fadf51d8a5d4d63c6a26fc8d88bd2b11ed83156bb38ac8657851605";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/tr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/tr/firefox-133.0b8.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "de2e4b9ebbec7428044df32206338318a77625c70bef63b86a87df7880f899e9";
+      sha256 = "59a89ccf0a4e8c766941517ea53ddae72ba54316362eda6b4366bdc003d097be";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/trs/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/trs/firefox-133.0b8.tar.bz2";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "e23e749741ae2afdf3cbe580221753c90a5dc115327f1dc1b17a840cd05b93d2";
+      sha256 = "c8a4babe7ffc819dc010886c502753499d5aff0e8d774553fca7fb060bb5ea29";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/uk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/uk/firefox-133.0b8.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "7641ff9a44fed05133ec2a7876f7a70b7fc701efb98a99c9099f0263cf100701";
+      sha256 = "06ffbd480b68a7c189bcaa48dcdbc3cc17f5fa2a539f7b531c39e4c7c92cb4c8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/ur/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/ur/firefox-133.0b8.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "76b84dea317b8d096626636e4317df7a0de33f045824494dc1076fbf9a11c3ce";
+      sha256 = "7a3999d59ecd0f7175cd33968393ba25305bbc57f9944f150b51b5d9b08c664a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/uz/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/uz/firefox-133.0b8.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "ea3bbd715f93ac09524258ef039f97b67ae04163f9ba490217e3448a50ea69db";
+      sha256 = "6c9904933972f0d1368686bfe6bc27b0696eb3252a280796fd0050e08c895c4a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/vi/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/vi/firefox-133.0b8.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "d26f876dc7458fec133133cb4bc25350f96a0a7b4b6ffcfe26483fa62c03985f";
+      sha256 = "5920b46aeb08b51e10b4c6a3778cdf8211c490e4dda4ef75cfa7eeeae0a87179";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/xh/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/xh/firefox-133.0b8.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "69e8a971f8925945c0323320f45a843d98d7ab73b80f9428f47e83626651b6ef";
+      sha256 = "ed5c4f2b07fd463adac3503e1eb8cd52be0c059f5df1fde2577b64bd3914c268";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/zh-CN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/zh-CN/firefox-133.0b8.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "1eaa3adc05330db6849d01314a7bb8afea8dd69b7ad1dde5c0b373d84341eeb3";
+      sha256 = "5eec9b8d025d893d48034368b4e6a7ea486ee6bd8cc399c9c2180cf4db1ca9a5";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-x86_64/zh-TW/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-x86_64/zh-TW/firefox-133.0b8.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "22d501328e4728fdd2e8e22c44b164ea3435b5905f57adfcaa97843abf3d1d2b";
+      sha256 = "e8622c0cb7a411dfb6f0cf95e57bb950c1b48238fcb8671c870d63c148ba50e5";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ach/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ach/firefox-133.0b8.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha256 = "5235e26e6100a1216b7e814f4885cb70f18544926cd5717bd10ce0f921a5dfa7";
+      sha256 = "cacffa258566be8b183401360647e9864dbc97582bd706fec3974937cd81b4d5";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/af/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/af/firefox-133.0b8.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "ecd5f7edcf44f0bc6c8f9cb2e959d64652477c0a91138186a47d049090333967";
+      sha256 = "d752441accc5d67eaa21cf6aa9f2c6915d9d903da40fa2c79e6efc4ed24cc05f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/an/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/an/firefox-133.0b8.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha256 = "62080977a6f277a02982a1ca4f95226539d896cbcab49be5ada9419fbb35c2a7";
+      sha256 = "dab876ea8c881ae89974e62362848dafd79127812ae5896712f4aea9069e62ab";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ar/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ar/firefox-133.0b8.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "d159f1146a116f128fd93468f9a52b264bb97c8f98cd615b4c22fd0f4bb54369";
+      sha256 = "8c52646a53c95feda1ffa594158404e53adf147984e27e97f0828f91c0ac1816";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ast/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ast/firefox-133.0b8.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "c7786d6134922c00a7add9d55b36aa277f791c57e7ae1370a57ad2293c279a58";
+      sha256 = "d42b8bf40abd4afa4c0b1f238dd688ff8b287b246ce1a26ff33da0aa6b86d96d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/az/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/az/firefox-133.0b8.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha256 = "37a7f70e459ce17ba506dcf57a2d0a918b1d34f6d65d71a65cacdded1d36cbec";
+      sha256 = "b315ac85b4c41fa805200d4edd6fd13ede8c5594be87b9d01dbc07251e94d1a5";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/be/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/be/firefox-133.0b8.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "f35bfd4c67e2e16241bf5d18058d01da003b6db98ef20a5c5ff80866dee2a3a5";
+      sha256 = "e341c66586fefc46e3bccd58ee47b523e567053184fce73f75d5bfbd4bcec3a8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/bg/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/bg/firefox-133.0b8.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "6e591047810cdeb9fb455146a6d7fc40e2bc07be8ba80b9000956c958bc4590a";
+      sha256 = "847ed924235ed3e982ca0607c127a9555512decdbd0fc675132e56c050307867";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/bn/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/bn/firefox-133.0b8.tar.bz2";
       locale = "bn";
       arch = "linux-i686";
-      sha256 = "94018749fd939955bda8911d44ebfa1336e1ed6b0deb78cfcf51c978ca21c586";
+      sha256 = "0db47b120debcd621c0fed133ede41f03463a5a90ae7efc2b810e5738de6c295";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/br/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/br/firefox-133.0b8.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "dc9a5b38938dc4ee51a1774b57ea9b8ed178908d5c792b5c8d6072f964a8ce2b";
+      sha256 = "73d67e0b78fca65855a25e71821052217f4f6e88b0b23c0426dfb5c225d770c0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/bs/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/bs/firefox-133.0b8.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha256 = "4dfecd9c6b843636df4a952769d30779ca167968c204556ca21be822f2c6488b";
+      sha256 = "5d0f24650ea4d44c939a021543ef0b0d81ac052dd68f5e6505913d10b998e177";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ca-valencia/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ca-valencia/firefox-133.0b8.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha256 = "d95465f69ff0a31c5c5fab725a0c8bfc9564a896993f5eaef9f1a46badef9d16";
+      sha256 = "495b69707af9ee86f38c7dd8d4fd761ba71b697c3049b446f7bee0af7f30f94a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ca/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ca/firefox-133.0b8.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "f60d2f04ef97c94604a38c9065fbc4d7762a0e97cb7a951963d977f599574fb4";
+      sha256 = "1391d37f8e9fc35fd6f7cd5390924139fab674e2d3866709c5d6ed349f23de69";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/cak/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/cak/firefox-133.0b8.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "8fc8cee299c1eb3a7bff416cb749eca7a26840d7b4934f31bc36cf6b9ac0a40e";
+      sha256 = "5fbb9a189f98c8c5b947f6cd797fc239fb09050b2328e276b04c4f9d457dba43";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/cs/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/cs/firefox-133.0b8.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "6a1adadeb5516c35fe30874c3805f31276aae3638213a3b14a491e2b091aacef";
+      sha256 = "aebb9cc84c62bb94494966a4ffcb838df1991d37674bb82dd9f1b77d016a1618";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/cy/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/cy/firefox-133.0b8.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "9eb63eded5bdb7199b26bc621fca862df9aa7aab1886b79e1c1d3e230742976e";
+      sha256 = "1ba520ca7df4c636054b7e2d480abe82be85d981ae4613244edd8ec89ef2e886";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/da/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/da/firefox-133.0b8.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "e4e33e4319a9072892ef395aaf6c1175223e802bfc1f7dc474ad1ef9f91c5883";
+      sha256 = "8b8c06da424201edc6cdcd26a72de5a12b9df9ca2b58d4ddf2eeb2d8be32df20";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/de/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/de/firefox-133.0b8.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "ec69257df5cfe9a37c3a69726f2281a3d0e6a9a85a501f19e46535eae80a5e2d";
+      sha256 = "85f5a21312059d2957a83885d03d55bde39de949473f87ff55d59f49ea84ba63";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/dsb/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/dsb/firefox-133.0b8.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "e7244987df4e971dedd31de64586863f5d2888382d3da68d1386b406f2405200";
+      sha256 = "e812b61dffcf089aa67a7c67ba0be604d84e35498f1a556bf801648fa1c491f0";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/el/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/el/firefox-133.0b8.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "5b3c989407a6ed42f095cf8b5656aa2a49dca17adb117458828424812881183d";
+      sha256 = "09f057d5d21d9941b1e154a5a02d940807d5762dbfb38cba905fedb0ca746f9b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/en-CA/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/en-CA/firefox-133.0b8.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "2377969cb6f7e2f169932c7f20581bcd1bf740db9f1e2f464896666a3fc38987";
+      sha256 = "e01409b221677bfaaa9e344de09502da59704040d4da2018c420ff4f0ca49202";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/en-GB/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/en-GB/firefox-133.0b8.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "039ceea2c9ebc264d01bfefed9bf8fbc16434698d5c4d4cfe457794d92a92a1f";
+      sha256 = "b472ba324bee3035a21b6e1ec9ec7d73a9b3fb98edffd7d1b45e143f8dbd7eef";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/en-US/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/en-US/firefox-133.0b8.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "32ce9d0bbb2080ce8afa73ae5d1bf166105b6dfe8bf26ccce3721d42815f0581";
+      sha256 = "49f0fa5f7c2b6d1142d44694e1da7185f8dee224a0573f999e685a4a3af34887";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/eo/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/eo/firefox-133.0b8.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha256 = "90a50460c92718c62a0c0f0c3e58348ef5cb4757db8fd05aca4c251bf23ab3d7";
+      sha256 = "702f2f51594881afc53659e3df7de793867ba620126f59cec5d31fa865c6ad84";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/es-AR/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/es-AR/firefox-133.0b8.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "4ae7d1644197612b266b8844e27c6ea7b5e3df079e0ef1b44f8b885b93e1f18f";
+      sha256 = "e1f7045ebf16204012e7d4766203a7a2d44dcc8ea058a4a6c09d29a062b0f9db";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/es-CL/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/es-CL/firefox-133.0b8.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha256 = "e547ecb14f8bd32c91f4025022029bb79af4b065e71c234940306949b5c5e462";
+      sha256 = "7288e93e18cadfcac4f608d6950a1c1d60d49ecfb09a41b34957980f1597873b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/es-ES/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/es-ES/firefox-133.0b8.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "e5a6d7dc34190992814995a0b57b4d9188c3ed6c8746a045750a56bd079713e2";
+      sha256 = "c19565225c5b5d328cef6d3c0396dab9fb749e1c8457c141781f5617fa1dea0f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/es-MX/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/es-MX/firefox-133.0b8.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "53ad3eaa0f7b969350ae43c023586d42fb18044926bde5c1f5d8337c8d83f7f6";
+      sha256 = "05fe99db46cee1bf944ac400ee289454d6c386dd324004a281a2dccf1b556a69";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/et/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/et/firefox-133.0b8.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "c647317e95f41ea684e38d3aace7055d920f3b119a82759b335012446f1b5724";
+      sha256 = "4226b15b9a95172906655d132147d6efc4f3305befaaa5888a4e6d1c60377ef1";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/eu/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/eu/firefox-133.0b8.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "873e4d999c8a96c8aafcbffea4c18cfce5166c395309ccbeec638ea26a80dfa2";
+      sha256 = "c75844d77a5b814dd599aba7a7c254425721e40dfab5c57c5c45b9d9e1e9deb9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/fa/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/fa/firefox-133.0b8.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "fa443519be951c02b12dd2cf8a5c163deb8408ce3142d499484078d8f7040f9d";
+      sha256 = "afc60f363b63423ccc2dfc9b6e9a6ebbd6c8e7177dca4a65ced8ff35de60b9b2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ff/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ff/firefox-133.0b8.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha256 = "dd025f7616a71ff7fc71162acbfef86ae1a6905c039ec2749c7742982dc89a4a";
+      sha256 = "ba92d62175d0e2a52150d8b7f0fd9402b88cfbf3ab33f775436a27b4dcef27d4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/fi/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/fi/firefox-133.0b8.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "bed429db1a03783615ddcd1ecd1383f3f4c52e1295bc7cff0af450718d079db7";
+      sha256 = "f3bd1ad121fc6e919095bb5af0a59fd86ded78d212ee17de13c0f46a464508af";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/fr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/fr/firefox-133.0b8.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "7d577bd3cad1e960424aceffcea266d1e0f26757e5942dcb473a1657c3290ba0";
+      sha256 = "107800b0eaef54d4d298a514065062e4ad53f08f7f3e9e31f38ea600759ac784";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/fur/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/fur/firefox-133.0b8.tar.bz2";
       locale = "fur";
       arch = "linux-i686";
-      sha256 = "5fa36efcefbb0626419b9a8beae643ef1e6f0c386a2f507e72247c565e1e8998";
+      sha256 = "7add76577f0e52a61ab5ab64fd8029974f2bc65dcf9da47f55a44a1e8ab6e2aa";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/fy-NL/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/fy-NL/firefox-133.0b8.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "02997236f0488ce1b9fa1ec40648154bda3c445c0130d7a08982abc25ea2ebf1";
+      sha256 = "4fb255c25ed7fc78901e2e2394c41cbd20500c4f9f5bf6fbbbddc47f3d5a0852";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ga-IE/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ga-IE/firefox-133.0b8.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "41bbc0b9583e97acb6c52751974e602345e1ed593673574a9c6d6ae4fc185990";
+      sha256 = "c601f07e7b8185727b72e86f6946164f200379152b85ad63e8b11c77165172fd";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/gd/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/gd/firefox-133.0b8.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "a6831f8632128c1b2d02935f63000b1bf7d0e88b6bea0b2d814a8e8774aa24fe";
+      sha256 = "f03cc778b36ac3ea54e231519bff75a534c4754d346f8ff01b573c95ee07aa70";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/gl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/gl/firefox-133.0b8.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "54b7785440073d33262667bfa6c2867a8f623741274dc55ac70b3053ff17032b";
+      sha256 = "8a634ba80d901f9d08dc704e6690259f40f452330d0a7035c3b93c9ba5471479";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/gn/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/gn/firefox-133.0b8.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha256 = "e2542e3c1d1fa72bfaa601bc6db5c327cf3d992efeb0d40dda79c8c2a91e57e0";
+      sha256 = "e0366f7e33499239ad0fa7b082b0e4377818737e921560a3d259f32d5ffb6799";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/gu-IN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/gu-IN/firefox-133.0b8.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha256 = "e67053a7ab1a8549de586a38271239188aa77572514945781d34d3c56b61259d";
+      sha256 = "f1304ec7573d9ed3574e0fb74e726935679d53d0f1af4cd06b0925a80de111c8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/he/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/he/firefox-133.0b8.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "a0d06ad4015f912dbf8f12b97a7193ffbba48afe63b53bf24242f4eec44b21ad";
+      sha256 = "80d7def1a0d54c4f1273a56440357b44fe6ff7782214dbc31320f0e9b0e97eca";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/hi-IN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/hi-IN/firefox-133.0b8.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha256 = "74d9298bf2219c3fd8e9ee0783b90d2fdeec7dc11ef48d7dd388a20b9e99079b";
+      sha256 = "72a67168bde0dc17c0d4ee8a57d411d023e3e90b128d44a355f956024046f08e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/hr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/hr/firefox-133.0b8.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "067f27467dced6d01362b396802cd33dd9c80d45c849a579b49f3c5c07ebd182";
+      sha256 = "ae8d4aa89a064d555e45c5f17579aee125b0347241d7b338da7a6b1189853715";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/hsb/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/hsb/firefox-133.0b8.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "46581a547587e8469d171192d7f45c029c6868addc0df73ae52ce86eec5b555d";
+      sha256 = "cd9b5a928ae305bacbf31501f83608777ec81159ff1e86bb3af54cd0071bdf2d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/hu/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/hu/firefox-133.0b8.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "7401a0dd3ea993a1b35252e383258b03ea3b66bb5f8760b06556b1141598f740";
+      sha256 = "7c848322587e44c65413cb3e383e1aad01c5e369b0a7f5fff5ff799acc4adcce";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/hy-AM/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/hy-AM/firefox-133.0b8.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "2aa425086ff2ceefca72afb084992225b33383492379e91b85441c33140f34d0";
+      sha256 = "13481cadd4f2634e86350e87f3454f9bc3ad384189310d09a04e08b9f3a0d8a8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ia/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ia/firefox-133.0b8.tar.bz2";
       locale = "ia";
       arch = "linux-i686";
-      sha256 = "0aa4009346092ad02ec4242f5748c087ca3a1f0f49c753101b70a03ec8e07a42";
+      sha256 = "a309eb43786826e5052d5354dc4e0a2e5bf8fc749795e6c0e05028916a6c8378";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/id/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/id/firefox-133.0b8.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "be998daeebbf20dbd12976f33c75edd7dd1db838c439ae16120ad96e887f5e7c";
+      sha256 = "ed67070eac5db0de549cf71363968c83f8aeb3e4e10942b22fa0f5bed7462db6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/is/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/is/firefox-133.0b8.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "89c5a3329217c033b12a706b1dfd239a31b9b6c25bcc44fc250cde6cae9a7a5e";
+      sha256 = "5170d2d52b836733332c6ed7f45976ff636864e3e40cf9d0199e6f8286a6a3c4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/it/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/it/firefox-133.0b8.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "b2eb6281f75c734ff2d8190bbefe360e239a384161fbd61eb61dca837be6df3c";
+      sha256 = "750e0fea4e43ad465657a70da0eb3edb7c2425dc9c4c8cc5f9b5ea766633cb57";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ja/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ja/firefox-133.0b8.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "cfb7a0c45fc51a75c888f27c119e841e4afbf59a68af79ed81fd054a8fab3292";
+      sha256 = "dacec9604eb5118c489c59aa7b90894e3b04c522653eb2039b2c9baac2cd6bcb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ka/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ka/firefox-133.0b8.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "134cc6680cd261624677b68c41330e7283cbf940e3c5cadc89cce10fcbcff4f8";
+      sha256 = "a411b1b1c51c3c76560a1edb9ef7a6d1d2a341ca3a1d534e422be9d6899b1640";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/kab/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/kab/firefox-133.0b8.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "e9eef562d65a06f595cf620b96fd796c76cde9c9ebafe017bac7ee01abb09d85";
+      sha256 = "b701db6673af51e75f799fb418f70dead0d1b7f0fa5e85fccb61f0f9fba2c30b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/kk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/kk/firefox-133.0b8.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "844b7b7c2737bf8ab1beface6fb3ab66bb9447d90c7e284c0db5977f193ca608";
+      sha256 = "ca819ad3a004c06ad0da6553b910a27831748734c9d5a385b3df86c0f59ba33e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/km/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/km/firefox-133.0b8.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha256 = "3153a0d951761133902853591b8dc324f51b7937afef7f876d42cef9819de7e5";
+      sha256 = "8b605d78901a2c0ef492b06f712dd926b53bf7909af6c6f415e2b8c87b6892f8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/kn/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/kn/firefox-133.0b8.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha256 = "3b15251296773062dd58666feb4e4d1d069069035f7f29d0c30d89a8aa8ede52";
+      sha256 = "7562d3bbe8c5107cf0419a2ddee8c0ec81b1a1a11ba71eaeb0210273d979e477";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ko/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ko/firefox-133.0b8.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "26d3ec847cb4f4a63dc65e5f85b71a83c0000b3a2245242aeb0c85717f638c05";
+      sha256 = "6567ca95dbd158bc9cb50f2c3a845cb9ad9ad34ca31e1a18f86b16b8777441ba";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/lij/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/lij/firefox-133.0b8.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha256 = "821cebf1615b8d6ccc886f1ba6f71b7c96d1f905f25656c06202aa9823b9fd7c";
+      sha256 = "c0c0404c8223da96f3822ef70b397f5566046893de54aafefa03e36023bf7cd8";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/lt/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/lt/firefox-133.0b8.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "67f446c2dc13ab0f5e807c359f58b6629237b84b270119e1a07b4783c0f32f8a";
+      sha256 = "f0b2b7051701e1b135d0cd2329862317b5bf6a734cad1b8e21a1250606e77874";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/lv/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/lv/firefox-133.0b8.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "3610f2928483acf76391b76d6daa7163dd2f67fafc9f52fd24741cb9fceb6c27";
+      sha256 = "64f3bda9469b970c76fdbef663191bd6433adbdef5ebe02a2eab40a59a67408e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/mk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/mk/firefox-133.0b8.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha256 = "59952564993c98da66d5b88672fd9c40911601cb7845d64587f88636ac724310";
+      sha256 = "f08b3f676cc77356eca3ea73c751b8d3a462570d29378d734d7ce10fb3bbf2d2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/mr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/mr/firefox-133.0b8.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha256 = "a28a7e3bc05f3053d35a2f7ec1e6f6e9a23b09039d129986fdda4f8e827b85ec";
+      sha256 = "e504159829e58c424db423b7e05bac75568fb6360e43f9cfc8577af6648d3d39";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ms/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ms/firefox-133.0b8.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "7ffaa99af8244ab466607bccefded8b0e6e714fd40243160a9c4bc8778faa1bc";
+      sha256 = "7ef9e44b776ed1e842723b19cd32338db3d46a15e524c40d5b21d447d1efb35b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/my/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/my/firefox-133.0b8.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha256 = "c709c5f9dc3626a3bc9bc68d833ee1c4f1d31fe316f5b764d40f73540e0a38f6";
+      sha256 = "4f08d3e43e022de5a2b4df827d8beabce7176bf92dd23b02417e29c93aabbcad";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/nb-NO/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/nb-NO/firefox-133.0b8.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "a97b29ebe0a76915cc4faedea6c448300ab8c7e8767c9f3244f1b339c8ebed5b";
+      sha256 = "5f0a8949a71df4c006bbc26499520c19f1fa56bbdc7d68e89ec9e6903191af22";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ne-NP/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ne-NP/firefox-133.0b8.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha256 = "3214b27b65fbd84ebb8f409a6d05e2afe76f838432e4c35865ff3bd3fbc5b5b7";
+      sha256 = "97fc747466406b3f0722d63f9a2a3265b5e07bd6f03a4653e89d11fb6ed46795";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/nl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/nl/firefox-133.0b8.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "fe1de7ebf13cf5fd0d9460a331d66d490b00fca1c1f5f36877297f65b34acb9a";
+      sha256 = "2200b5faf601d1a8e2583395dc3b16f1b12982a199d974f1c501bf4b5958f103";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/nn-NO/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/nn-NO/firefox-133.0b8.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "131754185d4b0bdbdd8e5456ae54051a7e974fe65c92e5e68cebbc09ad77c3cf";
+      sha256 = "82f450d9e3acf91f4f8e03855fe03c8c8d933413421028e7f15e85221f58c6b4";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/oc/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/oc/firefox-133.0b8.tar.bz2";
       locale = "oc";
       arch = "linux-i686";
-      sha256 = "a83510b6064cada58cb3e69faa54081f63e118cc6a3ee82fae6b85041f4e9d7c";
+      sha256 = "7b107da3d83dd3119f1605770ebe7d447a270ff1c3365a78a29429eb0371b73e";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/pa-IN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/pa-IN/firefox-133.0b8.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "7ff6673e6851a9c7885803d4410534fbef1e383b24f5675dc0cd4536278bd6a8";
+      sha256 = "05728034ecfb7a4a10df14829f81c296b28e93a8932ce94beea6cf508413dcda";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/pl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/pl/firefox-133.0b8.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "21958228263df676dd210810523848a25875f45897b2c777a23c0b41e57aceb9";
+      sha256 = "a2501022b6eb8420d0af753cf3ba45c8dbafb3121dd6191fe3fc6cf1253d84ab";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/pt-BR/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/pt-BR/firefox-133.0b8.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "e5b6e65b2e94fd4c083405ff9402d8b8121578e429403413969e973217d8edec";
+      sha256 = "15e5debd5d1c98d9ac111bd7f8c1c8f2650cd5e19f68ab458480582fff3e484b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/pt-PT/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/pt-PT/firefox-133.0b8.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "bce05639655230d8fddae84489f89505517dcdf7d2270635de952f02a1dfb0f8";
+      sha256 = "397219beed1050a20cce3bae75a1d01c6808e6eedc5faa1844a167b2cde8030a";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/rm/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/rm/firefox-133.0b8.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "fad7e57b866dd5484a3c2987cfa7092d3b1505b9ff1bbe8b4abae01cb2862893";
+      sha256 = "7a8924093013da62c6202903c51101c7373ffc40b8a5c660345bafbb32463baf";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ro/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ro/firefox-133.0b8.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "91680a58a8178c48f22ca36a7d86bb09bed0ae26b223b8d3ee4b1401aae56f29";
+      sha256 = "f11a98bdc4435ebdcffab857bac0f4616db62dcad1cd05850a6cf811a9e9d0a2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ru/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ru/firefox-133.0b8.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "9071420c5ad59bbf55c86c6b399d664547cc3f0e061985ddafc084c7ecb20996";
+      sha256 = "d1e6172ea1e1183623f645c96bcd89baa9668f8ee4eaa5171e549f8450e06ada";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sat/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sat/firefox-133.0b8.tar.bz2";
       locale = "sat";
       arch = "linux-i686";
-      sha256 = "ebdb74ac24cd8844efcdb33eaecf2e3e6638708e87c720c81b7f2c5e968c068a";
+      sha256 = "b6d0288b9bbeca7713d62ae6d5ef0f5bcaa388aa63492b32bed61515bf11983c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sc/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sc/firefox-133.0b8.tar.bz2";
       locale = "sc";
       arch = "linux-i686";
-      sha256 = "caa20cc0c17491356bb4e1a5bbaa00278145773ede483f8aafdc42be39afd438";
+      sha256 = "ecbcff615b975801af3ae66f25a349aca74f09219c32cd058400afb85da613c9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sco/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sco/firefox-133.0b8.tar.bz2";
       locale = "sco";
       arch = "linux-i686";
-      sha256 = "09c69b7988f004b8a8ead03ecc784d11a3360d73dad12360692252660472f3b5";
+      sha256 = "32cfa459e5cddb730c6904651af29ea6dfede173082ee7cba249d6235bb7aaea";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/si/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/si/firefox-133.0b8.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "c087b6c581e769ae4d66761ff8826fb329d7f0bf6420b73368d2ceb538bf3d9f";
+      sha256 = "30e04987722e4d6c7c0a8133585bd5468bbe3cc8b91e2ee25e45c8b03515b5de";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sk/firefox-133.0b8.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "1b1226826371a1ebe2fcff4b8c874f0e0bbc854f8a3d6ea38aff82ff859b5eb9";
+      sha256 = "d9f532482dbe73248e9f73677ab06e5d6f1cd7437c93bab79994c283780cb094";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/skr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/skr/firefox-133.0b8.tar.bz2";
       locale = "skr";
       arch = "linux-i686";
-      sha256 = "3a40bee963b81c94eac34b0da4163751f04dd97f9e18e22a408ea2e055c34a46";
+      sha256 = "02db39c9757ad75800c7df2ab78bd19e4508bbd9c0b993c2c46f9a586ddec07d";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sl/firefox-133.0b8.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "7b34537382118ab1fd811d81a7ffb2a7292d447d3e5c922412676ddcca2c94dc";
+      sha256 = "49667118bd0d55bfebaa640ed42ecb294df6190ee494388a77668294963a5bf6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/son/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/son/firefox-133.0b8.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha256 = "fa1660e07117c736a2d7c4249b3b34da98c70061dafcb7971ebaddf88c8fff18";
+      sha256 = "6dd9d61992fff87dff22e3f9779a9fbf6eaa269541894703f89427788f948603";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sq/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sq/firefox-133.0b8.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "e4fb5bfb39bac51113b585daca8d60734a551252d7ae1196fb96023b2ba57c72";
+      sha256 = "7f171a17220ea6e307f39b7f3547ef1cfe9161703f55f464078f54c128daabd5";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sr/firefox-133.0b8.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "62594ac892147e1a21bd7bb7b0d8609e779f18fab6c45cf9910b79bc6a7eae03";
+      sha256 = "cfd035912f8388fef4879cd5b0072efb8cd535ad201f7acc7da98a1e5c5829de";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/sv-SE/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/sv-SE/firefox-133.0b8.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "dd1e6823bfbd0063912258e0da87df33d770fef2847643fda0a9b806d196e049";
+      sha256 = "6d98aa9ffba51dcdb6c4e1ec2eaa3290c36136cb56c5e3315f5f6b8c2acb59c6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/szl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/szl/firefox-133.0b8.tar.bz2";
       locale = "szl";
       arch = "linux-i686";
-      sha256 = "28329d3165c3a0f629b71450df71ef264d0b962e0a19969c7fb1dce35c88b290";
+      sha256 = "f2d41d2eb6724421c32778934796ccd04cf8a9ca840a92f61350656f30131207";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ta/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ta/firefox-133.0b8.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha256 = "8ab0bd1542f5484edeb1c8d4290a33ccbac6702bf732e9a57e34e28218605f7f";
+      sha256 = "e3199f48dde6fbf001b34df9d12bc7b9e7b13fca28dfdeba520ea826082c88eb";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/te/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/te/firefox-133.0b8.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha256 = "6e73c1550ea59e9177b13daefc84f9cd024c285865aba024af84ccea87e7ed30";
+      sha256 = "20e8cd960202607d6a4a8c0883ed8c566fc8e1c4a2e6b878db18e47fb5468d37";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/tg/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/tg/firefox-133.0b8.tar.bz2";
       locale = "tg";
       arch = "linux-i686";
-      sha256 = "956a5816c8d32a9d513fb36889f1910c2d2e61b2e19ef4244572d993bd768611";
+      sha256 = "b81dba39aa6ffa08de506b5ba17dbe9ff67e60fca2210170ae5eac2f0d4f4bd6";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/th/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/th/firefox-133.0b8.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "685abae351da387a88ab5810c63fc7aba98f2c6329ef278e14666c1528be2554";
+      sha256 = "268985beafbfef3f9f7ca750e3f6e9fbded20a5816a4a42355b50a587ab6f2d9";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/tl/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/tl/firefox-133.0b8.tar.bz2";
       locale = "tl";
       arch = "linux-i686";
-      sha256 = "596044bebf8631c25f0025ed4b48a3ace63e854a6c35f7e5703780c5df2d814b";
+      sha256 = "1cf4ab9204555ed686277d28fe5f547fd2c41e69e247432863bcb0e9bdcf2c7b";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/tr/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/tr/firefox-133.0b8.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "a8de705710efc4bba5cd91dccb82d609cb05c218225cd93149c945a1c514d4ef";
+      sha256 = "873ffba84ae7a72b5017987c9ea8fb98669133040848c96d3605fdef866e9d27";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/trs/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/trs/firefox-133.0b8.tar.bz2";
       locale = "trs";
       arch = "linux-i686";
-      sha256 = "2c147a19c1c09ae9ff74f885ba2e37808303d9ad78bc5f20354fcad59d345f42";
+      sha256 = "3e5310d288b51b56af73fabd7ca58fbc409b4ca89d909880706e763e91ae5f5c";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/uk/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/uk/firefox-133.0b8.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "a408f1aff785082a163590575999837aa6ccaf681893266c2a3d497a32a50e8c";
+      sha256 = "b46a60d4d12ff974d2926238b0e905099bffac94025fee9f008ac0899f2e1260";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/ur/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/ur/firefox-133.0b8.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha256 = "91ccc6797e9db30917880159356d4a79edf966ad55b000bddfaa73d46afab7ba";
+      sha256 = "000cad78a7c4b792e8053005312920cdbf5927c3665d33db34b50fcc70cd299f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/uz/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/uz/firefox-133.0b8.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "58c625b07d58c5d10ac4d445d0f2c7f04ddddbd52089ad276ee831d8af1982df";
+      sha256 = "83d83066301dfa58d35284b78a7bf6c4c74e7e4aa36c16f99197bc5eec8e7410";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/vi/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/vi/firefox-133.0b8.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "eddc3be87d3e8f496dbdc1cc722f60d61daf32bdefa13ae3988309e672e9f2ff";
+      sha256 = "534e3c0f4ec47dedc8d0954b2f332fc6311daa2eb77071ab9623b3a519b967db";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/xh/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/xh/firefox-133.0b8.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha256 = "2e78558a4e9861230f145896f3f1d5ea36aa5dcfca8f95dc671f992510f8a062";
+      sha256 = "2160dedab09fd487d27db601a67e510bbfc51e5de4345a6352b48a11033b188f";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/zh-CN/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/zh-CN/firefox-133.0b8.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "c4746b06cf2ebdba66d84c4a2e0cd62ff41cb5320f91542c98a315a1c0800492";
+      sha256 = "010489d88e3aaccf369fa54e272cda8ab1813b666f1572c94b3d42d7561cc4b2";
     }
-    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b1/linux-i686/zh-TW/firefox-133.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/devedition/releases/133.0b8/linux-i686/zh-TW/firefox-133.0b8.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "ce7e0872a09c86c1da689d68bc7eb4adcbdbfdc7d0a9e76ca48dafdb8ba6124f";
+      sha256 = "825555d5dfda213335509a7722319bb0115481dcd42a44f4f5edcee581e1b3a9";
     }
     ];
 }
