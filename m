From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nerd-fonts: 3.2.1 -> 3.3.0
Date: Tue, 26 Nov 2024 08:42:00 +0000
Message-ID: <359222.patch.d7ec472ee791@nixpkgs.nixlore.dev>
In-Reply-To: <359222@nixpkgs.nixlore.dev>
References: <359222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359222/commits/d7ec472ee791fc5c811f7d2c9306ab7e4086a154
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 536dc87db6ea8ac6cd3c5ea08e8bc8bf59ccfa2f)
---
 .../fonts/nerd-fonts/manifests/checksums.json | 137 +++++++++---------
 .../fonts/nerd-fonts/manifests/fonts.json     |  18 ++-
 .../fonts/nerd-fonts/manifests/release.json   |   6 +-
 3 files changed, 85 insertions(+), 76 deletions(-)

diff --git a/pkgs/data/fonts/nerd-fonts/manifests/checksums.json b/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
index d3d2c4af032b..0cb041a7e586 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
@@ -1,69 +1,70 @@
 {
-  "0xProto.tar.xz": "cf165059645c02212fbdb5a27858056772d12a762468a0971c5bed3de88d0427",
-  "3270.tar.xz": "6168e416a4331e8d59d5436d9a3c8170f98ee044e2fe662cbf1d7bea612f927d",
-  "Agave.tar.xz": "c307d029f638a411834972569317a04b9d75e968a53b12e41c787db064a6bef7",
-  "AnonymousPro.tar.xz": "1e4b7f7c8528c9d43760eacdb5d423ad272f028cad5958e594a30486dce409d3",
-  "Arimo.tar.xz": "20f3bc015e46e4fe9f57cfe495eaa167b796e047df4f98676fe16649aba4ffb8",
-  "AurulentSansMono.tar.xz": "d71be5a39c772a58d2592e490784298753573ee47836633ade381f1eeee39c72",
-  "BigBlueTerminal.tar.xz": "432c4a9080038554a94a46f435cb1aca3d58e23deb445e5c39d2c740a9edac84",
-  "BitstreamVeraSansMono.tar.xz": "5328418c755f076363e46960f311c734c0939167ab02eb718a8fb7bcc1bbd2e8",
-  "CascadiaCode.tar.xz": "5af79aaebec3aa474c801e48aa2cb901cf1e9c03cbb3b6c189fed439e867e6e9",
-  "CascadiaMono.tar.xz": "9672540e8707d221fe48fa5da49aec5a605b2d38a85c9fed959eb76990b33367",
-  "CodeNewRoman.tar.xz": "45d29f5be8add78ae271550d542387f4c98bbbe62e395a3646bc67f66f9d3c5c",
-  "ComicShannsMono.tar.xz": "dc0835a985f19491526fb5773ad7d9646bbdb962cda5076615b686427fb565dc",
-  "CommitMono.tar.xz": "173f5a8fe5bb0a4e7db61ac9a77e97c7b5071b9b2a9f8dbaf8432311518a5f4a",
-  "Cousine.tar.xz": "b8f14c715bdcce4afafd9c4e57acba5b9d5c1c3357f054a505716187ae1e98b1",
-  "D2Coding.tar.xz": "c01665970a43c13b27ea1fb9c85055d9c2369b3f9f2d1b37c08ffeaad7830cb0",
-  "DaddyTimeMono.tar.xz": "6e7dd3ebdb82ee4a5b358801c082553692431e246c996dcbb3a737a28c78e4db",
-  "DejaVuSansMono.tar.xz": "b94bde4d2e9ceb1f2c19b2846c1a9892797e4e15e9594303eb7088534244a18b",
-  "DroidSansMono.tar.xz": "d3910065466618646baf9a621d385f8122c310e29d449462e5bd25bd300e0dd7",
-  "EnvyCodeR.tar.xz": "d1ca4f8bae74e089775a9ba6b2015ee79e03ec0970e76499f56131499524efa4",
-  "FantasqueSansMono.tar.xz": "2d6db874195ac7ec4d9b396a9612e1e342b060d8aef0304b0b99c49c3b9a351d",
-  "FiraCode.tar.xz": "def4b29f7aa0620a7fa12edb28197a2697680b5e21636fa3dcc602e08ae13bc4",
-  "FiraMono.tar.xz": "c0224b12e3da90550bb1c42a9149346326ebbc9f41cf83a5e6c8944e57772bc5",
-  "GeistMono.tar.xz": "0f247f19afece755de1a1b7b2eae38d48023ce4436323ab51f571d38314c6c73",
-  "Go-Mono.tar.xz": "44a4ce529f51dc5f067a10b851acd06a1dc7ea7d6af5ba8a420e057232c8d948",
-  "Gohu.tar.xz": "7ab613fac9d5931bd32d8e5a438ae0cb17536317e171f28ee5ddb8a171941041",
-  "Hack.tar.xz": "89b9023f3f6d5e4b8040022ff29b36faee440cf49015fda163215c922569b5f3",
-  "Hasklig.tar.xz": "4fb0ff16a5e587e65f59e55d08283729de700f0c0bf682ec1bef18ab51264ada",
-  "HeavyData.tar.xz": "f6b8a6cfb0d06bd25e7653c2ac18a562f53f6143eb131195a5fca4dde30d6aa8",
-  "Hermit.tar.xz": "23552caf1b6075858756de2e8f3a3fbb9799b478882f3f7afeefa8ca7f4601ae",
-  "IBMPlexMono.tar.xz": "97e2774a01a151fc2f711f018831d24777472daf0f2822230ce20a7ac227a041",
-  "Inconsolata.tar.xz": "2c9f5a1117e1b5a640287081680837e7b870c94868627766483011ff0b80c3f7",
-  "InconsolataGo.tar.xz": "69e0a42a6e8072b2a084f09a5056e857e9b620afd57d7d07c8d1da2cf4809b41",
-  "InconsolataLGC.tar.xz": "7a96f8cc30e57a426ffce3b844deb10d6325181b28df9b76735308f2d787dc2d",
-  "IntelOneMono.tar.xz": "a016b61e49c395c5b1e5bd2c919ae668724a33f2ef14da3becf932da401a080d",
-  "Iosevka.tar.xz": "1be123fa355a9acee79d19891c02499792f6a4e12ffa8973c6b1cb738465f337",
-  "IosevkaTerm.tar.xz": "b5d5e7b26c76f1cfe97a697716fdd682b18faf9f73883915c2b0c2d9fcc48cf5",
-  "IosevkaTermSlab.tar.xz": "3132ff085ce404a3c065054638f3dc68de27d07a5cc5379b90b2a248877971eb",
-  "JetBrainsMono.tar.xz": "6cf8822bc1ca18e34b06578c7499f380c019e6ffc883eed26df5f498dfcc4006",
-  "Lekton.tar.xz": "2282cb16651a377d5b084486a268189fdafd9067775f1f24ffaf5a36a2459501",
-  "LiberationMono.tar.xz": "9d0ad55cbd83967ca93e940f4951d41b23a44c892d9a4788af460d71f8bb81a4",
-  "Lilex.tar.xz": "a2720d1fbf7ebb51b6a0ab191de41d96c7594d61f02c582db2249ea30c1ce263",
-  "MPlus.tar.xz": "5c60700788b093e0bfb30b2f59b52397f3fdc2cdf2b6fb9307a58b61e7ddfe74",
-  "MartianMono.tar.xz": "62484ea8f66ae3b75610b89c5d3258f8610844fec6d8402239c27a5042dccc7d",
-  "Meslo.tar.xz": "1abdaf5542b75a51d75de6373148a8e401b28eda88e6c90f243fb6114fd659ea",
-  "Monaspace.tar.xz": "e5d2e8180d5df1fe473b598edac5f67ce38b1d906248936eb386dd332a338346",
-  "Monofur.tar.xz": "eb035bfb09043db2278dd6f95ca956a7cc42a3e6cc30910295c51555b2e8ff81",
-  "Monoid.tar.xz": "c7a5ff556ff4aad5381e8a57e0d17d79c591e1267f0a9c271b09306ac4581aba",
-  "Mononoki.tar.xz": "eb3697dd13c5e50951023c0768538a2f70e1e4f22d94800a45779a6d1b49f7a3",
-  "NerdFontsSymbolsOnly.tar.xz": "b7a3eee24d2b0910f3a07705f1e053221d2535f07c5a13614c4dead2620e9978",
-  "Noto.tar.xz": "4be621219ff5508c4176487b4fdc8cd0f6d8d8fceeb935f83df11a49dca3096f",
-  "OpenDyslexic.tar.xz": "96d43a8c53173b992537a1d34ae984f65a8999b7c8991a02c17d4b77497581fa",
-  "Overpass.tar.xz": "fcb796892b105c98ad05a29f184f09a02038970ff6a95f8cda082cd1b1b08cde",
-  "ProFont.tar.xz": "fe3bd035d43b943de17e6e0da1dfb0bd1dcc1b319e10c5e5925ab70436d48385",
-  "ProggyClean.tar.xz": "1a58c57b63f380441ea07d44780680844afe12dd299651b87db59f9f311702d1",
-  "Recursive.tar.xz": "e5f7db6999bf6dd6501d8933575caab49827486ce774c6c35a6e411da8c6cfba",
-  "RobotoMono.tar.xz": "3ccfd4d8d625c708e593e46ea0404536984f69f11c7a08b5a59eb9bbc9dfde3c",
-  "ShareTechMono.tar.xz": "dbcfa99f4d41f05e4b59eb2197873515c035eff1a68800bf0f43db471ef7ba57",
-  "SourceCodePro.tar.xz": "56a43a2729035f7fec17b68823a7db9ea06fcf9ec8d0b5e70d73ab79488a1b21",
-  "SpaceMono.tar.xz": "b6b9d7c604cc55d2c6859ad098371dfbfe540eb2d5aab4faad21f81149659338",
-  "Terminus.tar.xz": "658cc9506acf89b5f5dfc6b55eb9899b782dcf8d89f3d11c9abb2c4d52617f12",
-  "Tinos.tar.xz": "21b43c2314614733f5e9b4b4f3117edc3986d2b0f2a33409b111cc38360e8391",
-  "Ubuntu.tar.xz": "6a254d48c837974e7c43fb92124e8e057c1d4b31c9ebe635f5c562233a24f3ad",
-  "UbuntuMono.tar.xz": "2b678521c5c8a963ba2c8f7846e21df4323838c64d70d59cb1ff38124d7f7396",
-  "UbuntuSans.tar.xz": "3ef8c7ca298d5528cf4296298ab67d7c5c2ba00030735db4851cea8f52d8444a",
-  "VictorMono.tar.xz": "aa1b09dca861a306cd24c2c47fded88b63ae833ff0e815dad3642465583e300f",
-  "ZedMono.tar.xz": "2df9c9e54e5a2bc19c2ffd1df7ee283e02ba2e9a5fda1067b4884375ae4b0b7a",
-  "iA-Writer.tar.xz": "85b0b39b30a9ddd89462b0a7a732b461de04f667dc01a5e987bf0c2accbb576f"
-}
\ No newline at end of file
+  "0xProto.tar.xz": "d72bdd83f02a9071d4bb0acd38a37fe687a47bd29189e838edf847ed39b87e10",
+  "3270.tar.xz": "304010729a11da9bea9f2f1e35e84f4f2240cd8b0ec2a315ef3c1af0ba3af185",
+  "Agave.tar.xz": "2f7939592934ac02ed74e90556a7e13e95ca621b6e44df31db729ae6930f9cb4",
+  "AnonymousPro.tar.xz": "85798dd957cb18837c387ca7fd43044a62830a58860d24e7bd315fc10b5b94f6",
+  "Arimo.tar.xz": "4abbf467968a0f31bb3ad8da7ecd15117cdc8265a67a793e5b9ded6437654ce7",
+  "AurulentSansMono.tar.xz": "b1898e9bbfa1cbea8fd514b151ff4bb572d2562234e942408a9ef90dfb14075f",
+  "BigBlueTerminal.tar.xz": "44bf48101c6c31f6777a42430021681cf54c2f0699f1357a33c73c8788c5aa35",
+  "BitstreamVeraSansMono.tar.xz": "0e5c4ed24358be59a8f7268f3b7352d92f5f19894cdbc62e3c0d91af16250d95",
+  "CascadiaCode.tar.xz": "86ac1e16199fe9c3448a7882e4f3e90c11c27396fd4771c552661648e3d18f96",
+  "CascadiaMono.tar.xz": "29e494f00c6ec0bbbeba031cb69f30ebbe4cf46945d341e0347aab7073049bf0",
+  "CodeNewRoman.tar.xz": "b032b5521c070076148f986d861708ed142fe19f2014a9f248ca4d0a43e9cc8e",
+  "ComicShannsMono.tar.xz": "cb3667e107e265010566d05e544170b57eec3808f33b0c1790b3b1bd069690aa",
+  "CommitMono.tar.xz": "aa7f15a591374a04379223a0c224cd66a7c98938e52cda306311681cc51a1c22",
+  "Cousine.tar.xz": "c7ee3224ff34c69fadfe947d5a9bf349952206cf8e0708564f7cf3d49095d4d8",
+  "D2Coding.tar.xz": "cad0abe4898b6d9aa12d28c4383ea7260eadba951b6ed9d347a524efc234dd1b",
+  "DaddyTimeMono.tar.xz": "8a4b6f1fda69bad7dbf102059416998caa5a870fb413c49e88d64ac2912a93e5",
+  "DejaVuSansMono.tar.xz": "e02d9dcf740b6fe72288ece5ea235a78cdc3763502b2682d7659c7618d4400c5",
+  "DepartureMono.tar.xz": "45dca8cadd11f6eb289c13f66be3ad7fbd525504168d3c0931d57c8ad56be909",
+  "DroidSansMono.tar.xz": "1e2b79f888e4d07617857ddae0f82ffe07b65328fc0664e9a94bc0fac1aef888",
+  "EnvyCodeR.tar.xz": "be99355fc93e9c351a4c70d7713c8f4fe038a65ac72f7ac9cc5550bc52734b70",
+  "FantasqueSansMono.tar.xz": "947166571476762b8e9b87a6b0532f9eab29147dc9e5d15aad1b7983229328d7",
+  "FiraCode.tar.xz": "7c64c44d7e530b25faf23904e135e9d1ff0339a92ee64e35e7da9116aa48af67",
+  "FiraMono.tar.xz": "d23c8db9d53397606bcfe6593f576abb12dd8e3d0605062231e391e2719e92c0",
+  "GeistMono.tar.xz": "8c5cacfa8a1fe276ea4ebdbe3b542ce71a7144c04a811c9f210faa401b436b3b",
+  "Go-Mono.tar.xz": "d3d2a8ec7f30513e52412f8907ec4838fd5843323b9e2a5a841de6531aff9a3a",
+  "Gohu.tar.xz": "da43efcf1eb53dc1773938861a9f3fcb19b71065a6a5bb0295e6038e90545027",
+  "Hack.tar.xz": "f797524e4b99191a5f35614c6fe48e96f7b8872712e2943a2aaf59cda086e909",
+  "Hasklig.tar.xz": "9cb2f02337782dd5eb1711f9890edaeea3d59eca00dd7ea3810c237336883fe3",
+  "HeavyData.tar.xz": "a3473e58cf5a7469a511dfdba2935611945e5cbd2f17d09a361c1ce19a30df0f",
+  "Hermit.tar.xz": "fddd0ada8ab3266042d4f6ddb3dd7a9c652c15ac80eda35097c3914281e14db0",
+  "IBMPlexMono.tar.xz": "f7b420dae1361d347858c78d6d48e385bc644e32781cc21eb7dcc483c3682eb1",
+  "Inconsolata.tar.xz": "d843486d7bab95ccf06c6c17ef03773b2dc5b284602b3926356a668c49be565f",
+  "InconsolataGo.tar.xz": "105963a2025b4cb96798d1538f38aa65bd13a856cda9941ce25c139959eccd03",
+  "InconsolataLGC.tar.xz": "442501cffb407e11539fa9fb4714253d779dd0508c0257c42eec187f11a18b13",
+  "IntelOneMono.tar.xz": "0a5287b9e24a9adce148daea25c04242ae65f9bb04e3610c8374eaca7379ec20",
+  "Iosevka.tar.xz": "01b352cd732b36d24fb7b0f2b331ddc34c2a39155af6e7a42bddf2ee279bb25d",
+  "IosevkaTerm.tar.xz": "5ca2a43d1ed2a0098fbc9f87e7dc89c6a13d0399bcb82f09359fa141f9afb70b",
+  "IosevkaTermSlab.tar.xz": "c8e7e72b6652adb34e4f0af20e22d1eda06368db3a6ebab5194d1078944ea31a",
+  "JetBrainsMono.tar.xz": "7d171ea3884be22fc08bf1a1aee640a3dc93f031989c27f6f9ceb30a6a668de1",
+  "Lekton.tar.xz": "2f83aabdf69d1ae28e9b60ef3777e572aafc359f32c8eae7a6278337f1364014",
+  "LiberationMono.tar.xz": "cc2d9a78c88c91875d8fee10d7d5d67ee9f0687ef004fd61bee4e7a1ecef700b",
+  "Lilex.tar.xz": "1f4d1c13252f12e9b09e09f881ea21a77645e1eac3472604990b3a11deea78c1",
+  "MPlus.tar.xz": "55d7390e8b45fc19a028dd93d42aebf0fe55fd85321940d1be13a5f6fa592e76",
+  "MartianMono.tar.xz": "7cad96ae914fecff010fa438276a99daf984044ade8b473049b3b63f771a5603",
+  "Meslo.tar.xz": "6ad716ed719e2c97794abd5856a90c6131c406606b249debdc83b04ae11f4cb7",
+  "Monaspace.tar.xz": "faeb907827a2a07ae64c8fa1a5ca48cd9e60c9084a24c48d779a30cf6bd0693a",
+  "Monofur.tar.xz": "9dfad24a7debf0ca56db2465e8bd5a0a28435945c23e2a831bcd111785b57480",
+  "Monoid.tar.xz": "51765143936c5c5078249eb77f2dc862f0d9436328c4c698918b276637d5caee",
+  "Mononoki.tar.xz": "b9bff1032796daffef71610639685d28a4a5baf31cb4ca43dd53f3d14820f5cf",
+  "NerdFontsSymbolsOnly.tar.xz": "8b5ecbe2612cb37d75e2645f7644876bc38960574909b1c01c002d0e8d33deb3",
+  "Noto.tar.xz": "556a30d1dcdbf565946605f50657fa77105d95d150413492cfa7065263f56427",
+  "OpenDyslexic.tar.xz": "5cd679c82f992f4140f2ab4f6cb77b0080f71a3d7152fb8c91fe0c07f4dcce83",
+  "Overpass.tar.xz": "6dc50cddca27afa51bd2cce334d6b451d6ce56e6f955c06518ae5b9b1f99e9fc",
+  "ProFont.tar.xz": "960a9f36ea58ab07c2955b8cb37b4386626ae19b23d026095ef896a05842dadb",
+  "ProggyClean.tar.xz": "70e91ef90a6d6230f6870a978b856e6138dcff0b98efa9ba3e84c447dda638a2",
+  "Recursive.tar.xz": "2c9d0b6db82ef6acf71b235b5bd7b16f33cfbbba5ce08bfb1278f7dc6ec1eb20",
+  "RobotoMono.tar.xz": "fad79b182e2c27454276b45d9633c0800302da996168bc5cee0109fda2181ed3",
+  "ShareTechMono.tar.xz": "0f7fb196b3700caeee85ddad56efde174416d73afc651a79d38bd319c1587d43",
+  "SourceCodePro.tar.xz": "87834bca780558bbe3ff808e51c89e1c3d98140a2c1a0d3100e10e944456a63c",
+  "SpaceMono.tar.xz": "a2058cfc43eee5a170208c6e90fa77d8f0aa755e0d213e795f70781f7d807942",
+  "Terminus.tar.xz": "88b17b50aab7ee284f9a1ed395f96c20ab4d22640fde1fe0f80a31f1eacd6585",
+  "Tinos.tar.xz": "f763b82e01f06ebce5830c475306598734d2fc91ded1760fe925a826b3cba8ef",
+  "Ubuntu.tar.xz": "4ff08c04bec3ec86b60d75a987b5c09d7e5c434f006f426bcfdac80f6f66d938",
+  "UbuntuMono.tar.xz": "dc8a6aebd8950e59dd89a1c5f49be3914879691e2e1293c157b7f66291c09712",
+  "UbuntuSans.tar.xz": "3d0ed4bbadf13f9655c5e4a3bc089eef6db232fa3d4552144b1683adc9fad98d",
+  "VictorMono.tar.xz": "f61229287e333e575f134923fd46da32fe4e01120a2a74a17d2d9b7591a9b87e",
+  "ZedMono.tar.xz": "fa29af2373bbf6edda1c3c9a42655227748d1a9f7b2563bf4b79253618768318",
+  "iA-Writer.tar.xz": "50d885c7f03931323c5ea232c677b8963f8d1a196cfd8f2935e2ddcf535b5971"
+}
diff --git a/pkgs/data/fonts/nerd-fonts/manifests/fonts.json b/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
index 295310993e4b..3d201fd4cf07 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
@@ -1,11 +1,11 @@
 [
   {
     "caskName": "0xproto",
-    "description": "An opinionated font for software engineers",
+    "description": "A programming font focused on source code legibility",
     "folderName": "0xProto",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "0xProto",
-    "version": "1.603"
+    "version": "2.201"
   },
   {
     "caskName": "3270",
@@ -135,6 +135,14 @@
     "patchedName": "DaddyTimeMono",
     "version": "1.2.3"
   },
+  {
+    "caskName": "departure-mono",
+    "description": "A monospaced pixel font with a lo-fi, techy vibe",
+    "folderName": "DepartureMono",
+    "licenseId": "OFL-1.1-no-RFN",
+    "patchedName": "DepartureMono",
+    "version": "1.422"
+  },
   {
     "caskName": "dejavu-sans-mono",
     "description": "Dotted zero, based on the Bitstream Vera Fonts with a wider range of character",
@@ -277,7 +285,7 @@
     "folderName": "IntelOneMono",
     "licenseId": "OFL-1.1-RFN",
     "patchedName": "IntoneMono",
-    "version": "1.3.0"
+    "version": "1.4.0"
   },
   {
     "caskName": "iosevka",
@@ -357,7 +365,7 @@
     "folderName": "Monaspace",
     "licenseId": "OFL-1.1-RFN",
     "patchedName": "Monaspice",
-    "version": "1.0.0"
+    "version": "1.101"
   },
   {
     "caskName": "monofur",
@@ -535,4 +543,4 @@
     "patchedName": "ZedMono",
     "version": "1.2.0"
   }
-]
\ No newline at end of file
+]
diff --git a/pkgs/data/fonts/nerd-fonts/manifests/release.json b/pkgs/data/fonts/nerd-fonts/manifests/release.json
index e95c302f606d..428f1edccec2 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/release.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/release.json
@@ -1,4 +1,4 @@
 {
-  "tag_name": "v3.2.1",
-  "published_at": "2024-04-12Tbla"
-}
\ No newline at end of file
+  "tag_name": "v3.3.0",
+  "published_at": "2024-11-18T12:43:12Z"
+}
