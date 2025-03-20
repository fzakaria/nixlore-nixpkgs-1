From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] firefox-devedition-bin-unwrapped: 137.0b1 -> 137.0b6
Date: Thu, 20 Mar 2025 00:08:17 +0000
Message-ID: <391408.patch.3dfae1bf0bfa@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/3dfae1bf0bfa945a1c1a06d4bcc676672cb8cfe1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1abc916c6385c08fafb082fefcfbefe32b530f4d)
---
 .../firefox-bin/developer-edition_sources.nix | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
index 2954cf168968..571092d596a6 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/developer-edition_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "137.0b1";
+  version = "137.0b6";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ach/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ach/firefox-137.0b6.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "e433f4fa737a9a9a16ff548fc87fb22e344d58c62a4b3d58b57381a2bffca44a";
+      sha256 = "60ea9ed3f0f682db3c85c510723641dc313e578fbbeac5ba9bf244de6b75e46e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/af/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/af/firefox-137.0b6.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "b3019d5482766f6cf5a2c23709fa5ff2b04ca065cb60f6f206d8f6ca3c13f3ad";
+      sha256 = "e5438a5114a60b36aff5410b562a3c6a6126c66c8adc7ea0e8cd94b48a796c4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/an/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/an/firefox-137.0b6.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "b524574f9754e022404bb28f345f3693c540fc3296ca879ec688dde47f89c09a";
+      sha256 = "d50c1bc10c91bb5dd12e559fa230d70ca26b363837a5c6408d46204bf48636c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ar/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ar/firefox-137.0b6.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "d2fdbbe2a8aa8438d5638b2ef7e680a5d55ba8142ebdbf4ae0086149100afb91";
+      sha256 = "dd2e5e6c565c1187035c0d9bdef203d7aa1eecb379ed042932062aa78b7b9b6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ast/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ast/firefox-137.0b6.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "c42790029a106d2880240c231f05d61d8e86f01bd1608fb818e42ca7d13f6daa";
+      sha256 = "d9f6c2a2456e9489661900f0f76e5fbcbe6957aa4c8d15261f147c81fdbdd595";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/az/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/az/firefox-137.0b6.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "4cf0e6ee8416f012fd76b19595c1770efde0f2783d38f9a445904471aa0ea771";
+      sha256 = "7e0dc483ef0d842307ef289942270a9f252459c9aa44575033c3b0f7e4a8f57d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/be/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/be/firefox-137.0b6.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "4ae06dfd3efe6a71f68bf80101b42c1d7645f1074a95e5a440236e3c7ba4aba9";
+      sha256 = "4af70a602c21f33ea96fc9e8fcafd742fda208a048add7e4cd5f1967c4ee79c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/bg/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/bg/firefox-137.0b6.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "32d14e5cfad345a5b3b581c2365f05be372c467798acc19ce49e60ed9c536312";
+      sha256 = "7c0e3fa7b740cc3ac2a91f9bf42798268a4fc7aed43dff109973c3759b2a933a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/bn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/bn/firefox-137.0b6.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "330947e3eec638dd9c8c7271ea8bb484dafc87f768685947514eebafaf67c691";
+      sha256 = "9abdcbff7b9fca2e54cca9a9f3ed38b88dd8e49112a6e310b7b2a19c5447ea33";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/br/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/br/firefox-137.0b6.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "5e5921fc6d464517e05d0c74a72034a2e1be067e536e317abc9f445826172023";
+      sha256 = "824d1dcfd8732e608ab53b954f9c69103cd07d2e79d69d7aaa608c44f62a86f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/bs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/bs/firefox-137.0b6.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "220d37edf64389cf51ebcb388ad1acf7e2d9de0eec16c0c0368ca983aa78fce5";
+      sha256 = "48bad135fbd885ea56e367eeceb804151a72cdd0ba0819fdfce13c36ea0535bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ca-valencia/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ca-valencia/firefox-137.0b6.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "657315433fb7438f55b6b46c4c08943bbb7038c2e7fdd3c9c03271e61a4c6eb1";
+      sha256 = "1b4b12e9e7d83976e1c08d5449ecc04ff402a5b121d7c3492a0a64383ea14490";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ca/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ca/firefox-137.0b6.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "f6abf8ac540051a178307fe17ce69087e39408d9ecdc502160da475e7913b5b4";
+      sha256 = "130c04311e71abf3f59d464c2d16ac66a48552569b97ede3dd002cd1e112083c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/cak/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/cak/firefox-137.0b6.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "e4f634b6df8dc4774b3c7a216a3426d27d81cce500e24793e0d4177fe0d133b7";
+      sha256 = "c3b21e232efae09825b732df04804cfddcdd4bfb5409adc1437e9674aba9b17c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/cs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/cs/firefox-137.0b6.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "d34e1d88af867d175c5485da2b414b6cb3d023810620fffd4766e10fe7690123";
+      sha256 = "5db8a0819a1c69bdc0568cb2e5151bed8c679a990bf6ce231526529834a6fdbd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/cy/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/cy/firefox-137.0b6.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "925af97c22d0066a153b53e5b2d08397a2b7387812e75ddc33d51c2beaf6b5bd";
+      sha256 = "c76c0667ea4269485f259c4e0dcb4ab1b5f569d9e64e90b4527740c12cd335b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/da/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/da/firefox-137.0b6.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "ad84f10cf7780fa6e15881353aa852df769c29161d391e22f516e96b39a34390";
+      sha256 = "80f907e3a0a1c721cea93b83474d234aae01444595fa6933a3cd1fed58771116";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/de/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/de/firefox-137.0b6.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "10915dd0f28b459409f36dda6b3bc8f4e84a46ae863f5dfd3361597af8dd34b6";
+      sha256 = "474170691bdfd9d13fb12a0ef81b148344499b43f61e41e3d0f00c1e3666337d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/dsb/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/dsb/firefox-137.0b6.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "1513a890b6bbd1892b923ec9a052c25ede545f84d1782dea4c566fb7cc37bfdc";
+      sha256 = "2561fac726100f5e34fe6d4b0e4f368c81ca64123578f613aad2f4b0d14e6298";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/el/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/el/firefox-137.0b6.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "56ef9e4cc813ac62d90502e319878a01aaf813d7a3f54ff815e148d9301f4ff1";
+      sha256 = "297b77ca97f1c52f59974bd5ae71ed39dfd7d3f24dad1358c240d7f7c679b431";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/en-CA/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/en-CA/firefox-137.0b6.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "24b92b6682fef644b08ed8aa7f59e7243ab38217d2be1248d05c690d696ffaf6";
+      sha256 = "8303734a04b20a480203053f42fa1bcf7b420dc1035a257d195301a1cd6a7a7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/en-GB/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/en-GB/firefox-137.0b6.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "1aa66d73525feb6798fd48e32b2f66f93245f96564e919daa90cab19d5461e34";
+      sha256 = "116850d8c00a8bcaabad04383f452edde3c95a2d904b07d35b61a9a95e0d1635";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/en-US/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/en-US/firefox-137.0b6.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "78953d5f372b886a7d661be9e189bc65ceea20edb36e59a8f7d83d68697daa9e";
+      sha256 = "89b025017f088211bf4fdd0ebf82f854ab44a218e389acf8b63fa6d31c59da9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/eo/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/eo/firefox-137.0b6.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "5f4b8bea86f00eb6c2149de8b8158e51ff492eebeedc0119e7c75854afe37024";
+      sha256 = "c4e923584ec6d5fad62e85b1652865c5951c8c9b1b9241bc362f9b80b5076bc6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/es-AR/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/es-AR/firefox-137.0b6.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "f957212d0ae16d43920981a3409c841fe930589429b921b51a30105a56d5d5b2";
+      sha256 = "89fb13fcd74db67ebef1b009ee1ca74a140cfdb76257c70f94d37aeaebd2803d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/es-CL/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/es-CL/firefox-137.0b6.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "72760cf4188f0a0e003ebe1da545ef40f90bbe58c79d60f216f23d5c7b18b43b";
+      sha256 = "a747c8ccc9eb43c69a05e135f7d04cb18aba632782541d5db7881ec02ac7042c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/es-ES/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/es-ES/firefox-137.0b6.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "a19d34a888f0d03ef4ddf75ec47b45c3aec637a20b6c7dbeb20ebca0e8c7010d";
+      sha256 = "c1f634c15c00dfa7b0e56dd00dba8c0e8e6bbb3e41bf4081332dc94412bc0596";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/es-MX/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/es-MX/firefox-137.0b6.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "59001c00076ab665bfa1c47b6a385d43b619d9f8e1c33b13e24febdb98350c19";
+      sha256 = "3cf4875f717a97732e31e260ea662431e75c736a3ef568f055942803715d5b1e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/et/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/et/firefox-137.0b6.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "aa7277ab750d5d033e2bc387141606621655cf66ff27caa7c4d2490a6653f318";
+      sha256 = "1886277ca12be9dbb146830ed25fe65b51980c456f31667e82d0d894358d20c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/eu/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/eu/firefox-137.0b6.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "e6696efbff9b5f20acb8fd67dc3e21b0369e52d07aaf82558df2b163d46c2f36";
+      sha256 = "c6f8587f9d202afd7fb4f39789584f1e84379593fb7087f6dcd5f53a9c93b1bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/fa/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/fa/firefox-137.0b6.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "3608ec39491215ffc80fc8d61b6f1cdee0e983c6297dac1458a7e7052ec558ad";
+      sha256 = "4ae728b9f35a029744efddf350c69ecd2b15a4189b4c146d2e5421b1669e7094";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ff/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ff/firefox-137.0b6.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "3e287313bbb5bde6733cbab15df95a0347dc3218d1aa4b1d5b687634fc724bd0";
+      sha256 = "58a851d2c81ab9bec17cca5f11eb5f6349d3b80a1508e5faeffb16b286c7997b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/fi/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/fi/firefox-137.0b6.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "a77bbd86837a80ff79960224f899b078b0456c5f2f0584fcfba816e63659bccd";
+      sha256 = "68278dcf9088fe63729ebf3763704bf6834b9b2d7fa7db6806f5bfe2c95cf0c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/fr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/fr/firefox-137.0b6.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "54ec014012e8835e352fb7b0e37082907fd08d838fc3cc1992dc2a95646eb51a";
+      sha256 = "d60d6e0517b2d9fea3f510597dd21caaaffe129a4eba38225bf35a112563390b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/fur/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/fur/firefox-137.0b6.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "852c6f0f587386aeb55a3efbd7e778ee0afa4adf1c512c41c502e68c9006d68d";
+      sha256 = "d8dfd6d28613777d458c40142c9dc032df80367211bab5f0f1fb56df9b2a7d4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/fy-NL/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/fy-NL/firefox-137.0b6.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "cf4b1d8e6f4f9886bae110ec674ff7834d9479d00391a49b91cf1ac8bbbc2bcc";
+      sha256 = "aa0330d249c0597aa6d6e603fd1ce34343e71a163c216955992c70036345bab7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ga-IE/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ga-IE/firefox-137.0b6.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "3ad5bf5668a5d34e3ca9abf681c1afdb54ff99dfa89e4a6d50296c84f188ee20";
+      sha256 = "68ed37923ba7e579aac301737493d261ac0bbc3cb7dbbdb0a00f59bba0ee5e33";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/gd/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/gd/firefox-137.0b6.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "2fd27582e0047a9e4e4a6ce690aba21fa3c9c6037983384811fd64affb299f1e";
+      sha256 = "75fb3ec96edb230c6fdb33942f7e186764e670d769af49a99cc3096317da83a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/gl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/gl/firefox-137.0b6.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "52c7b0a6e197adc72e2d8d4df0365d6f6d2e339ca45b855cdb58889ccbcde728";
+      sha256 = "131e803c10add3f3e50760af57c2b7b2614d6e358a4659ba2496cb511dd069bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/gn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/gn/firefox-137.0b6.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "e98c106fdafa3e7ae5f45d41f314cd7d9a9ca52e38098fa03c6b7965d030ab94";
+      sha256 = "57278935c0cc9eb6522ac83aaae22bae4de447176de9a0432a728d058a06be4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/gu-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/gu-IN/firefox-137.0b6.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "05badd87046dfb56c289de53ac042f289c7117242ec4a1c0be8c2384c3a5cf46";
+      sha256 = "f14899886e6478724c53dff20252d1f96f7acbf987a9caea3cb7a1eaa656ba3b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/he/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/he/firefox-137.0b6.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "63e3fcf0d5113911d3474ea8fa7212d9e197ea7efceb64484a339f0a7c2c9e72";
+      sha256 = "51636177efb66e590346c0eec4157c3b49f1b242fabffc4b8afce51749d3f477";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/hi-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/hi-IN/firefox-137.0b6.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "dd32e06b1a1a731b2f829414899c62fbae3700c55c1cdd0236bd1f6a2f26f315";
+      sha256 = "4094f58006062398946935276de02a8862931ac45e614bcafb6a037029bfc3e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/hr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/hr/firefox-137.0b6.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "571bdb56fd9f80ab92bea320d54a6f77be90863404f6a12f11674423c3600608";
+      sha256 = "69f3e2ad4b3ad893412e2e9ab0ed8fb325045420895a29e0382eaca827f243e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/hsb/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/hsb/firefox-137.0b6.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "4eb6c97d273644ef20de5b9d2fc8f9aa9b277ab589d895601d3c6c1b2eb4173e";
+      sha256 = "11d004abf4fb8a41c0eb1f6e2a3378705e6d7cee2c87710424f2cd8a814fef24";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/hu/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/hu/firefox-137.0b6.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "43a0af9368d6c0017812ad1b2ed8b99da0e8a06dcf800ff806d4b089fe25771b";
+      sha256 = "54f68a27a45a27d00b22c3d08a7abf61bc9f18880a19cf97a7a8aec97d991362";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/hy-AM/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/hy-AM/firefox-137.0b6.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "ae1192abcf7a357a52015f5a9e07e13976dc274ad054fe232ca2529b8071ceb8";
+      sha256 = "b83604111da29032b70505bb2ffb867a5d3a86935ce7fe637bdd829b359cbd13";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ia/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ia/firefox-137.0b6.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "054d02da177d3d1a8d7931e1654a9fe58c08e462338a0f4c607bfa0c027433a9";
+      sha256 = "49aaa9da0b2590ea359bf15d6c54488889d69c4a6849e4133809cf8b7ebada90";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/id/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/id/firefox-137.0b6.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "ad2370a2472941ac34b515770cc8b8950b583779612d5e8d44dbe8ebfc8ac0bd";
+      sha256 = "1638d03c3f2a5ac0f9c6a601b21cc9459add2c435c021d3c9fd07bde2d27c998";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/is/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/is/firefox-137.0b6.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "8a1db72a2e275cf58d1599c702015a844195b3c0abe1441957d10a4f844dcf1e";
+      sha256 = "d3d0f8d95ae77f274d48a1663688b5e26edd3665bb5ac5462c556ebcd15be929";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/it/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/it/firefox-137.0b6.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "7b2c8116e86bb1f81a8a3be4eb5dd50cada19c10cf396f529dbdc9770c980722";
+      sha256 = "069b55f41ca1eea9cdafdf50aafeafd8652a07db5e3a94acaf6e899d78f4efdd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ja/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ja/firefox-137.0b6.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "18b02e8adb1d139544e2bb269e6d9c12df580c9f4f1f409575b83f3cc22a86a7";
+      sha256 = "bc1077e31caa56ef37a5bacadfb2963fdd06ecffc7962c20564bba9c79d4dc12";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ka/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ka/firefox-137.0b6.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "8d22f4d2eae7e2c7761cbb2c577a27467cf4771e809bb2a8365904e65626d450";
+      sha256 = "4340da547bf48a208b7766667601317f861e2caa0605b50bb27a7cb4b4309957";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/kab/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/kab/firefox-137.0b6.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "a734798c80b4d5f90a33b830e0dd20c3214f35bf9d9871c3f4a10f34606fa44a";
+      sha256 = "a9b0802bc2fce8e995bf8d426759c0d02c0ab409dc117d4b24bda9b557ca45c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/kk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/kk/firefox-137.0b6.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "f9d4e9ddef3d16986e5113d035b23d86673d99c19a8c95c3f4e8ba6fcd1e6aa3";
+      sha256 = "5b93d4b3fd9588a52c4cee40569305575f21d627c89d1d917bfff170034366cf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/km/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/km/firefox-137.0b6.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "2ac8d0e73a890be43a1081142d05611c4a280d543cf510d8d6d075de00fb6e3e";
+      sha256 = "07669bc873a818c6a900a867215a66b08efb4eadf90a67ae4d8c48f39331fd44";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/kn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/kn/firefox-137.0b6.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "ac9618f0dd620e63bbc595fd96d2bee8ccbbfd0e5bfc9494fe05b01d29b7d6e7";
+      sha256 = "f9f5741b6e8ce7715e6a02aab19918fde1bfc6b4e153e3777dbfc36452d1e770";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ko/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ko/firefox-137.0b6.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "6b9361646ef715418fa048649af9dfe02022da959e6f7f8886e38d64c0ae5eda";
+      sha256 = "cdaeb36e4f3b4dcc440cfcf0ba5763d3c40d4c74c6c35bc0667e7e7e926cbb1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/lij/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/lij/firefox-137.0b6.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "60aad881b69d6c8a8000bd89c4cd0d2ad35be3c801f608419d8fb871d1c64805";
+      sha256 = "7625d4e907e652e0f57bcd769bb2525bc6358ae654fe3bba8b3b16e2e2ca2991";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/lt/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/lt/firefox-137.0b6.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "14b08ec5b40eebe1f8cb6696bdacaa755119f14841d2051c67504a4caf5d2eb9";
+      sha256 = "5f015fd20a3fdea6926bc4508e35c930334571b1d6e780b9a40df1152544caa4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/lv/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/lv/firefox-137.0b6.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "3cd3567ef690fcd446418ce28c9167519c75c5db33476bb86dd390296ebcb936";
+      sha256 = "fe5d28c00595420b937d8cbc81499181c5e0e1613db489d6cdf2b513b39b49b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/mk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/mk/firefox-137.0b6.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "6533afa8c70397421238a74cec2f3ad6d60189df140e11ae7a07d7be7b96905d";
+      sha256 = "82f14ca4522e3a3b7e5fddc0f49fcd59aa0e221620fd3265c02c218ff250bd05";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/mr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/mr/firefox-137.0b6.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "53045ebcef80236a6d77d8a3ea8ba13fd865da31b360a9cc2c5ecfba2257b887";
+      sha256 = "d9614c64ed7e3c53348266c28f16f48a482318f05dce3038575f7c6479b159ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ms/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ms/firefox-137.0b6.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "d3248b1b402d42071e165a967f8e17154bba9b9c3ff63054c9ea49a3ece5409e";
+      sha256 = "eee3b542cf7db227d6b2a8e2bde347cf5b6469a6d877d2002db30afb2c7d1e8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/my/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/my/firefox-137.0b6.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "dff0ebc00d1c0bdd68113ae961665119dff4d0a09badba205f6941715d1fdbc2";
+      sha256 = "20486ab8761a3dd1244b608a38f7b3b460992aa956ba3efe541c8d279a7c5456";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/nb-NO/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/nb-NO/firefox-137.0b6.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "22144d6c8ddc9bbacd59d6b7019ced76379dfff833f3e85e54c0ae828e9aec72";
+      sha256 = "54c9adf45b9190c1e67917c85a143d0bab53557a3465d5cec72f51ee0daf1ca0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ne-NP/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ne-NP/firefox-137.0b6.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "06f2d54411bf0aaf41797ec85e16a7ffb07b2a461bdd86bbf5b90a33fd7d7aed";
+      sha256 = "4fd2701ec58bf08bda1baaed0978ddb4080b774cdcc9b9aa97492e01fc28f202";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/nl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/nl/firefox-137.0b6.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "5a51f7970c4e99223bcf614c52394f0e3ef3e14666b972b5674ff10866faad8e";
+      sha256 = "2e0ec1d2d394f726af82a35804c0602383251deb7df3d199b59c5f846058a455";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/nn-NO/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/nn-NO/firefox-137.0b6.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "4e6e7286752e898f4f7f6b9021f72c9b611a1e8bf36a4d778690d112bdb13696";
+      sha256 = "94c968bc75b6faf25064e3b9f66d2ef2cd710d563b5c3d86d75173d33a806d77";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/oc/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/oc/firefox-137.0b6.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "a72d94441e7ca09f0ee9e93f879752859f2460a00564f995e1b62bc767aa2edf";
+      sha256 = "51c579f3ad9d6e66fa249034411f5ad9d5c61d8887fda203cdbb96739213a4cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/pa-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/pa-IN/firefox-137.0b6.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "9fe0248879d66b741fc15cca818e53839c5b8faf6b323f5c110eb3f4cfd713c4";
+      sha256 = "b8527b917f30a44d321ae9d1c62e1b6e4a4e9017b8ae5e7dc9d96b0f635e1686";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/pl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/pl/firefox-137.0b6.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "0bbe1234e8e225e8f174d0ce794ff323440493811c33525cdbf6e1be804506b4";
+      sha256 = "3967d1ac397489a30408ea45d7aa7657962ca7faa58b191867327f09ac47c86f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/pt-BR/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/pt-BR/firefox-137.0b6.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "60f3647ff312b690afa149b0a3675b6f03306c1c32014cea5f8ec1b05b4b28b9";
+      sha256 = "ad1546c102f04b40973b9ed9852676684cd47bd0dcd0c6b9e2415e23adf0d06b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/pt-PT/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/pt-PT/firefox-137.0b6.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "c45df0d1552ab590c1cf1d7b47f3b5b21f841d8ffaf63089c3086a4664e8e582";
+      sha256 = "10cfc24b7f5e4f2706647123e5f9059d519b849b45b07741a3b0e84694f8d886";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/rm/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/rm/firefox-137.0b6.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "6ed1c15b4c87446f5a24c870b0f84ec0ddd0abe6007cd6ea82b1b2968c1a3f46";
+      sha256 = "fab658c9dcdd53d46a7665596f0a560794b4b9b70c64db56e17396c878683518";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ro/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ro/firefox-137.0b6.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "d2c9d9a6edffe9fb62123ef6cbad802e4e61f7809da42f14e526ec458f9aa106";
+      sha256 = "f7ec538296ef8e96b9a313fbaa7d6e57f537b9ea03c2b209fa3af712b1641acd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ru/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ru/firefox-137.0b6.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "c41d0e6a97f8a7d41ecf15cb9520ffe410591b8bbf286f146b73235ef861023f";
+      sha256 = "eaa1540dac4b792847b8501aa3d355e52a56e67b4ba80dc4896e574d1cdd2d42";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sat/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sat/firefox-137.0b6.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "4ef1d692cb0695c8b442e424d816749f1e938cdfbb8f3e0bc520393e0c8afdb3";
+      sha256 = "1e2951362788c4cf5c769dac620108dcebdfc3422614f6b6cf68b424ccbec174";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sc/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sc/firefox-137.0b6.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "dcff58274cec38e39cb4d44430e4bd11634864439f96b466fd074bf7be32dc11";
+      sha256 = "09cf8224096a371397fa86503a4a30db9f952ca7e79048dbcf5956603080e8b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sco/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sco/firefox-137.0b6.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "eabd7f1924161afa8ad4bb9f84b94a6682bf4cfc49e54902fe826d125f9ce04e";
+      sha256 = "837b2885c81f59248d56f60aed50e48eb848bd4a39e8e5db70bee819da921631";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/si/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/si/firefox-137.0b6.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "25c4a3200664907fba00f57fbfb8d4310e8c8b75fc6c718eb2263d68248170fc";
+      sha256 = "6d4c85543b5c48d73388c678b1cba0a21785798da09f0e875a05bbe2614e8e97";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sk/firefox-137.0b6.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "ee9df2eae2efecdd7eea1a97793fe828f85841702bc7887a5f8bfcc92c0c3171";
+      sha256 = "04bd3f2e930f6da359d39e3991b1d6dc6e63fa0b2d55e37d078d402dc6860d56";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/skr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/skr/firefox-137.0b6.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "55f33448f19c4f45eba5ebfc579f0574aec579c8c648e05c9bbf29bab23c33f5";
+      sha256 = "a6c02ce7f01539b614a2e79af1b780fcc23084a0f7e9bf105eb094933c45236f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sl/firefox-137.0b6.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "3e14ecaa7b7fbb05953f37cb2103eb57c592ed5045c08cd0a23aa13a634d5d44";
+      sha256 = "b7399b113873f3f658aa2ea83996c963ba0a96a3902d9397627506a664da3a15";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/son/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/son/firefox-137.0b6.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "58c4a9328c46acdbe7e60df144d78971a8ebc4d5e4740ad1d9b0126e976e46b6";
+      sha256 = "ad492f358eb2d1e82e7578370d5bc20571706baca5633c3126cfe3e6be5904c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sq/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sq/firefox-137.0b6.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "01633c20f9d5372b5425c6c23a28104e458c1282d6ee5a3c88cfc04c0a94235f";
+      sha256 = "2dc1055765932f0988d6552c7ea2895fcdbe8f63cc71158f7dc0a50820d53a2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sr/firefox-137.0b6.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "9fb2aa004ae1a49f001650e84d797dd181d1107f9996cdea59f5324b20273bcb";
+      sha256 = "5fdd8dd85518e4d7328e0522de2a4e352efbad5c65709659d1931604d1bc9cf7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/sv-SE/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/sv-SE/firefox-137.0b6.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "c8cc8cce8deaa2b8093eee2495a88b61562bc6599d8d4649d56cb302b285db05";
+      sha256 = "26efbd3714279df2d528553627cd4e91af22d63e0c44eb3bb25fce67912b00e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/szl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/szl/firefox-137.0b6.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "806e525ce8d15991d076878214774ba47bcf87a0263169527472a4e300e9343e";
+      sha256 = "033c031c37a2df0657ad9aea0ed9058ec01a022de45269ce3e99227af7247178";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ta/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ta/firefox-137.0b6.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "3e4facbbc7d166aa2f05f57ba46c650e1d164bd5b44aeb7cc950280a17dacc64";
+      sha256 = "d591ad31d651bec9ac29d5feb0b22889014815595f920ffbb42c2f4286cd3d81";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/te/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/te/firefox-137.0b6.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "177b93d3dd631856b3914c6df76bc760b0da5218b654a8083643ae3e6441d758";
+      sha256 = "753a2144370d4b746a50df3c8c392f1709e2f3483a9d2c9e0b2f0556c86855f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/tg/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/tg/firefox-137.0b6.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "e9aae2e39ac93073c102d74ef9fda4ec14ef9415ea14243d5a88d9fb1efdb689";
+      sha256 = "b4c3ab78872f1146f114aa9eda74ea9ded2ee08a5a982614ed1e030af8dc5180";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/th/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/th/firefox-137.0b6.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "f1474b6a3ae4b07990a47b6050dd63ea33183966fd38e3d82e02222a364f7af2";
+      sha256 = "9e32aacc6a7dcc23adc3be4cf393490367e807a2dd30f621652ecdfdf65f99bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/tl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/tl/firefox-137.0b6.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "0a18123f7f5a01a6c54b53e38bd49b5ccafbe8f703c37d50723424f3260c1ebb";
+      sha256 = "86603a4ddfbeab0baf06a1776474bac5815cee39682b121ed9c617b767b7b791";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/tr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/tr/firefox-137.0b6.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "220d339b65be1faaef6b64ccf644ee6b21dfc75a0f9b4f9bb41c863782750e3c";
+      sha256 = "df238d4a1d5b7cdd5575cb2703dbd2197afec268587b4049762dd8ffe0814d68";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/trs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/trs/firefox-137.0b6.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "a17f5579d030fd21afdfe3ccb8e48d5c4efbc0fc54ee7f8cf5331aed950af319";
+      sha256 = "613f8b30039349ea764e424b078dca3c0e72d76396e735ec77634b4f8669662b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/uk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/uk/firefox-137.0b6.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "081c4e0ec4724874c1c5916aff7cb34cbb2e9d4ab6e035f58b965f850597bbe4";
+      sha256 = "aca7ff28d9c5d40a393e3cd0617306dd4255bd3ba1c930ca1ab4ecfe5b74fb03";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/ur/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/ur/firefox-137.0b6.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "28b0d0c52b3f6592ce15ae4dd256c22a011d8a1c94f7fe311b8601cf710c71c3";
+      sha256 = "fe46dec1c8628052e28665f7883fb619ed7bc27ba46d724662d329e3115263a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/uz/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/uz/firefox-137.0b6.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "e39bfc901703174804445505bfba2072e84c9bbd7cb7c8b6f9a5c0a70bcf2a95";
+      sha256 = "a5aca40659ad9da06e1236196a7eb7c4eb6515d3baa04bfca701be4478dda957";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/vi/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/vi/firefox-137.0b6.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "5d5ba40416373a21401bfc8916218441865ce508d669438be93539fa36b2d8d8";
+      sha256 = "524771cf6f210ee8117e129b72652cc50ec927dd11f5dec160bf77dd0994fe21";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/xh/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/xh/firefox-137.0b6.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "a469b1e750954258644822f2d264c5054900a79aed47113fd9852aca5ed2fb6d";
+      sha256 = "8b4e5f4fa60a9a8a1648ea05cbda810566521046ea8b8f758720d1d30e5fd1c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/zh-CN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/zh-CN/firefox-137.0b6.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "dea7c0d6b8873b7b2465961ac34014956d890281f6b1c9b0a0c14f85b44cdc26";
+      sha256 = "9e9ecacf4e7875cb1baf47fcb596ab74531b72c7a0f90d615c7191e1130d084c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-x86_64/zh-TW/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-x86_64/zh-TW/firefox-137.0b6.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "1e8fef2918896a5ee0493b73bbeb2e487eff7e8f9f4d970bc3a313f8746ea309";
+      sha256 = "9161389fd64a6eb997d596c54b586d2b5c5861d228fb60fb97f1e1b830f878e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ach/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ach/firefox-137.0b6.tar.xz";
       locale = "ach";
       arch = "linux-i686";
-      sha256 = "e7dde61c83c6a26b297793ce15af4863595f00a7edd93a0aa2302206ad94791a";
+      sha256 = "4defc56c8682fa036f28124819500f704d24ecd87eb59270e936cd01db74dc19";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/af/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/af/firefox-137.0b6.tar.xz";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "0b8e5e295d55726a1867cb4a4db3240dbece7370ca7057d90b82977ddaec870c";
+      sha256 = "7aea0cd6c04fd1f58fc8f5740a8748d8746799ed5f075579713d02c2d9e32d58";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/an/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/an/firefox-137.0b6.tar.xz";
       locale = "an";
       arch = "linux-i686";
-      sha256 = "cf922c941767f9c0ab41b13101b7a73a0596066738fdc700dcade775efbf398a";
+      sha256 = "88a7705af583a35f06eeb5ca3e1fb4d84da11f17574a7ed9aa7ca17eb208d76e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ar/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ar/firefox-137.0b6.tar.xz";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "1550849e52dc688ac87ef21c74892f1a942163da4b5151726c62cccec9b7c772";
+      sha256 = "81072a91523e966c3daa6a63ae7fba0f616a8252f2367a924b4bc54c7cba790a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ast/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ast/firefox-137.0b6.tar.xz";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "e25a13ded2fef5cb71a72f68473eeb2f47b953ffe3a1d23a0ef3768bd12714eb";
+      sha256 = "bd53bee01327b769cfc1d50e40adc40cab36746c8b1ce452db37a3ff7cc446f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/az/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/az/firefox-137.0b6.tar.xz";
       locale = "az";
       arch = "linux-i686";
-      sha256 = "490ec6a3e342f24c2defef4549baeae444c6fe1055656d16cd6df14551b47741";
+      sha256 = "4f25d80d539e50d01e6e6361129ddb9f137335e398080cfd0a1646c09e693060";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/be/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/be/firefox-137.0b6.tar.xz";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "da77655c138992403e81aec1c65b4dea2c2e5bcaaa793c5198c399626a97347b";
+      sha256 = "39b470fd69cceb62b94a3c7b5a4df689c5bbc426c4025a8d62832d62ac6cf121";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/bg/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/bg/firefox-137.0b6.tar.xz";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "8086fa19888ec24e10028e79ab4346936f0b1c7e5ccb6019837311cd2b546cb5";
+      sha256 = "af017cd60c4e748b068002b1a54a2d3bf7d95deb36f98ec65efba9aaf3a86052";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/bn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/bn/firefox-137.0b6.tar.xz";
       locale = "bn";
       arch = "linux-i686";
-      sha256 = "b5d855a6cf1c393f51542297d7cd4e09f54bb4779df2fa77dbdccbd24693b902";
+      sha256 = "f582d8e3db5b735088a0b02d50c09e0e5f1968a6bc462da3141c2978fc6b0c77";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/br/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/br/firefox-137.0b6.tar.xz";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "cc42e5cd1151d6c1594c179201ef7c48a38e4440c8504d9b9c767264644c89b5";
+      sha256 = "dad7dff8e90bfb16ab49a30b99346459450be2024f11a689a24b25c0ab3e4f15";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/bs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/bs/firefox-137.0b6.tar.xz";
       locale = "bs";
       arch = "linux-i686";
-      sha256 = "7449c9f8c9d6dfc1b8c863d8fb056ccb987040da2776778cab77ccca5a9174d6";
+      sha256 = "46ad32edbbf06f42ff32d9248c8ae99271147d6147dba8d1b693a17301641e0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ca-valencia/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ca-valencia/firefox-137.0b6.tar.xz";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha256 = "46a746d6c4888cf8943f96e6d769eeb10cb7f1bff6ea49ea85ebe5ad25bd98d3";
+      sha256 = "7f553d0a613da9582a394e0a977689af18b46e4a752bbccd12bfc664a85ab0ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ca/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ca/firefox-137.0b6.tar.xz";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "39b4e767237cedee648dc4d420500126294abcbb1f50c43b451938e46abb43ee";
+      sha256 = "8093b774e39d0f26658cc97a42b1d2d77c1239a5b6e43daac6a3487eb15d7871";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/cak/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/cak/firefox-137.0b6.tar.xz";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "60a45ee0962bf65bd74901af9d6ef505c1184848fce2174343dc0ad510c41b79";
+      sha256 = "db592edf57c9c4c052c1b2fa4f5d3eb4a270d41164f8e120a166d012eaf33bc4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/cs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/cs/firefox-137.0b6.tar.xz";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "35decb4e8324acc48b0e1ad5600bcc68fbdf818afebdf967c6a8b4e7e30488eb";
+      sha256 = "ed2ccb1f1c578b4d84294e6dde11d3cf40dbc5f2025a1c32d815f72be2f5c8f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/cy/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/cy/firefox-137.0b6.tar.xz";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "3356241cd747dd456d640ac3dec1b5a986cf84681e6e2cc070f1142112d8460e";
+      sha256 = "3813c85fb088d6210e545243e2e9d35a6a36af3d2d528d3c1106902d9cc8d033";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/da/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/da/firefox-137.0b6.tar.xz";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "05c9d160188185d0ac8694cbea9fcfbdbc208c25b2a3a8b881ddd54de3e2c845";
+      sha256 = "e00e859539d3c7252239b16ddeddba0c4662f53d8aebd8824fd98008fee07884";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/de/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/de/firefox-137.0b6.tar.xz";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "deef4ad75f787b139f0d282d0b9a95a91666b2978b4b5b7f54a5dc6ef345ede4";
+      sha256 = "208c0091f46b47ddc53e12d024b1a074cc0fed69825f5d9ac9a3de3a4875ef2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/dsb/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/dsb/firefox-137.0b6.tar.xz";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "3bdd54e84c568922b9d58f21702e8f24dd4524c009e155df99f34f88dee58fec";
+      sha256 = "4d5872132ba6cb006f4fcf1354ac6ebd1d6ee2cd3c3d2da6fc9f9429adc53b85";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/el/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/el/firefox-137.0b6.tar.xz";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "dd94de48846708e9a11f4edd273217b3183f97a8503c54bd24ca461c742515dd";
+      sha256 = "abb0cd1ab736efa34d950b1544e338aa2130028c078e1fa278d4517386f7372a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/en-CA/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/en-CA/firefox-137.0b6.tar.xz";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "dd90b3012e8e5c27ba150ba93bda1f9ac96e48ed15279a4505854e4b9eecf3f0";
+      sha256 = "a93f68c517db96e147431147fd54e3d641977d10007ce978e6c2ff16e21f6e14";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/en-GB/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/en-GB/firefox-137.0b6.tar.xz";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "c1a20b8fecf0f12c4bfe7b37feb975db03740eec9113ab500ca242ab5d486b6c";
+      sha256 = "99e803775112ca2fee43a6fe94b0d1195ef478c459a0fec55a1d85454301079b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/en-US/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/en-US/firefox-137.0b6.tar.xz";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "118c2b7a8901a66d9fed7fb06b934999fa475eb9ad075d3ab389e7dbcca15ed1";
+      sha256 = "c74cd6fd4bef7c73231ae1f34a3689b3939d675d9bde24b3bd310c73b2feda7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/eo/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/eo/firefox-137.0b6.tar.xz";
       locale = "eo";
       arch = "linux-i686";
-      sha256 = "12a7d149e40ff43e8c829b30562fc5e3907a6b4c2df1c73590ba4cb7be7e2407";
+      sha256 = "bee8c7d6579a0059a3d9c68c5a43a8e66b248ff14f7759904b1d574843e8f256";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/es-AR/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/es-AR/firefox-137.0b6.tar.xz";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "8bfd3cab114a7f92f7573e822f04c2031b1d291868bb317d5bd665199555d9f6";
+      sha256 = "511a1b6c2c9c977e4233120983fc580f65954d698d6199bdb1556088ba2ca17e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/es-CL/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/es-CL/firefox-137.0b6.tar.xz";
       locale = "es-CL";
       arch = "linux-i686";
-      sha256 = "b750890d988e0102045fab99fbcc4c75f139d97c53e1b205cf7be42dfd8aabce";
+      sha256 = "6bb57f3de6dd495552197b880832f441f46ed7ed61bc72c92dbb2d9664cfe147";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/es-ES/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/es-ES/firefox-137.0b6.tar.xz";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "2010f8cd61af11ab37d2850888706f1f479cb21c97b0395e02085b4378fdb7f7";
+      sha256 = "73a3c38193aed8a42d737c8c786129a88703a1c8a43543ba6db906e6c095c99b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/es-MX/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/es-MX/firefox-137.0b6.tar.xz";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "cc4c85f12f293bd4701040f23d6630ad15dc1d914c928d14627c715e5954c0b2";
+      sha256 = "4d8e067e2c5fcc1cdf9b1f0ef23b335144639cf26088a62ff05e19601a4af687";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/et/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/et/firefox-137.0b6.tar.xz";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "78624919dbcf9f958e8116d4d3ca68ef0a4eda04ec063b9bae82323f5fefb63d";
+      sha256 = "bcd91df59bf8ef9f1d56e80bce8960a92883440b86246e938c635e5290e5b4e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/eu/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/eu/firefox-137.0b6.tar.xz";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "41f902daf401a51f8a0180e6e0b1203895d31ec1a6ebf0b7ea7f7591fcb2b386";
+      sha256 = "c53493818a28ed0187e692d6ed4da99ad0be73d92bba663349c914becfb6b3e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/fa/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/fa/firefox-137.0b6.tar.xz";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "c7198a90b75506aac6b8ff75cda761b3740fda3d492003c861245a40182678c6";
+      sha256 = "76f6e04921ff2672f77273b8853b44bad24df6fde11fed5ea15251b056583e71";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ff/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ff/firefox-137.0b6.tar.xz";
       locale = "ff";
       arch = "linux-i686";
-      sha256 = "1c19b45e38a14a141a1ef57ed4c9cbd5a2cdecf70648109697935d62097d6247";
+      sha256 = "1c9573f38baccf46d4e33ca90734843c05d6c33db9a40a85ad59430dae1033b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/fi/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/fi/firefox-137.0b6.tar.xz";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "7525268a46e46e89ef4d4be98c20ed5e35fec5a8fe4767d2ff8945049e8f33cc";
+      sha256 = "f00fd290bd689277638b6cca1f36d72a9abd905a5a3fb5de57f22a8260779256";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/fr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/fr/firefox-137.0b6.tar.xz";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "0df9f08a1b80fd55c353bf0cf42019b895cb401bec084dd46214de631aae4950";
+      sha256 = "2186041c417e72d543694059473d3aa75cc1bf7905996ddb1ef1f10f8e1da5f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/fur/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/fur/firefox-137.0b6.tar.xz";
       locale = "fur";
       arch = "linux-i686";
-      sha256 = "57e66f9215303d06b88075a48b0991e382ceb6a229d21a63cae633b36458c700";
+      sha256 = "d3ee9582bd3b393701b18c9ca3331415a5b9739b979aa26ee47a756f2e65f95a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/fy-NL/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/fy-NL/firefox-137.0b6.tar.xz";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "7e0656c5a33b002b26af73d05c54fe18805247253eb1ebd054a32cb0a04990bd";
+      sha256 = "1d87985adb5449166bada02b71c9eefe0e94f153f44868d38560a6da9664f724";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ga-IE/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ga-IE/firefox-137.0b6.tar.xz";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "8fe7ab36bf3c3c1f5397ebfd658c9e5b19edb5121668651146f5db9d9298df25";
+      sha256 = "8cf874b3cfabbf25c28ff6c5bb11ea542a3814dcdcc47c5dbd05fb27bd4e6bf0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/gd/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/gd/firefox-137.0b6.tar.xz";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "64f91ec9ab28de506a13990959758fb27c36b6e7cf329c50b6f88575d4d219db";
+      sha256 = "f6c8860eaaee2b11d7e7db0fa9c2059b9aed1d3837d8a9bffc25f2f0b7db694a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/gl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/gl/firefox-137.0b6.tar.xz";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "10f340121c928af8e1fb77c48a6d86746891d11bf476cd4301ce9b04ac8411fe";
+      sha256 = "71ff1351ee3f2ad8abf9e8f2905d5b0f2d352d9c95d7d1568b11db2cd3b64095";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/gn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/gn/firefox-137.0b6.tar.xz";
       locale = "gn";
       arch = "linux-i686";
-      sha256 = "680fe0fa996043aaed3abf26d7bbef7c239dc300ff79e97b03d2e9b37e4030a1";
+      sha256 = "548435daee4533b4c195e2e2baddb121159d373094358b537eda4b489cb5274f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/gu-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/gu-IN/firefox-137.0b6.tar.xz";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha256 = "bdf3158971144449189d5b4c92dbc81b73d6e90fb01417044fd0ae3ad1cfdace";
+      sha256 = "ee9fb6566e87433c6d54410c441b5e98c4b7711c992ca2516d7a303c2f7c49e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/he/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/he/firefox-137.0b6.tar.xz";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "cdf01255d2db4ff65f19eb1e8e13faa79bd5bd0f918103b88a9bc681717cd8d3";
+      sha256 = "c39e7c9ebaeb9ccae7eab0a12af89f4fcb2198c30656ba4a8946f9fc6fa4a003";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/hi-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/hi-IN/firefox-137.0b6.tar.xz";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha256 = "c654ebffcd07e5238222c497c39055cfb7ba36ecc45b5c4839ef082b130d5355";
+      sha256 = "cc335cd19ca134e9c9d7593f55e4deed4bf4ab5ba4c1b27fa2536da3bd5e97fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/hr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/hr/firefox-137.0b6.tar.xz";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "980eb29a837ba462359041ac15b7af86703299ed7375267cb931bfcfb026c1d4";
+      sha256 = "f2c6fdb3fd86cd06372bffef0f473763458849433f261a04824aa9ab8d169386";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/hsb/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/hsb/firefox-137.0b6.tar.xz";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "8d6f8b72196a2f056e2a890a06d8fa39c68547fffec40c4ed7229d7161c2bbfa";
+      sha256 = "f7f98d537072b9f5290b8792781f2f8bb129b2fc494770813a7c1232cdd413a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/hu/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/hu/firefox-137.0b6.tar.xz";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "6de109c1907991f789f068b72034830aa4d1f4c55839ba3e9de56e3c159e3594";
+      sha256 = "081c7dc67330b865000cc6a0f72272c8f194f6b678a8f7489fde6e52dcbef4a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/hy-AM/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/hy-AM/firefox-137.0b6.tar.xz";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "17d538175694bab758e625f9cec95c035b1551f69cda060ad2ff88f9ecd20d7e";
+      sha256 = "fb00e6ffae26fea3843f4c8b0025662cd1f63ac7fd0785cafd6c3f69653ba895";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ia/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ia/firefox-137.0b6.tar.xz";
       locale = "ia";
       arch = "linux-i686";
-      sha256 = "5e5a5f11cbe6b769fc6cf7c35e9ef95448609984aae452bc086ba6ae85844e75";
+      sha256 = "9899e61af7020140d3378ece2cc10414dd6c80c8054088583cea0978ec6468a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/id/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/id/firefox-137.0b6.tar.xz";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "ce8bec8ecf9356f4070edf5fa766bd1293b9250ad1787e77f62220e4f9f59a1f";
+      sha256 = "0c174c24d285e513af1e7a4f27b0a54558785f27c90e8ef9205df92d048c3d23";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/is/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/is/firefox-137.0b6.tar.xz";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "640e0fe17c0cab44eff8552a7603568665b04b8996cb55fb99b13ba7e1946e6a";
+      sha256 = "3b05b7dd5c4a3a714c0f5376a5891637d4ca8d52ff707f3b8b68a8240a33659f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/it/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/it/firefox-137.0b6.tar.xz";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "5ee05240dc1cf7b0c95b72d2209d698d1617feda8aa7aae216ae66a37c6c603e";
+      sha256 = "b36539e65a13c9880442fd66d69000f5496e77fb4b6cdd1025c8a1c417984022";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ja/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ja/firefox-137.0b6.tar.xz";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "c79d62b56269cd19a3e5443efbce25e0d22076c28502c2dae64b612a920b5071";
+      sha256 = "2be86208994035ac533b3852f6ccb6bb6189b621fbf9694cf5f528ba8ff93bb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ka/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ka/firefox-137.0b6.tar.xz";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "02ab24d7e7c8133dbba48e504d137da12350a81a119cb34c87d85689c934788b";
+      sha256 = "f12525a7ddad3059ea8754aca7700543a91df4a56f51849ad902850c960179cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/kab/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/kab/firefox-137.0b6.tar.xz";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "ae5c5611ab575c901826effaa46a99027821d131155a73a7d610a5275bf76868";
+      sha256 = "4b617c361872493cfc53a32d065195f0ea7cb6126fde23a9d8f1d758495d7703";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/kk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/kk/firefox-137.0b6.tar.xz";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "f0796faea0ce21773ec6dbb2cc186724ec27944f47c716977b61b85691d86370";
+      sha256 = "0c2e671dbcf492e04212ce82b2932305a1edb304a6059078627786e2bc7343bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/km/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/km/firefox-137.0b6.tar.xz";
       locale = "km";
       arch = "linux-i686";
-      sha256 = "73d041667e4db5d44e94fdefecc5751eb30aa1c34784a84aa4b46b6254bae791";
+      sha256 = "7fa296120e7668d11b522052b25d5140e22174bb2fc7645b786b3cdfd492b1a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/kn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/kn/firefox-137.0b6.tar.xz";
       locale = "kn";
       arch = "linux-i686";
-      sha256 = "cad8c28d3b62f3db2340e3a224f6ae71fb8f9121950052b3fa5ed0c271b19967";
+      sha256 = "5fc5a447d0582ae98f669c445127433c4b1c87925a768862ccf193f59df493f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ko/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ko/firefox-137.0b6.tar.xz";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "32c1fdee919ad8befbab7293b4d0157e2e9163a1b4c602013222af38624512d1";
+      sha256 = "91f9e5d090f0bdfd13e66b83043a4b69e103f1aff6eee82b367f134e8c60e13a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/lij/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/lij/firefox-137.0b6.tar.xz";
       locale = "lij";
       arch = "linux-i686";
-      sha256 = "789bb7c83bfe585569c34a7b3c5f1a7d5002ea8aa80692d5364998ef65b1ed2c";
+      sha256 = "9e23eb3f1d14ddafbfb1a7a2c5e7c8b0f23a6ad26ef7df67879d34809b7327e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/lt/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/lt/firefox-137.0b6.tar.xz";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "3f2bdd0e2b9f5a1b19173c07e9748482f86f3ae293c358e5125e2c220545c385";
+      sha256 = "740905f782ece22d453c764ffee0ed30b71c3939c0b5435ab66eaabafa36f178";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/lv/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/lv/firefox-137.0b6.tar.xz";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "23d3e6f39959bb79dae10650dd95c629ecf411d91f3813212c7e3061fbd330e2";
+      sha256 = "7ca8b46b3913aa3e486fa38ebcc4cdf97d064e92d23c999ae51d4ecb43cbc57c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/mk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/mk/firefox-137.0b6.tar.xz";
       locale = "mk";
       arch = "linux-i686";
-      sha256 = "fc76be783863d8ded31393a1eb718e7999198e651bc3fcf8b7c0a832bfa13a5a";
+      sha256 = "a800200bfe43f5845778dcccccece8b00775c47d2d93cea0f400b6197cb303b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/mr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/mr/firefox-137.0b6.tar.xz";
       locale = "mr";
       arch = "linux-i686";
-      sha256 = "ae49976b3ffbb753b014869aea51c6b63f292c4fef4f7d483715b9ad8a5d626c";
+      sha256 = "5021dcf08b10e25c6e0482017a77c58824f4e61a003200bccee567eca1ffa1a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ms/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ms/firefox-137.0b6.tar.xz";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "1c51c13259b069d3bd01aecf9cc2038f96b2f0e5bc464e6da66abe3a5d64ef11";
+      sha256 = "08ec56dbf3858998a0d6a976773e6cc9b70e2f2d01d4277982683828e6c2036e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/my/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/my/firefox-137.0b6.tar.xz";
       locale = "my";
       arch = "linux-i686";
-      sha256 = "a411a899353b22372908153c6a16bd9574f91fe1dae298769d8505a31700aa0d";
+      sha256 = "17ce75f23be55a9f4c855405ca501cdec5875566a37291e2308477b550e1900f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/nb-NO/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/nb-NO/firefox-137.0b6.tar.xz";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "45074ccaec5be4b09b930157d0d7e33036d84b376c993237d8ae5da9f747ff13";
+      sha256 = "a8379e6fe31ae4604d91357f5aeb3258441b010126a3ab05f1b24d4b1c21f455";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ne-NP/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ne-NP/firefox-137.0b6.tar.xz";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha256 = "30810f0f09e44f7a4d23838742935a3ce63d679d53c770491c8620b67dd18338";
+      sha256 = "ccf7c1ca56429f94f4b1f78ccc4503d5b9d66b5ba96db368ec7b80c72223ebbe";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/nl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/nl/firefox-137.0b6.tar.xz";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "08b524631f2c1fc440d20a36481d682887062213cd97c9bdf6edb3b6b3b85272";
+      sha256 = "3504f978649328f65be9287d720f6d6ec759cd69f473cf5ab875dd11325bea88";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/nn-NO/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/nn-NO/firefox-137.0b6.tar.xz";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "d922229538272829c3459b0aa36519012fbcd9ef2cad5374ac653d35b163e74d";
+      sha256 = "274c8e588d90a8f4b5e863f4f79cb3f2ba168fa9791242de70288cf5a1683a81";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/oc/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/oc/firefox-137.0b6.tar.xz";
       locale = "oc";
       arch = "linux-i686";
-      sha256 = "3e57cbefa0ee80808bca3ca0bef15b855681fc05fb470f0e10ff07fbbed08916";
+      sha256 = "67fcc1821e6ac6fa2aea1ef7d31105ad64eb26ffe00c9d285177a6193880d031";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/pa-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/pa-IN/firefox-137.0b6.tar.xz";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "8afcbe1c31a881b90c28de6280980b4597e939d5fecfe7dc5e3006328ab07033";
+      sha256 = "495da0d3e06e6d85f235168e8eddf7b8aa47551816b949477f9b30e442c89bc5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/pl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/pl/firefox-137.0b6.tar.xz";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "abde24b78f1dbca5845380472fa61b1f94cbae9df62a6499e225e669d70731b0";
+      sha256 = "ceaa06834371ce10c61612a4eb01872b67ac93528342145c11dd3d1219cad9d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/pt-BR/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/pt-BR/firefox-137.0b6.tar.xz";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "496469184646b9ce8c05ee1e36608be5929591082c0f2a34b9ea741a9e6eb233";
+      sha256 = "e2fde9fc6664d6f31a3a1543caf4605272dc4c679377fd1f1ae29fb0c79347cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/pt-PT/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/pt-PT/firefox-137.0b6.tar.xz";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "491fdef6972a2855c15e26b7285ab1651a8fdab5d98b56b37186358d93701843";
+      sha256 = "d8e1be42b0291b772b7edeaa15d870b56744c3116022090bacd762fbf8dc3e6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/rm/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/rm/firefox-137.0b6.tar.xz";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "571c8fe19c75157d5678a7333616e61aca70080e1ea7a5e5c77922038c3435c1";
+      sha256 = "c7d785b2cf9c791a928543ce22d7dc3f06fd580524fcf070aaad904bf42a5bd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ro/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ro/firefox-137.0b6.tar.xz";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "84f2013cb95516bdefb207db99f991850ccfe88e359ceb6442c09fa82223ddc6";
+      sha256 = "decac362ddf1a07e7a3ad193de14f642279d84832117634a2ecbc46533099973";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ru/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ru/firefox-137.0b6.tar.xz";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "7fd44053a0fb27c875fa3c3539e5c080a05b0b03de4a1c3b9c728f2f2cb24aed";
+      sha256 = "e600fa525df151b9e7b9e692bfc95a3c6078b46883a55193864b0b6246f4651d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sat/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sat/firefox-137.0b6.tar.xz";
       locale = "sat";
       arch = "linux-i686";
-      sha256 = "da1057894264f337c201f66aeea2905bcc50ed807d5fb81c3d4beb2ed0f9ff42";
+      sha256 = "1d2068ac1888872aacccba10561b69db7371438390ee08bcc9b73c5dc2dcc8b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sc/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sc/firefox-137.0b6.tar.xz";
       locale = "sc";
       arch = "linux-i686";
-      sha256 = "7c426a05ecc3c5044b6247898644a309e655694437a97e0de5705168e5b4106a";
+      sha256 = "7efcd4ad6dcf3ab1973a7b6430c51d1a5343acc9a833dd2d35ea5228bd0523af";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sco/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sco/firefox-137.0b6.tar.xz";
       locale = "sco";
       arch = "linux-i686";
-      sha256 = "0e8bc32601b0c0faa0662f1ffcdc3f9ce9d3e5f6e75ebc3b29261aa3911e4b2b";
+      sha256 = "bb72465089a59e0d27067992861e8086e5d698b886dec4b0610e1824c791d501";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/si/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/si/firefox-137.0b6.tar.xz";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "c74b9f53fa1288b123af2241863c69a084c6a0b6f00b5f1ee732e856ba30ee7c";
+      sha256 = "b133b9358c477abe5e4b92c21acb537a2a46f022e1a7249589d9118b99eb4ac4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sk/firefox-137.0b6.tar.xz";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "91a1c8a0309ce30e3ed111aa3a2ad20923b2370e20fb2b241d97a708b210415a";
+      sha256 = "e0ea66f20043bb0346cdf2610fa2936b6a7d03413ca36d9afd879d937ee447cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/skr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/skr/firefox-137.0b6.tar.xz";
       locale = "skr";
       arch = "linux-i686";
-      sha256 = "291dbe0c430f4c5005411f38dc15f204f568ab3eee4a1163597ce0858d37c3f4";
+      sha256 = "f17104cc5879a894eebc08d976bca0c62db9f680d2e9ac1f238424bc47e7af12";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sl/firefox-137.0b6.tar.xz";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "22435446b048d600b578452afe218019829d57d7aa647a2cc1f35e2ad40f863c";
+      sha256 = "5a6694eb3605ae14dbd6f299bd13570d2f50d56db7b30a688aa5ba33e87ac4f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/son/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/son/firefox-137.0b6.tar.xz";
       locale = "son";
       arch = "linux-i686";
-      sha256 = "db8eba85cd53420b0f1f6fe5504e403596b23bffd413b81c4f914555d6ded102";
+      sha256 = "5635d22a384c6c1db61ef80f5adffa79a8285863930d7a7ed7eeec853737c0b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sq/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sq/firefox-137.0b6.tar.xz";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "725d7366c6ac33850e69a7ce7cc0229fb49434a1366094395811dcdd5485598a";
+      sha256 = "401812384f52b3d8924fcc9670cf37adcce115429ca950b1741e2fd53eaa267d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sr/firefox-137.0b6.tar.xz";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "6e7bcf6997e47b58f7f6fa04d1c773bbdaebf6aa9821d39624135bcf2069e2d3";
+      sha256 = "0ccf07222a3ef09886a5f1ef75578bae0b20cfe019d575902fec207c9c81f691";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/sv-SE/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/sv-SE/firefox-137.0b6.tar.xz";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "e727fd795759e1aacc81f55d9458c6fb682c0a13352e5ecf4669276fed0ce91a";
+      sha256 = "77e4d7f2681156293477774dcf341ebb89e24a3e3d8658188efb44adb3417467";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/szl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/szl/firefox-137.0b6.tar.xz";
       locale = "szl";
       arch = "linux-i686";
-      sha256 = "620f7b3e586e30d668f3b29461d884aed379e7f330f24aa3086434e59b194de1";
+      sha256 = "09063d348f0b3206c75fe29c9f654d7da295c0f0ff77a770da5822797c519074";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ta/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ta/firefox-137.0b6.tar.xz";
       locale = "ta";
       arch = "linux-i686";
-      sha256 = "b570ab5e64b307bbee1dbb9b938c20ccc1d76952cf39762ac56175882e31471e";
+      sha256 = "0444cce6efee10a02961f2f1a5ae6af69f9a8c1cd9a3c0df325ba3b10049f079";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/te/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/te/firefox-137.0b6.tar.xz";
       locale = "te";
       arch = "linux-i686";
-      sha256 = "c9b5b54d7a673f0e90577f6f550207192d6ebf94af38bcd7ad2071d81240beb3";
+      sha256 = "439bbf0c8465085c60c539870aba3d8e888fd26357d25733eba0b775d18f6fd6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/tg/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/tg/firefox-137.0b6.tar.xz";
       locale = "tg";
       arch = "linux-i686";
-      sha256 = "43d6afe4fcf89112a177cf104ea03c2a4d9e381923c24055068a830b11adf435";
+      sha256 = "59f1ce756429fe635dc219a4202e3a72eb383aa3cfbd3b679343e9657644100c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/th/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/th/firefox-137.0b6.tar.xz";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "6828e08da0a5773ab9e18205243396086bc96bcea322dcc94abb1725e0057d57";
+      sha256 = "00e1b02f5aa14f78abf3ca7dad3255cad6b1d983e6320ce49a884524e8d7e612";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/tl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/tl/firefox-137.0b6.tar.xz";
       locale = "tl";
       arch = "linux-i686";
-      sha256 = "435f351bb95a60fba1a2fefe46fe922db867f7c72ca08ffd2ac7c75670704405";
+      sha256 = "8d850de8ff86c46ee2e3f532098a296b5f906538001b05fb2d3e60783626b8f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/tr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/tr/firefox-137.0b6.tar.xz";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "41267a794139645a9dd517133b4f104d8931c60a91ba27acdd6f7b5e94ad9476";
+      sha256 = "de385475f364f1cd5038f23d74b85e9272fc2bed1f7f753532cfd3b0266452d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/trs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/trs/firefox-137.0b6.tar.xz";
       locale = "trs";
       arch = "linux-i686";
-      sha256 = "ae8d6c93d6c3f4b4d20dcd952e2ad7d9a9d7a89bab15f5d65f37453ff21326a8";
+      sha256 = "e6c8623b3e4f24839b29f984b10646c9481d24ad04c90c55627cd3221c5f286e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/uk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/uk/firefox-137.0b6.tar.xz";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "7170353aad6f1bb2b2b513b8e144352e964a68b89a096b0a648855eb8cc26bd6";
+      sha256 = "d52c3efffd4f7942b91a5933575b2dc5afda04ad0002a7420f0043a4b8a66782";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/ur/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/ur/firefox-137.0b6.tar.xz";
       locale = "ur";
       arch = "linux-i686";
-      sha256 = "d9c91e4604f85d93455cca4d3e199dd8f0532e9b033ff67b041e3105a0119d27";
+      sha256 = "7058c33f56541841f27c464282ff629469dba8bfc33357ceda14104015f13339";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/uz/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/uz/firefox-137.0b6.tar.xz";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "f98eed8bc4309d978239094ec5a927ec8b59512c4aa71f20330ab5699214c060";
+      sha256 = "62955d9fda017cb1f745b80f69d525c9eb1edf5c5697cd6e2e4ca079874720da";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/vi/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/vi/firefox-137.0b6.tar.xz";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "fc6194f687e3c312092d563b57fbb0b153447ab91ee65f2bee07fa09bd9de67c";
+      sha256 = "08ab01618dd3bdec66adca1d2a00512cd637977505a4f2eec98311af094f4245";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/xh/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/xh/firefox-137.0b6.tar.xz";
       locale = "xh";
       arch = "linux-i686";
-      sha256 = "446d3d446243cfa57e9291d5512ab8f5b8d82ca4e49f752a75e256f38c674323";
+      sha256 = "45b0969e970a669cfe511279c9818047b667e0aa21d76e57b46bbe2f0c1adfce";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/zh-CN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/zh-CN/firefox-137.0b6.tar.xz";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "ec6ae63aee08494f0d5e01570c6598e7597f481664c447e8bfe408bb913c0bb6";
+      sha256 = "d6b74ae8f3619ad0462f96fb1797dbaaab1c108461bd2e92baf494333f4407d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-i686/zh-TW/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-i686/zh-TW/firefox-137.0b6.tar.xz";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "4a1515fcaee264c4366c1fedf04f269a05179529e2ddaf80ec042e4f1ca72018";
+      sha256 = "6a062e3657df111ceb9eca3760e9967e469b23ab9753b19f2a957f3e9f53db6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ach/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ach/firefox-137.0b6.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "197863e7328bf34c93899c1ac2089973e7ee839b31547ee0e52b7d0278998547";
+      sha256 = "7a5796465890c948945dd6ce1bfd6c8291022e897b5d4e93add7b204a9c44c6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/af/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/af/firefox-137.0b6.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "89f49c743288d758ea98b934b0895f3c33fc98368ac2f7d1c84464ae6cf6388a";
+      sha256 = "b78a6baa55c1d98585f05f6f82676cfe9d3166777952411cf23b338966403f6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/an/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/an/firefox-137.0b6.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "414837fbfad58b58f0492ec8f89ad08b66de71ccf0a04513ed734cbd11debe6a";
+      sha256 = "c2c14f27339c5177064249df732b4097be1a12258871c11b715fba5781825de9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ar/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ar/firefox-137.0b6.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "c60f5922f698d6c6e86422f6d1df34e75e414532c399ca9901990101cd7f8e0f";
+      sha256 = "2a203c40fe8258c940d81a4785bc95eb842c52def883361736d6945d09a719e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ast/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ast/firefox-137.0b6.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "6cc672bbea81f5249a64de28a3d8033c71baa9072fcc1b92bbe6c0ca8f440179";
+      sha256 = "6973246010beda73b9258b999dd8d5c8e0b9d41e02761051e711ca2d30678f0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/az/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/az/firefox-137.0b6.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "59fa45a693ac0c3f5b470cfde2c75329407333963c8eadda95534db5c9e00d99";
+      sha256 = "2c691eaae5f32ada42c7a2b620e114e6608423d4f95df5564344f118f5e31071";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/be/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/be/firefox-137.0b6.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "f0c638edc53d68d74fb7daeb9265291365f175ee7db6fa580762136ae03fe0ba";
+      sha256 = "48081c122cacad93ca447513a9bf2076df5989c375723e0badf9953affe3d1d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/bg/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/bg/firefox-137.0b6.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "e78da05135b0d58143111ddea254c456004082d2475ce26a3e163efff2b06532";
+      sha256 = "f1707c676c88bb08db439d52ee4a1d4ed4c24e1435612940c83453fd2772b58e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/bn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/bn/firefox-137.0b6.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "f3da214c203d3f4745e92d39f0d2c50c803d3440b51056df4e5b70e5f85236a9";
+      sha256 = "95ccccecf75d99c0c441659a900d2a9335adbda2b85d79390dd2ac499c8587dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/br/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/br/firefox-137.0b6.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "86cdc36d6d401cfa01dc3295568970c8dfb43ecb771caefd7fe05f26c06f68a8";
+      sha256 = "8f9ba56499ee23896e6a11d53e1e124bf11912a3c5b8176d08b8a5706588e480";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/bs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/bs/firefox-137.0b6.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "ea054d2a9e96267e2bb9a511679b01ca051e7943f4d5882c0af5748f8d244483";
+      sha256 = "7da73875c827aed91383327cdcd1e2b8baae1b08155df6e4daa178dc93452ed5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ca-valencia/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ca-valencia/firefox-137.0b6.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "2bc3f6b2de2631f9af6feef4364ee9477fc1a5d7219830e227d4f1c6bd49dadd";
+      sha256 = "2838a4239aa68b12d81634cac453fcb69c9bc32b883a0280eaf2d60c64e2bda0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ca/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ca/firefox-137.0b6.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "543f6d4e3af0518285108ecea5903dafe84c192be83d4869fd7cd5d77b06aa36";
+      sha256 = "490c0b704a98ac81596b483bf88f1651254c9b30394f5d75764e265dfee2b336";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/cak/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/cak/firefox-137.0b6.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "3500cce4b08a7fae4a2afe506a8949f1889d73f2faad36abf6e1afdd46944115";
+      sha256 = "fad5f527958b7389984c741deeff9fb2d874d42b0c2aef1dd600b6c2620f1c11";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/cs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/cs/firefox-137.0b6.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "5332e10644f14925eee6d431555b70316110697f3f15982c5d7793f0c47c2472";
+      sha256 = "2963a71b70bce140de553ad48c4c0bb80895db95a6776ad9149404c70822eeb0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/cy/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/cy/firefox-137.0b6.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "db8101b233e45b05156c743894ea87f7e0ffaa68b9b0559978c047b3aa097fc9";
+      sha256 = "4a1659160d85b260599d3b6798bc8cfd00a074d3293b829ca2df39a0f81e81ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/da/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/da/firefox-137.0b6.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "142da700ba6963eb4863418485cd7b8997f76956ebafb6b001aa870838d4d3ee";
+      sha256 = "285666bd16d901e9c9ff448ef868e53a03e34bf690692fe2188f7f4c87aa761c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/de/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/de/firefox-137.0b6.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "ebc14751dfc4def33cc911af71416b600ff2ea9143ebe842e99a01ac74e1ff8a";
+      sha256 = "069e37c73261acdaa23f2ee628eb00e5a3fe4ae20ef3c090b2f7b1c0891002cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/dsb/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/dsb/firefox-137.0b6.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "467930cca0d25a73987f45761ab4bf054334b83845bed7c934fec52cee3ff4ba";
+      sha256 = "6252530c66ebbc5fcb54e7cd646203b7a8cd27cce9ce86c9be660ac8c413929d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/el/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/el/firefox-137.0b6.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "1a5e54c95fe80a4dc5243bcb55c15ff3f17f5521a93bf87c3770a05c5df5c70c";
+      sha256 = "708d07736d6a89cf0232142407c63fb7377582372819bdd6e41cb1f20313dde2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/en-CA/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/en-CA/firefox-137.0b6.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "faf13802a9b29f78bd31d24ead34e1bb15e287a997d28b91f3794e798ec6b78a";
+      sha256 = "2aab29e4a2ca36caedcc2786d845b2dff36ba3f16b015867ad556ccf362056a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/en-GB/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/en-GB/firefox-137.0b6.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "30a0f5c1be21fee133b124df4f708ff3e9a6b208617405c4a7350819b1c16c4c";
+      sha256 = "b9c953b3bf0d40b33ed7dc6b91607da5474d139d4f2033133f2a4a8d0a1327d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/en-US/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/en-US/firefox-137.0b6.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "130789fe8cf799fba90ae8116d5c71655f65c8cf1b6ef4ddb58b5cb8b0fd89e0";
+      sha256 = "5eb885dac88526d00d9988d4fcb5c89a5172b230b077ebde533aeb67647805c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/eo/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/eo/firefox-137.0b6.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "07c62c4516f31901664f821543a7fe47e8ac1f260a9ddc3217b08db4fa75e1a7";
+      sha256 = "31c1dc57edb4cf3fdb4dda4654eae85ad4fb0d2942d9d68cc76316e741ff45c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/es-AR/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/es-AR/firefox-137.0b6.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "3b0f2f3d2fd55749118d26995cc7e16ee8e400effa04b53e25cc08da4cb834f6";
+      sha256 = "58f31adc15255f0a4e547dab12f905d75ef6340952a2e49e7c16ca55212b4aad";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/es-CL/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/es-CL/firefox-137.0b6.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "4c785be8c308b15713a1d206e5be8e4329ce8ef968baf4e58e123c0c686ddbfb";
+      sha256 = "83783edd0ad858b0e58bab40b458918c233fbb6c83da0c2b010f8db991f1e397";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/es-ES/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/es-ES/firefox-137.0b6.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "e1d20e968e33f9765c3a37c21477d12f414692b950d01db03ebb15d91d2050cf";
+      sha256 = "9c96c3df27fff36dfab116fce437e55dfbbdff972525739d2d56168a408694e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/es-MX/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/es-MX/firefox-137.0b6.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "35a59aa85e8b6ab2fbaf2ac97df0e7255f89ee25bf6198f08b57ab7cc9d43ae9";
+      sha256 = "3efcff320a7ccae7321358852998e0a8d630e0a8a6eb8dc7d47da929b466b9a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/et/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/et/firefox-137.0b6.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "560f86d2f4986462e922960caa0cd3cd8624b500d264071a074284eb7001bc71";
+      sha256 = "acdd40eba35319f73f745d0e836be32ec962c5f419cf755587695e706a1871ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/eu/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/eu/firefox-137.0b6.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "6422ab1fc320dd828ae97dc310ef2331a7d2c95a855e98fbd989d31b1da08cf2";
+      sha256 = "61bb43625524d0dbc1608e0245a220ee5e97162fdb68202b02a29402cc3d58c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/fa/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/fa/firefox-137.0b6.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "7fa8dc4fbb1e5b27d900fd5ebce7a1bdacc59415583e19a27bf6a48dae7942cd";
+      sha256 = "e0b326a6936ed4d8bb16b9ebc74bc6f76d4643284205c3b3fc7881df398e51af";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ff/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ff/firefox-137.0b6.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "9362127d1fb8ce3e818039bb6ae6c01e14fdb3f911a82a5fd57b7be8969b5a46";
+      sha256 = "6783c8adfc1f9ac8a28dc02f2448e52244b1af6eb7f9d53dc8f3f815dd088024";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/fi/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/fi/firefox-137.0b6.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "1ddb53738e8b8137be2ccddf4f879f06453047b54a426916d9f013d17b69f553";
+      sha256 = "3060891b615f7483b4da0612af5296c4164363f6700493793ac77cc6c754f656";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/fr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/fr/firefox-137.0b6.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "5230c268eec8012b448c4e165ea7fec7a2af625bbc80de9a1977718dc6beb402";
+      sha256 = "5d733f52caac714901f88f1a205dcd4ba9b53312bc9a29fcc9c00c7448476d03";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/fur/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/fur/firefox-137.0b6.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "f69825d75c9f5b917f727019f3a9ee9c7cda20b8fc6a8e3e03df90090fd19411";
+      sha256 = "32c20ce97bd6431862a63be82c68c2125ee52a20f45c1eb56cac8125ed38525b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/fy-NL/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/fy-NL/firefox-137.0b6.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "2aa533741a395e90038f06f8a7f34448852286b3fd354f1b489e07dd0a065b67";
+      sha256 = "497574e80143bba1ea879605694fb4d50cae8da61067fe7fe063e20d5d4cf300";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ga-IE/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ga-IE/firefox-137.0b6.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "f6f3a384808e5c38d1846c7124df2837d8758b28ec8c24a1156a9d07fbfe3f61";
+      sha256 = "b5cd7cd1bb350cc39a7c2e9845355b24fe032dcfc3ffae6d932071950e18ca3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/gd/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/gd/firefox-137.0b6.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "1563c397cef3fd436b73c62bda7b4797410d92dcaf4ff77475dc4b8755f7bbc6";
+      sha256 = "791e8732e9e782519632b5715405f7a85e006debe2cb91707d94d8b0e7cea5de";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/gl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/gl/firefox-137.0b6.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "9ecc48f532d8261b91d20d366adec0f0feaf611ac46df269ec6cc131d41d9123";
+      sha256 = "d4b1dbeee307440dcfb1ca59c4fa2f5c1734ff0cb9983bf1a0e8408c2da6ef24";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/gn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/gn/firefox-137.0b6.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "c5334c49a6d0ad5671ff6aa14147ff8f5df045af39a832c6789bb4f83a0eba44";
+      sha256 = "8766c722263356dd48e70b76f686cfe6bc6c18ee57ad321b11e8e4178f02babd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/gu-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/gu-IN/firefox-137.0b6.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "e4f07cce10a0b439b11caab65e734d704dd1e976b41442b2f8d2a889c0d51bd2";
+      sha256 = "95aa5198c1225ae5ce627dc9ff072e556063cb76ddaaa1576d5b5ea458d2537e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/he/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/he/firefox-137.0b6.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "c28886856cff5df55b739a01462eeb32601a1c1fc3c5e093479b56b7775ea3e0";
+      sha256 = "b476e692e129171e5a233fc2c188aaa4b888d363d8559cc042df82c96a72c756";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/hi-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/hi-IN/firefox-137.0b6.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "95d30cd4720cf0e74952b7fd33ca88cb3e9da16cbaf7bea19b5ec0932b2d89e5";
+      sha256 = "beff1c19eea610d49d22b6ae83496f798c7ad35d25f1cc43f382a4fef62acb14";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/hr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/hr/firefox-137.0b6.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "c60a945a495e151567874a79ccee3123f3bcca05f9e84168000231340f56b0fd";
+      sha256 = "4eb052c8353b16e9e64e65ba978984246003664b9fa436864ca7315abda87e34";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/hsb/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/hsb/firefox-137.0b6.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "890412ab8db4acfc62d7b6c598b61977cc0e1506c8e85f67792b6f45ddaee308";
+      sha256 = "c01baadb75d57fad9b4f7bbf4589ce08e57fdbfca2c120133b04cec029be4dc1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/hu/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/hu/firefox-137.0b6.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "d80b0c14b6174c70ecaf2ddc80ccd820dca120b64fcfc4f296b4c907f6bb5198";
+      sha256 = "94c62678f0c39ca596cb5ff77a31ea5d5b3bbe84edc110b9afa1dea7300ab6ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/hy-AM/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/hy-AM/firefox-137.0b6.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "4c8eafe4614ab007b197b245c444ce1785a46ae85c05215b5355b6c7dd24b6b5";
+      sha256 = "9d4a82e10524bd43a9e5f9ca14c194de6537bc8b2079ef590c2c4326240f346f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ia/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ia/firefox-137.0b6.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "b4206b4fe5eb2b2da356652736f658810b527f1665451c4bb69840a8e25b20ac";
+      sha256 = "a7253d78165e23cd2793f82e712309d24f14bdbc2d152d2521b7b586ea627719";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/id/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/id/firefox-137.0b6.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "826549e33723a21a3c33282f147277eb1919d4b498066dfb4c549c0558316479";
+      sha256 = "166af635446ab9de74df39c5481dee679461064f65132feea42c884947244c52";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/is/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/is/firefox-137.0b6.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "9017999ca7d0d7667ee66bf857bdc56c961d8fdd8557302d901caa4620e3af44";
+      sha256 = "1cb672965320c18a6b2d6a35c68508ab141cf051014946f2c9c68301e472ce34";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/it/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/it/firefox-137.0b6.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "fc942251f46b5798881ecd5cc07b7fb9b3a966ebad01405586ef69d40ee324d3";
+      sha256 = "1616dec9465ee50eaf840c43bd1cd415a5a27d2d7b14aadf7bcd1d70fca629d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ja/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ja/firefox-137.0b6.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "c9f2b0309a20c4cdc6fbb9e5cf87ed4aea5e88c4960bc629fe7d319757f27736";
+      sha256 = "5ca1ea9fb99db023261d1c727863d905714bc516910029e150faaf97001b6a5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ka/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ka/firefox-137.0b6.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "8dcb78f5603f00dc9ad89813d0b97c5e4656757363339c9043d156bf331c45e5";
+      sha256 = "78cb08c44fa305f9a383db10260b29235009d20181dd86392417e9077d2122d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/kab/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/kab/firefox-137.0b6.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "93a0255e954771987488cefbc6a246117b896f146124520e4e7a47a756f92484";
+      sha256 = "c2d26a4fc24d44b168d2dbbb1d9a85ddebb94554c67cbe41fe977da297e99b77";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/kk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/kk/firefox-137.0b6.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "74b69e966cb72e550e4a09ae6b2620d8a2af0a3e253440ab9c9d32e0f1b0e460";
+      sha256 = "019707c8eb6aada0b8fc27b36c897bdf2f9e8a35fd5ed90fa30899d68fd3ac8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/km/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/km/firefox-137.0b6.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "525346087283c73434dc317635f423cd5f82d4fe32cfb147cb3665d43306c4ad";
+      sha256 = "5afef246220cf2199afe114d9f5548c24a20103b89122d3a286f8b733aa716d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/kn/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/kn/firefox-137.0b6.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "4df85226a2e66dc6b406eba83fa15e7a51a09b2665609604c4841f608dbf0e84";
+      sha256 = "b58258446c918eb6d34087ffc5cc8c1be0410f20c8d88a7823f10bace38381cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ko/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ko/firefox-137.0b6.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "0d535bd441edd4ea8d2396153b051a58a3c03ad09d67c8b057fbd0b04ce2f393";
+      sha256 = "2c811ae027abf0ce5d8e25659d07dcff91022d32ab0cbabed9862b9f0ee1ddb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/lij/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/lij/firefox-137.0b6.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "15bea8dab6f39104c64bee6276fe03f9795bcdd91b0ab695e8f269a54a3f8009";
+      sha256 = "398d55a4e33b473f749248786c3858b8b6d63de995a504b1341c410e6762a3b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/lt/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/lt/firefox-137.0b6.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "632899c33947e5f26285cc73268ee9941faffa59e675a55d394f7c295567471b";
+      sha256 = "af53add447f2038cbbec99b82cfcf56a9a434944192a6de90df54ac3d46aa51e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/lv/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/lv/firefox-137.0b6.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "aba8014efaf15fc3cd1001b96008c3df349cd5e0e2906a38461a79f6b249d53e";
+      sha256 = "4082e8f903b89cd791e509b733cc14691c17b12217edcb577fe84ef280483869";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/mk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/mk/firefox-137.0b6.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "77ac2e775190df88cfae22ec576efa20b930fb715ed09746508b2bb872fb238a";
+      sha256 = "3b9941cfeae2770475fba4311eb6ac1860dc57dadd691d6df13a5314ff77bd01";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/mr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/mr/firefox-137.0b6.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "ab79a2a7a4a5f48cd58284980fb3f323ebcf2cae041eb4ec47b0204161c479c5";
+      sha256 = "6edacac4669949b71083b747e2f804299ee33fc3fa41218717934a21194a7b7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ms/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ms/firefox-137.0b6.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "b155e4335c049b3f4ea980a30dcd3fb55839e81c8e01e467949787d72155b093";
+      sha256 = "a0e8b47cc6da3ea299e68d2758dcb18ecc09eaaaab2484fc69ba36c3fc35bd5c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/my/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/my/firefox-137.0b6.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "1844d11cf05303df84fd00fcd3c4770ea0423f23bdbbdd9766c401dc0d099459";
+      sha256 = "d8e08ca39d062b9436556e70e6760a2565b2d71e7f8a72d0298d4275cd8a3a2d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/nb-NO/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/nb-NO/firefox-137.0b6.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "1af0747deecc558c6dba0850db195a03f54d0e8ba7b92ce64dcf6be2068271b3";
+      sha256 = "793e5fda5e689e61b4bce2e6b5e91cb05253b92514e3ae4f1b304cba0bfb834c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ne-NP/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ne-NP/firefox-137.0b6.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "4ace450b37b35f0e1faca6548442d21a4648792a9d3fae435e7d5b160f8b157f";
+      sha256 = "6880400372a66966a873477320d7ba001005b91eaabd77369937c70251c6370b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/nl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/nl/firefox-137.0b6.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "b444116237fd17e2a1b1a6dbd0b47be4130745c3609647f674ad4e21a7f2da8b";
+      sha256 = "03c68d962dd738ca1fd0cac1740509a15c650e568687287481004598a31b9e69";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/nn-NO/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/nn-NO/firefox-137.0b6.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "e729c368623f026f6a857ef071c74fdf82c5396b577c8a8d4ff99e32a5b8022b";
+      sha256 = "8625fa7365594311f7241ab8c4b486d50bd9f621e384c5799f773b8e60563130";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/oc/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/oc/firefox-137.0b6.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "0161700e7ea6a551c91dd29ffbe43285851f9fa7ad027193424fed0e254c340e";
+      sha256 = "85eb553c1439f15fc1929b57e9fc1536ea8560d79d23f9fa3a7cc95d31dfedbd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/pa-IN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/pa-IN/firefox-137.0b6.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "c119cf710e814e079b4d2be486d17aa6ea956b0d95553e36991bda76f076147d";
+      sha256 = "d0bedc73f91c0e44794cec1ab861001693a6cc3d204318c7f4109b3e94f0a2b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/pl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/pl/firefox-137.0b6.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "d4a35d8525cda9dd022f5b4a9cc8d3cc93f3a43d12b68054b2204d1de0b7bf87";
+      sha256 = "339cd029c11d82da0f0acd151d5e8feef2f8b5737c73b487e5e78291465dff27";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/pt-BR/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/pt-BR/firefox-137.0b6.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "a2242f816273d8eb525f490476a3e45d16276392746aa236ac648c97dcdc630a";
+      sha256 = "c9a1e68a3f6a5624ea90f33debaaced5c62b49841c13ed1a552b4c25058e807b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/pt-PT/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/pt-PT/firefox-137.0b6.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "c53cdc9aa1d874002b70b73b122b5dde37cc602409dcb60da353dc12532ad2dc";
+      sha256 = "98b78148bd855edfb22f53e460da62e40d0bbd0a617c5476fe914250e0f2c7c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/rm/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/rm/firefox-137.0b6.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "e4bed3fdf2bbe5f2e3f9b0b4ea45b4e4b07ef28002abed65350b8b3e0c3d8439";
+      sha256 = "8356c3b30a80232325cf2b0140d5914dc0eea66a3474de1414211a152532dd9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ro/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ro/firefox-137.0b6.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "64efa13885ae7a7e06d2b30aa6a5b79f0fef5e065089e7f28d4aba5cc0418fff";
+      sha256 = "51f6cbc71b68a7c289d06587d091ed8109c246b35ac47cf560d3aeff32c7bf58";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ru/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ru/firefox-137.0b6.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "ecee2ae28f476eef566e26221cb4a42d782eda4cc85bf5c16d0ffb92f2c2abad";
+      sha256 = "0c092fb0c89c7f8c967be0cec36478fd99be35667be59c424e86aeb1045b7d52";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sat/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sat/firefox-137.0b6.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "5b248e65af1f69d51c1e5986f6b00588d92c4ef59935c56a3c954770621ad6b8";
+      sha256 = "f8373f3132cdf75c43d2538d8cad716e18efeb8a83c0f5b64c555a3d462a382c";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sc/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sc/firefox-137.0b6.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "a9a5a5aa3e130b6ce152f6067425e7836e89f73e5bbabf8625dc493a0600eebd";
+      sha256 = "a661d445f6d9f4c2be85039ad14a9afdfe07d83eee680e38a95165ce0be36f71";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sco/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sco/firefox-137.0b6.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "6706619bfd21ddfceb2c394d739e9e65c66b2d3d921a295d23210bb776cbc857";
+      sha256 = "48009b87d29ff7320ad4d3dde6f2f72c00a11f37f88dab1f2325153c9877e8e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/si/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/si/firefox-137.0b6.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "e0a5cb6a4bffb23bd789c077baec4b2a67fdfc88631cffe8541b17359ae281d4";
+      sha256 = "875891e0a17345a1106499e1cdb434d4c165acd475aa064d3fc7fb0317bee72b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sk/firefox-137.0b6.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "ff41eed5b1eb2f65a58d42f97570f725dbd5666082018b083787e987395191a8";
+      sha256 = "7fbc98c8b7b6136a0bae157704b6d7d85e77514740cb8b1e991d767586646ff2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/skr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/skr/firefox-137.0b6.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "63b24bda81d4a4547a2b43a5df66ffe20b4de55cbc60a715273d023bcce26610";
+      sha256 = "a86d9aa34c769e0f8da15cd61f21189f88ceccb4068a8191df7ef8d1a6bf77cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sl/firefox-137.0b6.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "a2c25d2ab8fe326bf53bd476581a4128ea033f78e36120f103d6828091b97320";
+      sha256 = "f330853b608b421972a155c3bf74d4045d3c03fd2b3f6caa35b0368c74814684";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/son/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/son/firefox-137.0b6.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "ba8775aa883f26a1bdb9fe4612f506eaf6550e680457fea37623e9c873ca208e";
+      sha256 = "2ebf5dd2811297c62ee36a8831da3ebcb798ed547e5c53196d6641e53c0424d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sq/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sq/firefox-137.0b6.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "efaa7c52e3cec457b34003c16de04ebaf025870f78841840ef0d85ed90c8b3ea";
+      sha256 = "cc924e7b185e0db977c81eab253c23a8e6399d28c477d5019e19dc5944eec401";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sr/firefox-137.0b6.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "8997214ed474055687e2a865ac4324dd502ba967ee00bba0958e2c88ca30bdfe";
+      sha256 = "a28cbd50734e38dd48046c769904c304b46125e95901b11044cf1947bba99b4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/sv-SE/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/sv-SE/firefox-137.0b6.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "5e9cf67c5f69638fb527e5a31f2b0c1787a6148a9e747ec090a6d8b559d4ae73";
+      sha256 = "3c423d87a789e9095cfa60af0c749c1e34637b5d2f7d2e61e5dfd8465778b14b";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/szl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/szl/firefox-137.0b6.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "2ae2293cfb07de904ff22ded213d5d78ffd3c05e9ea47bd280799f1cea8916ed";
+      sha256 = "2a2bd114706914273c7d952cc8b5c903dd3cd2369398895475301fe0e9688fd2";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ta/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ta/firefox-137.0b6.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "0489bc8fd0de469c8d9e68b3ecc9e77a9b288d4e13a87b795a254fca8c4566e3";
+      sha256 = "d5001e41e3979ae6b821db0b8ccc4b183dfa384f7b2baadbc1c5748e1a43665a";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/te/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/te/firefox-137.0b6.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "921016f88d56f310d6a39dd49fa9eb5e1727b0d3eb6a1d40ab6d3f322b8aa3fe";
+      sha256 = "8f75be75da5de7283d8c2e58965641edd0eb65634d367bf100191aefc95a688e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/tg/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/tg/firefox-137.0b6.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "7db534d2eb3d9c36c908e48dd16bc79680b2a67d63ab5fa0cd7b52c0a61e1e86";
+      sha256 = "4ddc45f94d50a00b10b5ab4c1e8c506258624e0838b92b17946a6a7da4b6c264";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/th/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/th/firefox-137.0b6.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "966fd51c1925cf4bba7a7c595e45ff0b3afe31e8f3edad3632ad2534436b0fc4";
+      sha256 = "b8c952cfe9771674b2e058bc869598446a89f920bd84503f1f02237efcaa8c40";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/tl/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/tl/firefox-137.0b6.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "9685d22bc5cfe498c181600028678a1202c22d8938a1b24f20481a26a4489ad3";
+      sha256 = "5f6582f430714822ea407f217228c0f8b02bbf69da9ece71fc4f307f1d2c58dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/tr/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/tr/firefox-137.0b6.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "5aad5ad77ce738e3ad3d3b317e4d187dd3ce521142d9e43f7a1929058fa745bb";
+      sha256 = "2192dedd542d4a202896804c097e361a382e6fd435ab7e64772760c50ea6fe15";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/trs/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/trs/firefox-137.0b6.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "55e591280b151b6524e96ec86cfdcbbfb0c6f366e10500860c9a7e742a99b81a";
+      sha256 = "3c477ff6b8a5628cf12b122592dff7f0edff88d937ae36ffffea8560ff1f5a4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/uk/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/uk/firefox-137.0b6.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "dcd3508ab3d81f34d39b2063bd67841f33d40b4776a417cf2e8b13b468026fad";
+      sha256 = "145f0ef0e7f44abc67c437f197ffb61d7aacbe398ae499e74c99da29a3577e30";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/ur/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/ur/firefox-137.0b6.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "594fae314994991df25794fa3a7ae232afc2ef3bfe20158fc492f9b368d068a3";
+      sha256 = "558e2222242429849b70ab2ac005213c58804234c6a08f39a6d233eac47846c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/uz/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/uz/firefox-137.0b6.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "a700c3896969e6b6b8092cc32c5ce7dce76b73b70f9d5ab3f083bb685190252a";
+      sha256 = "46735046809e45f8bc59219364faf7a0c237a86e89908f998c60e84bfb19545e";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/vi/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/vi/firefox-137.0b6.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "dcb6c0c57f7ab645345b2baf3ed31df9be4abbceca9c1bf83ef40b7b14aae6a3";
+      sha256 = "f21d89b4fe08e5ad4bbf187c52416976a355e323d537c3783411f79aa26bb2a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/xh/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/xh/firefox-137.0b6.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "fa13433083b7f32961a9bdfbdd10d7cfe579502bcb2470099cf7cfeb5985e829";
+      sha256 = "67fbe7f10b10c5d9e9108b10b2eae9c4485f7fd5cb74aa051b6daa47c30d719d";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/zh-CN/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/zh-CN/firefox-137.0b6.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "cf56d94aa0e51465481cfcce84986e33e1a38813bf88c657ca1c1e265f9431ad";
+      sha256 = "f5e35d43821d49d32c851f921553dce2166374e3a6a155a56a0152250b1c4b88";
     }
     {
-      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b1/linux-aarch64/zh-TW/firefox-137.0b1.tar.xz";
+      url = "https://archive.mozilla.org/pub/devedition/releases/137.0b6/linux-aarch64/zh-TW/firefox-137.0b6.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "1b16421cf6fccb144649e5810ca437bf79d313cc4801acc0d9beb612f1e46c33";
+      sha256 = "9912356b6c9be968688dfdbec581697fb685cb720dfd86dee7641e89542b3bf6";
     }
   ];
 }
