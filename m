From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] firefox-beta-bin-unwrapped: 133.0b2 -> 133.0b8
Date: Fri, 15 Nov 2024 00:16:33 +0000
Message-ID: <356041.patch.55bda19680d2@nixpkgs.nixlore.dev>
In-Reply-To: <356041@nixpkgs.nixlore.dev>
References: <356041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356041/commits/55bda19680d2c519ea781a78b4e6160907ef300f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/beta_sources.nix     | 826 +++++++++---------
 1 file changed, 413 insertions(+), 413 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
index 7663ccfe4c60..e640a5213882 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
@@ -1,1035 +1,1035 @@
 {
-  version = "133.0b2";
+  version = "133.0b8";
   sources = [
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ach/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ach/firefox-133.0b8.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "f4517d9d5d065601e50358800d0a014908c96fdba9ccf452aec3dd06a1699158";
+      sha256 = "62e1c8b4fce7d02616ed93af6773b15e3f8e1a77a2562cfe969c00ae2b1e5373";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/af/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/af/firefox-133.0b8.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "3aa85e9e1f1993dc178a9413a4b157b800cb163948fdd1bcbd03b80621a66ce0";
+      sha256 = "778da596bfb3e6510cdb64482c23367671d8a072c0b0273209155958c6a0b6f7";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/an/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/an/firefox-133.0b8.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "93c67c6918e049245aa0c87d004d0c7a6af16ff12d87f38a7b6a14efe3ad5da9";
+      sha256 = "1ac51b6b44db50002b02e40d36bda63f7344c2d99db10dbc3528d92b335fbe2f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ar/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ar/firefox-133.0b8.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "5a316f72f1e2947922373bb3756dfdd32dd0c93d67b51f5f8f9959503873138b";
+      sha256 = "d3dad45fa5d440e15abe56a94be560fc0d3e89d581814b395f7688d49853fa56";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ast/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ast/firefox-133.0b8.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "e3de0179c3bdf2c652364ba1312f8bdcc1c00656ec7a457ed3356bf293c256d9";
+      sha256 = "27132ae761cf52b3f6da60c51f5ff9b196e292d70ec0b461eac89be732e40c3a";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/az/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/az/firefox-133.0b8.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "fe172d67c584f42d9c0d546599cf4c7cdc32d40eeee7e33e822d45692ecab3bb";
+      sha256 = "9bcdf06182a46aea8c4a7accc1cabfd5de77ee76f7f5b6f4d5f46676acf0cf35";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/be/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/be/firefox-133.0b8.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "8231bd09703f86c09b0d859c7d8a92bcb2e742f27e09bcfa5e2d8e04176d90f3";
+      sha256 = "13304c13ef54d462f9b59383fac9d2de48d5464a56ebd35bc5699a24d864caeb";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/bg/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/bg/firefox-133.0b8.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "c738ada2e0499bff2929f18814ddcbf02465a41a61f69a3e3a6cc8b67488189e";
+      sha256 = "13942bb5b9061318fd9cb5c9c766bd026c4e9c8bb908443a49a521cc8eabaea0";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/bn/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/bn/firefox-133.0b8.tar.bz2";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "355d953084a114e3198b08e9f32e746176acfb89930444a93a314e3192993774";
+      sha256 = "cca686a9278a1dcc796c2603f394dc8860119c87b69e6d72b12a2caa72e65892";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/br/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/br/firefox-133.0b8.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "4fb2d964cbc6d59b2313b0223fca97443ca558bdd660d6c3829f6f55feec9e51";
+      sha256 = "53a4c1097a4219badbcb22cdbe7767a0160f9e93c63c61a5a62ce7d5a5c005ba";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/bs/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/bs/firefox-133.0b8.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "6efef1d937dc2d33fd553ca72ec7aa4538a9ad36d4841dcde01d90af44e9277b";
+      sha256 = "8662ac6c7cb03ebe3a29da77385208d98788b0a553761cf22b2921524c8dd748";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ca-valencia/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ca-valencia/firefox-133.0b8.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "fb39ad32ada22e3c6bb6cb68b8476f3f864e57b166a8f5b9919654a36ab28f7a";
+      sha256 = "a9a6d84809e3b8a5340da66d0a3c9104119a7ffd791bb1ba9e3df4da062c46f2";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ca/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ca/firefox-133.0b8.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "7606518842b85ce9820c68af5eef92b5a577cad1b2379f47e950df55b44f566b";
+      sha256 = "db83afd7d54fb622cef76b7c29cddb2f070ab1a54b80a60f28035f51be77ea49";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/cak/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/cak/firefox-133.0b8.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "9b88d37fe6b44e50dbeaab41d44abaee32bc94e3ef3099c0c49146e939dff468";
+      sha256 = "ec34c3966626bca08040aee9a6dc24e8e431bcbec7c4bda393201bd013af0f3d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/cs/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/cs/firefox-133.0b8.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "dbb9f9e20a18d3c5fa65b8b471cd9017de3121dc40e06e7fde07b00181e2ffe3";
+      sha256 = "eecf15e218fb61f68c9c198d194ef44089bdeaa7c5544e45373cfa62d3b1ac8c";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/cy/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/cy/firefox-133.0b8.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "03e90be7f34c00c8e3264ec0b9c19e4f8a9acbeb55cc37f73c3cabced792a712";
+      sha256 = "8616c0831c780e757745219fc19d5d9fcd832582af27c36a7d055f4ead27f64f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/da/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/da/firefox-133.0b8.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "00073cd58c1d89cb89b22cd271b5aef584db0eb898a00d378acbb8a83cb98679";
+      sha256 = "400e9f3ebbcedfeec4adbc4bceaa4c052a18ee489f11fdad572fa98190795a26";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/de/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/de/firefox-133.0b8.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "1ee7d85e4463e588f84ba32464b38f1cef2d7b93bc6b9aad80875204ad978a5d";
+      sha256 = "448e9b43057fea7304d1ad618634e3cd2d927d0ad9a3f0ae4f9f7cd97bc68d69";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/dsb/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/dsb/firefox-133.0b8.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "ab44d1a83edd9f1f25f4d16fbada121aaf0d6ffb9e5501e1ab3576ef1898cfbf";
+      sha256 = "850ce14845bd32a3a5bf326d95ea63959bf5204392cfa09e26c08d01a7265a96";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/el/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/el/firefox-133.0b8.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "17f7a4bb670fdcccd83785b9442aff58c4e48092272ba025df5108ae3aa268e0";
+      sha256 = "ee7df57cd9868f243914bbe64690d3ffdfbee110f2741a4979f3b24c4f4e4390";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/en-CA/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/en-CA/firefox-133.0b8.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "97c4dbd9480c4e61fab0437ae82b6a7f457b25b07dcc6c9295722a16051f17b8";
+      sha256 = "cd5dfe85bb639c0c1c7bc3935cae368cdead054163d472b659a1a93d212c8c3b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/en-GB/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/en-GB/firefox-133.0b8.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "ccacde7a210d6150df3eea91d137e99631ec1ab394552fc6431473ec97a0ec49";
+      sha256 = "28fe348687f20b20fd134183f495c644868fc0b5f986394156ad5340c9eec67e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/en-US/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/en-US/firefox-133.0b8.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "8f6806367d338095a0d8fc67f92f7314d2f520b4fe9455fc94cf9a417aa1ecb4";
+      sha256 = "3f483c64d32be8b386ac214125d69128c6f16823d73449f3c68b35954c14452b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/eo/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/eo/firefox-133.0b8.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "1d8113374895e42473adde3c741bf9deea948cb347896a23fa87edb52a374519";
+      sha256 = "e01f6002e447de3677c8d3ee47dfb47f856fb49551ca3f2ff26a663938a1c5a4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/es-AR/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/es-AR/firefox-133.0b8.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "149465fb1f2f3b96a82bd3da30e15380975e1de05de274231ad358b63b746d1a";
+      sha256 = "b2da77e568105c8f392641636a67254a68014b35ccb1a14fa9b5c7d7b2ba601d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/es-CL/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/es-CL/firefox-133.0b8.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "6f7c564e6db6ca64bf885a5192929beb3cadb76fdd6bc88132bf86d6e3e83e95";
+      sha256 = "84979f544d3d5fd088cd3ce827b046996daf15f7e4485acca3524c019ce89f07";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/es-ES/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/es-ES/firefox-133.0b8.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "0a4d714864c6227dfbc1c28637e4ed4fd3b594af4b933f95db8dbd00d7c054bb";
+      sha256 = "f258dffe429acbebe9a6060812d176fce40f276e91802600d4a3fa3300e22f31";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/es-MX/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/es-MX/firefox-133.0b8.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "a09b7797c648ddbf192c2714982d7d6ec34d633d7b36a8904850ad3f521f61e2";
+      sha256 = "68ccd914dab1b38b1cc2ae8814cf9509f1e7533e539ed556e0b5f84292c06a27";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/et/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/et/firefox-133.0b8.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "bb2c9231ab6da05132149b381d40d6adda01eb5b41efb5de73877220842101d6";
+      sha256 = "2aa7d5e0edd9f8b11d18cc0a1a682321588c6a2a611b0fdd1a6ee43adfc599d8";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/eu/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/eu/firefox-133.0b8.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "a36c8f9fc6770bf7b60039c5717fbaa8ec46ca8fb954a85f4af92312ba1043a1";
+      sha256 = "546381154f8a3935e3183e0106cd49a9dcd870f363c8e90aaa35df2afca35883";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/fa/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/fa/firefox-133.0b8.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "ccd93836deb849b01356879ede9139747a94e1705a5cdc60281a25ab7cea18ce";
+      sha256 = "d31d1a209ba10874c26685c5b854b0c9b149674dbfe3b9f76e646b785a273da2";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ff/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ff/firefox-133.0b8.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "e0bb0ff2cbce0d8270dd6f19e6c2357e3efce9262fc6e78fc163d2e26c4e78b7";
+      sha256 = "727e539683a2ff3546b13b8883b7744d3b31b886d5e1380ab0f5ceccdfa00ce7";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/fi/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/fi/firefox-133.0b8.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "50326dc651d8cfbd30f90a31571bee1188de0fabc4ecabe456a152ce7664837c";
+      sha256 = "f4d93b42352713c2013d0c4d6c4b17dec89897c67099b8983bfa4cc1b7cb61b4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/fr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/fr/firefox-133.0b8.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "72e423eaf8629d66bc425de1196385de9096847053c26382ab9d7ab00910e52d";
+      sha256 = "1e0142ee2ae1c1606d9fa40dd09faec6079256e142ce03d6d6765387d985f787";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/fur/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/fur/firefox-133.0b8.tar.bz2";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "1a9f7ada2046d364adcb39227e6cf43c264209debd33bdf81163d4c733cba2c2";
+      sha256 = "651730b614f329c6b4633803f55ed2b76d444c327264d371bf58764d56bdfd11";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/fy-NL/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/fy-NL/firefox-133.0b8.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "c7924f83dd06361a20f8ffd67602aacd3946ee26493aa0e0e7dc99efb1486065";
+      sha256 = "442e014b262ffa92c12557675de04fce99d27d5c3288f789634daa1f2da01660";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ga-IE/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ga-IE/firefox-133.0b8.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "4598bb0d64ff10b4a6bc3fed8898aa09023f24b33756211aff11e675922694ed";
+      sha256 = "262c49d8c74a8de92b503a1cede9d4d3a6d0d7069ee2f17f4a1459c2cc95ca6f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/gd/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/gd/firefox-133.0b8.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "238916d3e71db42078afe488ca993d0b35f154934831950225ca41c328011ba3";
+      sha256 = "c8971981304b5526cc74319f1b0a760d0d876b2279e156f1aafb7f731c30e412";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/gl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/gl/firefox-133.0b8.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "96325b6e9670552723a11a01c843669572fdc4446f2c36c82877698c68dabc53";
+      sha256 = "da3b0b43e1ceee8bf8280bafd970dc97f205358f0c80ebd579e54aa5f9059507";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/gn/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/gn/firefox-133.0b8.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "3a1429229dd587ac5176a466650358e8037320d364ed7a737109f268b63981c9";
+      sha256 = "580c92f53be41d3db3cb3f49bb4814aabf84c3915773306a8f3c114ca905a475";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/gu-IN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/gu-IN/firefox-133.0b8.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "8a26cbf8e313d71eeb77293748fc76246cdbbe9c6b2e5dffb282e5bc6b341556";
+      sha256 = "2183bc2c1d39e98a9ea388408fda0cb6aa1a309ef5acc3b4024c9d876174f2d0";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/he/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/he/firefox-133.0b8.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "4979fbcc0ad312d59e8c35134746ebc848cb8bda57f9587390cbc89312554935";
+      sha256 = "cd8be8cd0064ccf1c1dd41da84d3dbf48244ae83a179d9e61d323f497c53a5ea";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/hi-IN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/hi-IN/firefox-133.0b8.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "51b421a48de29a3e533507f743bd71c21bd7310fb0fefc333faf11fd5b387d33";
+      sha256 = "64f449e0198bf907ee44cb5a1417efaa43f719e10646847a961805efb14d2fc7";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/hr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/hr/firefox-133.0b8.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "23dc4f1b38d2968b9a99008b128a509e91f215407c776d42a10f132ea5f1996c";
+      sha256 = "a0bc6f3d6be91bc9353489159ffcf1c51ffee136fec21320adfd624784c3f5b7";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/hsb/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/hsb/firefox-133.0b8.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "087fd79fcdc4f93be74cdfac7da50a9521a628f22f0124897492e342089ae2c2";
+      sha256 = "dcc62d8aefb770cb836669364367ef0db67f2bf48537385aa0d524f7302786c4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/hu/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/hu/firefox-133.0b8.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "b49e4f3da26449f98881d10db6425d9f24efa11c6cfaadcbe80afbe5efeec24e";
+      sha256 = "66016c671b0a144a435208ea6bff878159f4af7666fc33589e3ecbd712eed6d2";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/hy-AM/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/hy-AM/firefox-133.0b8.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "ad3471f4cd744d14ed0a0a2a0d01a95694bfc840862f32cc85112c96a04b830e";
+      sha256 = "657211440e750fa210fd0013ac5ee4079a017a48964480b29569e1b2b426653a";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ia/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ia/firefox-133.0b8.tar.bz2";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "7cb8d4c59dbd68b1d3b46ad020de56b149d2bd23af2ae3ae88b95fe00e8e7f19";
+      sha256 = "b4232c144cda763f36abecce3b39de64431fcbec97c78fa3f4b8a9e01cc87b7d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/id/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/id/firefox-133.0b8.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "2665f478298371a1c5fc04acf015c0b9c092148a03bfdb17c3e567974359e551";
+      sha256 = "0e2f109d5e8f1d255a624f54a49c65903deee7e435b592094f794b4d507ed94f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/is/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/is/firefox-133.0b8.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "d5004c67be440dda86b13a99efacdb7c448f7d4acd563b420356e9536dc00f10";
+      sha256 = "a3d2a45527df024d255c4969f9e4a821f65f3277f619f8ec90e921eb3e3bff39";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/it/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/it/firefox-133.0b8.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "013a705ca2d420cad5c0da0849320be356580aaf55da025fd80cf05af40dcc78";
+      sha256 = "e2d143e8c838bae36b873487e099e7180ef78ea6c57d3471f32512cc7ad45bde";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ja/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ja/firefox-133.0b8.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "7cb9b3db39a46b026ae1dc1396cd510b944b91445832a6001f42555a20e8a859";
+      sha256 = "5b47f28670c3882c7b26c79677a694f109c44aa045957a6ff218f911a1a98e96";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ka/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ka/firefox-133.0b8.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "3ac8802e00f410bbfaa68463057f3cb89b0631a991ebdfa98bce0fdb3461794e";
+      sha256 = "3ac5e1b40e008ce7cf8ec611efb90bb29ac5e2aa6b3d9d8ba36b3ceade4c7cfb";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/kab/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/kab/firefox-133.0b8.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "1b6450b2872d70c8eb48e52ce2b90b285b775b90fee4f949fb9f411c31b351bf";
+      sha256 = "9c36e6b9627834e2a15910d8e6127866a5667bf44868424f988032892286ad6f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/kk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/kk/firefox-133.0b8.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "9e0b58eae5c731c12db317ff08c0d95fae0d4a6aba09366577c5338680911ec3";
+      sha256 = "7eadde761ef2d6542a437a5268e83e8a4dfa14cc258e924ad94f08f8a0c46615";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/km/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/km/firefox-133.0b8.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "74665581be75373c5c40fd6610cb0733957aa8bc0d4296144cb338acbad78c5a";
+      sha256 = "10f3d6b88807aa4858753064e0f55b1231ad7569630242fbeb4ab5ee0077a707";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/kn/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/kn/firefox-133.0b8.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "28c9f9048e44c7a5bec7b3604d7e101abbbdadc38ff3aa500282711ed9e2090b";
+      sha256 = "bfb142054a0dce034c710882be9c90ec6bd45377e529326243ce5bea0de9c0c4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ko/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ko/firefox-133.0b8.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "78ab36e1d0f14447f5cb017cad6fc2fd4fa46717cf119f02582bcd8dde83785c";
+      sha256 = "c026ef43855d66d568f5bab67ae9ff39647cb1951fcecf436493c5595d4b938a";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/lij/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/lij/firefox-133.0b8.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "dd1e8f4d30feb78b83331b9c0b9b12bdeffc37f181b8a41d955338def48dbe3a";
+      sha256 = "640c10a52d6bcbc2f07425d9a9515bf28f0f65ccdff449313502fb9ae24c8c2e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/lt/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/lt/firefox-133.0b8.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "21215659112ace67ef207712baffa611582e6031805033dc9f4682c686dcb8cb";
+      sha256 = "c43297e2595c88d7e3ba21a757df9bf83b82081e92935a49516cd066f8f83ece";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/lv/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/lv/firefox-133.0b8.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "54fe60afb75e1908de012abfdb5c8aa888e1e2cb6230ac19db2cc6020908875d";
+      sha256 = "5416ab2120ac3dfa3d2524c9bd274d61dd63c56f454597781f97e5e0df025cca";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/mk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/mk/firefox-133.0b8.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "84882270b3ea5b23c50cfc062a1c5734c67d5f2be89b3fb35577f7c8f5626ccf";
+      sha256 = "69cb2fb78ff20295cb5d6a5b5128a17c4d97a84a3567ce544e267794de11f188";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/mr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/mr/firefox-133.0b8.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "1e0a5a40cc28053539e92709734acd37dbc2382d9849f863a5d9fad7947530de";
+      sha256 = "8634fc6abe71495e7a301e0dcd4c1ff7ab6cd53437c1048629855d3e0422da25";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ms/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ms/firefox-133.0b8.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "09cddcb7d87601cc1b371897e8e42eb96f272143c94946025225b40e33d0138e";
+      sha256 = "a53a325db5a8ec86b85488fc7e8b17e2310a1998ea6a939613d6a37197af0c9a";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/my/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/my/firefox-133.0b8.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "f5b8daa0856a9ac9a47b737a86dd04e91b0608bd414c591e3818bf45ef6648bb";
+      sha256 = "8740336a6f3ec759067055ffa07cbde806f571729cde3157d24282829b42d6e6";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/nb-NO/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/nb-NO/firefox-133.0b8.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "76059c2a5319cc4788849a0fde74a5dd6882c5158a0b0164aa35a6dac5524998";
+      sha256 = "a55f030e7d9289df081c4d66516be2f052a99af056a84406db5bcb77eb3c618d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ne-NP/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ne-NP/firefox-133.0b8.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "f93bc47d4746e44bb08c854d5137e50325d6130eb8424eee6762d82f6946f31e";
+      sha256 = "e4818a3b26608155ca73e8a467f57c9dcdb856415607b92b13dca65320e6d75f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/nl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/nl/firefox-133.0b8.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "05c1142ce98ea1c743ebb78881785f7cd6e7d4c32f6c91ccce83d4bb57f7f946";
+      sha256 = "c356af9774015903e2a9551fea2a561cd2ef4899000c2f0ba515422e92801ef5";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/nn-NO/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/nn-NO/firefox-133.0b8.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "1c28b9ad418baba30bafcc067aa70bf0fb62fbe6cc13c62e28242f009ed93657";
+      sha256 = "47ac5f750cf8aa0312aed4f345d908092278be2400053aa90ce1f68f63bcd220";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/oc/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/oc/firefox-133.0b8.tar.bz2";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "39952b11e4a0c0b4223ee12816d217068b5aa45b5779460aa8c1a7636df4c6a6";
+      sha256 = "b6a50a7fff453e0119ad4b2c42d6c1c2fc3e3484f4a590ead96155d491bbef2f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/pa-IN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/pa-IN/firefox-133.0b8.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "f9ae3fb529741d7a3bc3f36e3b28f353d2ae3028bc076830ba3c69201aa6ca9c";
+      sha256 = "943d174d7302683703cb159ce0c495cd2d063981e9dd37a15741509d560ac8da";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/pl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/pl/firefox-133.0b8.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "90ecf89b0d8789906480d4f4aae74de11a9fde5adde440c301bfee43100af114";
+      sha256 = "5ea938570f4cdd72df99348ea974d09517acf8852f65e9fc35737995ed15762a";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/pt-BR/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/pt-BR/firefox-133.0b8.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "25512b2b33dce0f3575bf31aec914fd30204c600bdca77cff29261521fed7a0d";
+      sha256 = "3e8eabd66f700db40c2a7bdb797f173424fb1902a75973d3a2239c572da395a1";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/pt-PT/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/pt-PT/firefox-133.0b8.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "b1cae7629bf1cffb3b43d11eec75a52e06173bfa555e0d416fd2780f2cc65a6e";
+      sha256 = "680dffc195c427c74bb1aefbb5789cbc580772249bc40669b11716af2b52ddeb";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/rm/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/rm/firefox-133.0b8.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "c4cbdfcc43d441915224c09df7bc41e0613cc675f74e93103eb3484ae311c4e2";
+      sha256 = "aa467a3b990eb955b754109c090cd9dc18a64a2b2d20577d9e54b94651841786";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ro/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ro/firefox-133.0b8.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "4329dfc4c2471100a61e5e447e1c27a230009feb9acd7596938832b2ee0346c2";
+      sha256 = "8811150c0741641f9991ad34b3e4ecf2ebe14889c868a1a03a325a25cc4dd873";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ru/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ru/firefox-133.0b8.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "67ba8c0a32b8d3f56cb79fa90b950c421b7dffa3862563b4076ccdf0466f7e04";
+      sha256 = "802e7a94af9d97b98403ce560ed67f6744fa99ec206d363d6038887adc2ca88b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sat/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sat/firefox-133.0b8.tar.bz2";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "ee56c835d5e80ad0f328aabd4b4fe7358be3607ba902614cd91c65ad915440b0";
+      sha256 = "2f331fbdb16f2047bf0a95228c92f0838de827a202b389614967548a71c1e02b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sc/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sc/firefox-133.0b8.tar.bz2";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "5eceaa5d46ca2622f6d92b02b3978ba721f62f74ec34e6d448d78b9e8356f1ad";
+      sha256 = "45980b9887e9329286657a475ccfa48233730338ec927ff9e8e3dfff52d80278";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sco/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sco/firefox-133.0b8.tar.bz2";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "190356b7fb73ba7d0dafe65b88c4d85c3dc781cd58a8450cba282aa4f045a46c";
+      sha256 = "387011d6055db5b4477795c1a4875bf132bd15304789acccfdb27fa8302bdd0b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/si/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/si/firefox-133.0b8.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "a5f78aa40e0a172756a563fd5a68814cc8dc90b38ff86c8da1d00c2b5c8a6faa";
+      sha256 = "5bbf456c4991a8894cff1c9f76ffec57d7097e3187d10e12cfbe760a884ea3a3";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sk/firefox-133.0b8.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "0c5f8f70dbb7b5d6a5927252058e4e51aa53a715325d2eb3780ee4e8af605e6a";
+      sha256 = "c03275ae5159b1c3703100c6de575a00d35d398631660041d47ef2b06144d0dc";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/skr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/skr/firefox-133.0b8.tar.bz2";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "025577d81e486dafd95af47f8ea01e4b41bf09acd8c8404e357e22d1e81bf23d";
+      sha256 = "dc9f11789d95ef95d9e08683dadeef10a121bb29d42e662d6c1497860a6d0115";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sl/firefox-133.0b8.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "530b9326792c8fbad8ead4a807e169ca66953e60785a9e331b407ee7ee12414e";
+      sha256 = "18a43078710dd695605ab7885f7ea36427f78ce24c0d2efe53feb8f36f548782";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/son/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/son/firefox-133.0b8.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "b0839fefa15fe09ca3e08bb7f7ff4500779edf04e249e103b72f8087445682ed";
+      sha256 = "896e3517e37b58d2ce2b30a3ae28e7fcfc23abe9840f6aeeed221930c5d439c3";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sq/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sq/firefox-133.0b8.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "01724ec585581db13d3bc3c2756bb4d279050fa185b4333d82ce1b5c62b6e4e0";
+      sha256 = "05504ae4dcd45651769dad3991e343cf41a19728c616e91f3cc969effc4c4f6e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sr/firefox-133.0b8.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "618387c09312d7d5623339b901fb9979f727dd60bbc42b5741683a03afced62d";
+      sha256 = "88e7675107c24d2296049aaa3248275ea69c1a55a17be0973dba4cd4eac5b11d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/sv-SE/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/sv-SE/firefox-133.0b8.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "42f1da6fe8a7c25cb4fb7de4a5a5c6b4e6b0d467dc63d3e7d1196077e0426ca5";
+      sha256 = "dc535868ad60a88f7ceca96e2fd2bbd36884beeb924ab2ff2144412216fae63e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/szl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/szl/firefox-133.0b8.tar.bz2";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "4087517764482c76f3c30514f714f76ade354f81bb27346c19fd5338238c69d9";
+      sha256 = "4b7ea92b136e23027003d1c2e3cb9a13fc61281a04a6c201cbb8ab3d9ceb8d55";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ta/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ta/firefox-133.0b8.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "531aa49658a442ea83e48d1921e48fa37347559268d8b03f8816f887ea7b8a88";
+      sha256 = "9dc87688af19a8dacdd6981d7716618aef74c5da520956256bb7c51f9a59b33c";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/te/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/te/firefox-133.0b8.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "1c99800b5b9cca0eab6f569b2f3813ebdabb5ca90b7c4b8e28614388e3a60027";
+      sha256 = "3e1db6ce78ad261de408dc9dae3eb5a0d2e96d0d22593ab84509973a7dbd4f06";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/tg/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/tg/firefox-133.0b8.tar.bz2";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "796eb9a467755ab44de551f870af21261b039d4851534c106f30ce0bb8e16cf9";
+      sha256 = "c30a94135d24d3b8bfc8cbd273cc0350557d71a8f01d168678258cd0aa16b799";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/th/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/th/firefox-133.0b8.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "baf85aaad93ef9b77ad76410ac12fc50bf7ec8cab6575466a6658b55274fb62b";
+      sha256 = "2cb38465587d14ae80a392bbecc9b0b9a5a0f2b294df6c276cd272ac584533b9";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/tl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/tl/firefox-133.0b8.tar.bz2";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "f5d9979dfe102be6f863e9b5f41421fd44b3cadf8b69222060e024331c5c17da";
+      sha256 = "471b0a761df6c06df998749b9c8b79d82f745fbdb945254da0d82e8a06c44e48";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/tr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/tr/firefox-133.0b8.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "d7ce4b5c7d0c1a3a427c7043cb64be79a80217af41c1018442a92b218ba83c76";
+      sha256 = "11833c9a87e19ee78481fcd6c06846867d57ab7409a35ac0e3d9df46307e6b2e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/trs/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/trs/firefox-133.0b8.tar.bz2";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "b94e60c4a99bf7f6109c0313dee2503aef96ccdd9ae7bbf0bd22836bfd37c8d3";
+      sha256 = "b8fc56d97145ba1d456a12c56f3d7489a40c27ed52bfd79cb4b6f7af00ca63b6";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/uk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/uk/firefox-133.0b8.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "95519e777d7d36d06cc807a99bfbfb64d665bf1325442d1fa010d3db8d142b45";
+      sha256 = "afc3fdb4cc61973cdd98595728e4af8c75ca9b7fe086bd6fe154867258fa39e3";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/ur/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/ur/firefox-133.0b8.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "05ff66e3f76a4ec77bc0cddf260c435e06ef3db7446a20b557ec2aee11d8b4e3";
+      sha256 = "75dfbe32014d4eb9a63772664e4d778ceaf96de5c20da510356306267c6d5867";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/uz/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/uz/firefox-133.0b8.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "45f2ef30ca2c66636f9b3668fac51b5f7a1047ad248a3631595e4fa9f0497c08";
+      sha256 = "fe87e53f096091b8f138ec372ea06248e3dc29ee8f12466867df5c0895ffbb22";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/vi/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/vi/firefox-133.0b8.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "5c125c53d48e9bfbe85f02c99ffa5c60d2cb283a03170ffd4c0e2a8f9a1833f6";
+      sha256 = "07ffc82427161546dd2ca6db563de5aa99d9ca4e0d470b23f429442e385be457";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/xh/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/xh/firefox-133.0b8.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "d9ad7c6f74c27110aaed18bc054fd6610ff45753f490767ffcdc56ee4e4ac985";
+      sha256 = "862111ecfa044ccbbb0c94d0fa2de726a4abdd5e5b95bd19707ad5186fd7408f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/zh-CN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/zh-CN/firefox-133.0b8.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "659fd87724995533385e10661f0cac593916980990c700d8fdbc784e336d26d4";
+      sha256 = "9a83f083f7df8c4e0ac0aa14ceb30941971f3426eb19477b345d48e4e41e07ef";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-x86_64/zh-TW/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-x86_64/zh-TW/firefox-133.0b8.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "4fb1b5985291a5ceb0727f8f99de877c45217da65e30db1d5e3d70797769533b";
+      sha256 = "db09a95d83aa8dfc5032b890c7d8143fb3757a19ef875fc190d0551c3d5a0493";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ach/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ach/firefox-133.0b8.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha256 = "30c126dc8e7aec2001431af344f3c18fa9c9d11e76e70256f1c4a473cd594a20";
+      sha256 = "bca44f024ca75bfb3fb750ede07ab894e9c466e1c14c4a5ffd47eb00ca93f01d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/af/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/af/firefox-133.0b8.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "6e1f4e07622967885d4afe5a48c158f3890868275e40f28e02a691f91d88143d";
+      sha256 = "461e1f06c88c5b0117d8f220761d6fc05fa35c0d6ca55867caf9d71bb2d67c1c";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/an/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/an/firefox-133.0b8.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha256 = "d6720e5886874e2eaa5f8c39640881aa62bff46ca79a67ae9dcdb6de1ed97d4c";
+      sha256 = "45d9a7c7de0015081524809857b28cff60e2fbb2168089555048731f3a227e79";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ar/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ar/firefox-133.0b8.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "0192054b7f58c0724d084e3470b736b22377e70d0f309691ff23445177a54859";
+      sha256 = "a9cb8ccd6e369487ad639c175877968ad8f0d6e9a935dc74708f11fe929d62f2";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ast/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ast/firefox-133.0b8.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "6190c989b0efc7ca7483624752e748cd586bd7b93ddb78633312eb77f19e8479";
+      sha256 = "1596454e8952b445c00c56181c8708c8c908f0d087084a2499778967198f836d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/az/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/az/firefox-133.0b8.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha256 = "0ec8a09a8e897c382ac5fcf283f779e4337887e4907e581292e1fb3a52e259a5";
+      sha256 = "b738998ff0eaa471cf383bd24137d78e8be3a24e7a847071c2e75eb945ad7141";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/be/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/be/firefox-133.0b8.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "70b622cf5d5590956fb75d2b184f1e48f5a3fec2fb57f531e1394cae80426c7d";
+      sha256 = "955631e3399559318f0eb6fe3cffe755b0c6ee3c2db42942bfbac4e939f984dc";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/bg/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/bg/firefox-133.0b8.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "ce89e8f05bb68b3f94d634c527bf288ec6e46a8e2b6f726f1132480a62ba288b";
+      sha256 = "0f31e488b0ff5bd9a8aaa43676731d4eefc6f18554a5f536aacff95460f41a09";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/bn/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/bn/firefox-133.0b8.tar.bz2";
       locale = "bn";
       arch = "linux-i686";
-      sha256 = "92712eb9f71d68f232fd2f2fe33681fb6a8ad4e3e0ba396539830c65b2701f2d";
+      sha256 = "977c219b26514e5a88f25792afe36c7c8495db6138efd54696c36d157a139eff";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/br/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/br/firefox-133.0b8.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "2a90a93b2fbe3f836e76ac990dd5b36f7ee017c4d7a31f85d660bc9e072c1aaa";
+      sha256 = "d54dd3183d3e42c30a564d9e2d1c262d450d051ee079099c075fefa76f13267f";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/bs/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/bs/firefox-133.0b8.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha256 = "e50b87bd27b1d2e9e8e7805f3c3e033541d17cb66651c4c4048cd3fe8454c412";
+      sha256 = "bd8ef2c14f5632d939095bb69f6dd784e46a915230f94b7a0c7e0e7bf31796ec";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ca-valencia/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ca-valencia/firefox-133.0b8.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha256 = "88407d6d2ee82a62052066166b2a8f7f0cb06fe03038034101a05399d1a3a222";
+      sha256 = "ba8685c482c3f390933c3a071d93725603394083c943e67d063b81d37efa41d7";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ca/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ca/firefox-133.0b8.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "048bb4d98f38c994c38cf74d7fb79865f66c3428b4907255f35e97ceb3b34160";
+      sha256 = "e53b176f6f6aca47059fde90722a348905c3cbf2ac504d9c203fd39ac3031a54";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/cak/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/cak/firefox-133.0b8.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "57f3c8cace10055844307e40f26b55685c68dbd27d89469c9c939dfee34a27f5";
+      sha256 = "a2ff39b27a0a01798a071ae7fea59fe5c5f819971f6a494e48b9e065e3f4c971";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/cs/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/cs/firefox-133.0b8.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "363edeebaa05ae9eb9ebbf210f9366fc26508cf5034afea2524dc5e17635a60e";
+      sha256 = "0679811549119f2b215f5d2c04aa948136371e33b2c1eec8142ea18977983c40";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/cy/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/cy/firefox-133.0b8.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "3a7c3dd8b51ec4c6fd1ed7234c5f0249acec85346e1dceed5d27123111b28df6";
+      sha256 = "5be514e91f7fa94c18c01dbe7ce0415de36db141a61e19d9530a7eda7b26651d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/da/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/da/firefox-133.0b8.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "dbd2783af216be36d4c77d9e98e9d9f8827f6255770d188fd44165ae465ddc0a";
+      sha256 = "c53120742853c71e5e00866dd28cd5f7659b401573c0e59739475910443f735d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/de/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/de/firefox-133.0b8.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "8c308b0ef6103acba88e2f0e682ebf1c2dd1f9daba22049886e6684636ebda7b";
+      sha256 = "5cd231dd650df8050ea0820b5c87a9287fee7ab0bca625ed59a0a1db60b02c44";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/dsb/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/dsb/firefox-133.0b8.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "e0a878e29827201b52d2e804fc02af9caf8a48549ddce8c830ed23daf6808b35";
+      sha256 = "343f97414e56a2ef7a2a03d388fd3a01f30f8f44ad5bde6d4b6b1e0d9097f766";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/el/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/el/firefox-133.0b8.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "112f05f6b8efb2bbcf7ca30b59b4d9ff0b4c66afbb1b997900143f5381fef2ed";
+      sha256 = "2510e0ec5116bc0e1a2f76010181b28172e72e0c097d846b7e7e32f7e49c4d72";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/en-CA/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/en-CA/firefox-133.0b8.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "0ee0889b3afc29328f99d275291a6611a7ae4e306ac5a24ebf9d3f094ca10e97";
+      sha256 = "8db7ed812006f9282bba5e89ed785ad879c6ca78d84600bd9ac4e371b46210b8";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/en-GB/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/en-GB/firefox-133.0b8.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "77ad731936be92969091da930ad6432daff8c56dbf3c41735856c0805fb08504";
+      sha256 = "183718190ee4ab2d04328e4e360741a4d8fa594ffb714162c271b238d8b8febd";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/en-US/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/en-US/firefox-133.0b8.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "4cbcb971f553e3765ba5bc231d62c61f53d8c6ec08846a2d36c4de101acfea54";
+      sha256 = "d326b4d0d1b90a308094895ab08d48190b18c90ca57f5c75486fde11c7baaeaf";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/eo/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/eo/firefox-133.0b8.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha256 = "f235bfc49a93373ad05ee6a9406ac1d72e59898dce349b530c1b01dcdfffd58e";
+      sha256 = "fade5a06e966937d509d8fba7b1668722da0b06643515b2b2f410aa4e46ff8eb";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/es-AR/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/es-AR/firefox-133.0b8.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "e8a1ac31f2cbdb751ca18f45c9e5b50a7c742e7ee880cc4cb8c26998c1c8f43e";
+      sha256 = "546f1cb94e7dee66e014425e49271a418f6d6e381ad3300a9391e1b2b18f8e69";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/es-CL/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/es-CL/firefox-133.0b8.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha256 = "18b7e0e040d8eacad244571ca7fca65556502fd849e8bf150f4e128e723a78ac";
+      sha256 = "9084be5304f581e4cbc25515957907a7b8c02a0dd47de5bf5935a57f9e2e98f9";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/es-ES/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/es-ES/firefox-133.0b8.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "4cdd899cc260f6d244d690167b6f799bd91e26960d5026a0e78b55c5f7eb076d";
+      sha256 = "10dd5c0865c369225f4b808e7092702864f3fe53a76de24b89bb0b95b7d80c22";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/es-MX/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/es-MX/firefox-133.0b8.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "a16ad27b1c3ce909aa573769ee3faa8113db8a0de7eab9a100546a029e7b858c";
+      sha256 = "a4502dba2338139879877ea037852936862efbb962e35b2dfe19e6f0c7195c14";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/et/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/et/firefox-133.0b8.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "b2d0e190aef8745661cb59a0f24a6a79e29138ea7ba1db2120747818bc4aa6da";
+      sha256 = "d299ccceea5aa856c23e13e9291b40242a6e6c75f9294b57e57e9f25ee8ba0db";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/eu/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/eu/firefox-133.0b8.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "9214f1c2950771bb2a790879e5eda9fec6ca7738ddeabf2e56fc73f894fede5f";
+      sha256 = "a79c1ea1ad3daf03487fe9a64eba3f7152bed8beceb7dead279d44022444ccca";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/fa/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/fa/firefox-133.0b8.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "2b5259ee2328e0b6a06fcd91f850f8a60b7b50a0882f019ee1f098cd5fefcd30";
+      sha256 = "e75a9ea7daba5bcedb306c88402e1fcbaebf2a7c14a27680c3d4339723dae205";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ff/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ff/firefox-133.0b8.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha256 = "9f330098c0b2758f7db56ab689d3028befe1e53b3370e0622b3f43e694a36339";
+      sha256 = "512c82e020e5b7095a5ae58d9ed680750a2272ffa4e5801a84e50c1ee5ad7e2c";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/fi/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/fi/firefox-133.0b8.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "426e55d9fcd0df1b41f612d7a32bd844d415712421f38538783babaab161c61d";
+      sha256 = "6e9ebf13b1bb004aea79a2b80c0df54ee43912c0d626ae2ea966aff7c5057f6e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/fr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/fr/firefox-133.0b8.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "aff735d70b5ee23054744b6e668c02dc35225670fec68a977a6e1958aef3ebfd";
+      sha256 = "df02503a5517917c0fc6486bbefefcfb49fdf0fe720c508ae3faef08541acd05";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/fur/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/fur/firefox-133.0b8.tar.bz2";
       locale = "fur";
       arch = "linux-i686";
-      sha256 = "f97addb9571b316cdc8a54d0abc922e1a9b43d6de133f5bc2921759efd270847";
+      sha256 = "859a736db489c185eca366cf397d067bea84bc02887ce0db1ae2c404dd2c8cf6";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/fy-NL/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/fy-NL/firefox-133.0b8.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "6b3f10c9d867d4a3b3eb71521aed89c2adc98a2d935cd97e6616fca20282f43e";
+      sha256 = "873550c55866ee7fe18e8a3f6f147c571ea568f72cb0630c694aef7bb4d6de8b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ga-IE/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ga-IE/firefox-133.0b8.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "f3acb25e79af13665dc26f8448eaecfc796d0170dd5f149605dc7d4e02f0325e";
+      sha256 = "2a21ddb1fcac8aa0a4b2ce46489a5faf689e0e70d92921a6374fba288b0869f1";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/gd/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/gd/firefox-133.0b8.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "06e50e071e14bc386bd0644bcf457da837cd2e521d78498130b8a3d55e501cbb";
+      sha256 = "87abae076d85d1d0387755e36ea5f0f0e053093dc5f5370f8545181703b8009c";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/gl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/gl/firefox-133.0b8.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "416fc649a7841c8e6548ba35a4b5a7221d26c3964c2582de7ede0ef956a6bba9";
+      sha256 = "8a8e6710729a6adbd3de75cf3f954478c7db6e12fc071e0c73e10461db13745e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/gn/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/gn/firefox-133.0b8.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha256 = "14ccb77e85deb9fcc708c0d5c5d5942644fef37bcf2f6c8cf0e847a7a93cfa07";
+      sha256 = "6005161db1434fff95534ee55503d5d0ad1c6f4d8a38ba1e08f62402e34151b0";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/gu-IN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/gu-IN/firefox-133.0b8.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha256 = "0e13fb17d907d2c599ad3e515a9410f155f2fc11903956803157616b6e83d9a0";
+      sha256 = "57e67aa42570cc75411717200cf46bea0b96fab9bcce81fc6b7638c7ea6223b0";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/he/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/he/firefox-133.0b8.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "acaf6bde4d767c457912badd8a9bc7a441cc48719bf16ab9f021db2ab3e0be29";
+      sha256 = "2cbb3f9592700209087adfb06eb3f3e671598f992a33246c64535d488ddc3927";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/hi-IN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/hi-IN/firefox-133.0b8.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha256 = "aa96024ba622b3bfb1bc865f4a1d9da58ce9bf2332389457b21191b371a68e73";
+      sha256 = "a4b6f3bde8b8c6b64b451ddc63152f4de1d8d3d30fac92ac737c020e09c0693b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/hr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/hr/firefox-133.0b8.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "4ed6f91429ac530901b847794c247068fb4f5ed15102bca21d1dabed424680bb";
+      sha256 = "baecc9a264471c1d228701f3b62be1aa0c2c3b275789b518c522b11b8185c08e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/hsb/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/hsb/firefox-133.0b8.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "e7302d593129aa8c5c0fa426dc8a9955e3955ccd285ddf084569cdcea6c52551";
+      sha256 = "2e7b9ee4a38b60b98c726076c0a90a81c55addfad26f43129a117efb08ca69d5";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/hu/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/hu/firefox-133.0b8.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "73c90f66d860249723792d5db5e908d4dfd7650d2c5aa70cee794176b80a222d";
+      sha256 = "9ed760c7e3e87703200487cdb98cf4ae9e81d3582790bdaa58e36e0ce5f79ff7";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/hy-AM/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/hy-AM/firefox-133.0b8.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "f552b6740e299677298997abc3647b7231e50b204dff1d6803357f2ca253b69e";
+      sha256 = "45c5def07ac06245730cbe07a798a6e4f4ff3ae1fd3b47b73ae226824689c895";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ia/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ia/firefox-133.0b8.tar.bz2";
       locale = "ia";
       arch = "linux-i686";
-      sha256 = "3f16bb644aedc65e64af17826e3c385fc934eaa26a541cc49a3ba46f29ed6c09";
+      sha256 = "115ce6d63bebe804162d972c423b293f26b7ea0d4715463976f6761534645af9";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/id/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/id/firefox-133.0b8.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "f89e7d60152fd36d7b7e7fbc90f93ba3aa8ee9c16199f136c7d008eac4391bd2";
+      sha256 = "db02599b0e036391a7f8d2d8005db82ab8afffc24f4a99c2c1606d7a83323a84";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/is/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/is/firefox-133.0b8.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "62f8baf3581d8b74feaf1afb5c9fa2ab74e1edb875ae0b77a9d76ea66173841c";
+      sha256 = "83f3fbfff62468b5ba4dd34d148d4796724d158e73065098257a00a55e582fb9";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/it/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/it/firefox-133.0b8.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "3c2464bc9d4b5770775bac91122f64435e2b8b4c2672d51231cd14a821830d86";
+      sha256 = "d57060928c3a9a1067ecb736a22d6ca240a11db84a950c8077bca64cfc96773d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ja/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ja/firefox-133.0b8.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "3e5a3d9fd0e2e94124bd371414b948c4502a501dab367bc0800892632b823c1b";
+      sha256 = "692faed917a1076b21a5a78a24c06d23edf425f0b97086e67e4b4b113516f3de";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ka/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ka/firefox-133.0b8.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "bc09523858a976d28682859896be781cda0b44d4ec153553e144c06939d2a6bb";
+      sha256 = "1d9120ea56ff742c0e4a4caf63288257ff9ba7d6eb2dd57887973f7a2aca61fc";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/kab/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/kab/firefox-133.0b8.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "aee33ea41c70afee41dea1942565e1202afb72a9bca6d90ac5a15125a1d6eb69";
+      sha256 = "43871dfd7f082373f81c9933dfe93438f3e607e41866a49252188880b646e9e4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/kk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/kk/firefox-133.0b8.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "36c2fe32a88ea04cfefc56aa33ac912de65fef534a9f751a78d8455c939293c7";
+      sha256 = "e5ca5df3a9eceb8a957f9f362a976b5273f3bfa7bfcd46215b96140f04cbca51";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/km/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/km/firefox-133.0b8.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha256 = "6aa39b9a5aa7bb67e99dd0ac601a9c0f217b522a8397b64cd1508013b56cc599";
+      sha256 = "7ce2e111e24004ef9ab82e0a399e80feb5617c9db6d05b33db74fe13598c7dcf";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/kn/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/kn/firefox-133.0b8.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha256 = "98f560a448ec563b904b058739884c76e754c6c1a4b57409d3117f5528ae90d5";
+      sha256 = "13dbb1ea3ba80329a59b72a197912c521a25bce953d5fd8ae580883494b3500e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ko/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ko/firefox-133.0b8.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "b2acadf33b32092114ccae784bcb61a9b03768a84f5d616803e67a822658a8f5";
+      sha256 = "06e678fecf1ad54281b35d9f1eef26afa01723ccdd14943c87ec9b5bc340829b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/lij/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/lij/firefox-133.0b8.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha256 = "81b609d01a13db0192b61ef4b370f0d2d46ebd32664d7b8ae942a46a0506ed78";
+      sha256 = "c4c8c69b6f19f785c5b8c99188cbfc9ecde6d72acf93d99b24cb6a4cd5ff038e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/lt/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/lt/firefox-133.0b8.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "5e8959c603b020101c5bb3a6bae96486e9c82d52a38e4f1bda42b60a7fb48ae1";
+      sha256 = "990123de76bfbb4dde6ead270fe9c2643e908af73f989caeebe1eab25e648428";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/lv/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/lv/firefox-133.0b8.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "6ac74565b071c0a4552b74626c888be7e53cec1fa734f5e3b3693875ea26475f";
+      sha256 = "c92abb6626056ff6a0942582971781beb06aff2e14d09be45c22c1f43ffed7b3";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/mk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/mk/firefox-133.0b8.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha256 = "e578ed4572f92036f02e3246f10997d307ff334c1a9649302a7fdd1cc446aa4a";
+      sha256 = "30ddf780690022006cbd4b8fddd3475f4629a1c89136e95edb3a349c5112ed1b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/mr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/mr/firefox-133.0b8.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha256 = "b3d0c09a3c044a710293fb46def9e996ec0ba7021ff3864d6d18f70f704ad7f0";
+      sha256 = "98341c78bc16056fe0fd242f07edae5dbf1fdecdb93aac482037457eb4660543";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ms/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ms/firefox-133.0b8.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "8b265256e183b59396f721cfe906c36689d59270a878ea849e52cd83db7f926c";
+      sha256 = "44b73c9233569fa3751dbeae70d11da9a433fbe1b35029eb8424c395de3b34d6";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/my/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/my/firefox-133.0b8.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha256 = "8838a820a83f092a9b0954315d9b83d386dac3c8df531a91bb175d9d01d0cd82";
+      sha256 = "40dd94967ec7d193cbf569a1571d4f54af5a0aa7119e90e193cbc346aa0654d6";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/nb-NO/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/nb-NO/firefox-133.0b8.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "131d5465f0f6648b1b83c5e6432fef07fd135f2f6dee29244fd6e4320fff802b";
+      sha256 = "c92083bb4ef86e311cc3f6c005dac1aaf646794710c0573eb6f4140f2c24917d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ne-NP/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ne-NP/firefox-133.0b8.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha256 = "b05f18591226337b78f6cb9d93a0d3d75e6f7ebaad135a882c5e0b5d205be58f";
+      sha256 = "73ac4e8a0b32d88603e8993077962c39f3c7a756a2b7568e022d660c07368b00";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/nl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/nl/firefox-133.0b8.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "47332771cd7404a457e8de900cfbd6d218e676f099e9859d18e3c188ba7d139b";
+      sha256 = "0d65f461e107e6a6db083c623d6cb88083b53a6d9f978eca637ddc8fe6836c64";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/nn-NO/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/nn-NO/firefox-133.0b8.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "ba62406e9a9d2f224ffdf8ba2c3f888b92d60417545dd46225681e7eaa907190";
+      sha256 = "5b4d117fb2a8b46be5d72327d338bc0ccacfff977496122fc6972693066dbd21";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/oc/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/oc/firefox-133.0b8.tar.bz2";
       locale = "oc";
       arch = "linux-i686";
-      sha256 = "35d2e3766b229623ae470813a91cff3d798efa8aeeaa9a5421d7d6ce2b374fd5";
+      sha256 = "e5604d6f8c92f04379669f6c0f0b55267343612d7819318fa04129009f705e33";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/pa-IN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/pa-IN/firefox-133.0b8.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "b9e41eeda3abdde2bce987aa03b964223ef1d98073b1d4faf4515cab39c01626";
+      sha256 = "9bb17a1c8fd582702011adc2a1d39219c3b7b7e64ea96f99019bb9050596270c";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/pl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/pl/firefox-133.0b8.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "adb460c42ed13661b27a61b51bff85b2c0685b9ae87fa6c2744034bf973fbea5";
+      sha256 = "feaaf929dfd95b92ed78397b863a10ad06506353e3ef49d6436cbc638836388e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/pt-BR/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/pt-BR/firefox-133.0b8.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "34c148de63053b78dcffb4671b5431c1d9381fd8f250d2327adca615be017f4d";
+      sha256 = "b9418cf8e3b59ca540334d4b8c0c0454252ed9dc28eeaab60c36c955cca48899";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/pt-PT/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/pt-PT/firefox-133.0b8.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "772a4144786fe0521da6ecef3bda6c754c9f4dfee0d77d3937591bd66b5d5f6b";
+      sha256 = "c0ddd2b4f08b8863d7c0d5462dfcc2571472e149dbbfac862f5658641163546a";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/rm/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/rm/firefox-133.0b8.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "f86d984b36af9ac230bd6d89953bc721c0c20274eff93eafa85447ec1ef931e1";
+      sha256 = "9a53b66c23b85f8b2d455a3349b50168415b986a9878f9397e5e53120c3de39b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ro/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ro/firefox-133.0b8.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "d654654c4a186facbcdeed3a2cedc576f4ba3f03e23898f3cc682c541d3b0594";
+      sha256 = "3eb5e44d1d5405af6d9956fb87035e62a907ec0eb8dd0315e59dd76f69670f15";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ru/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ru/firefox-133.0b8.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "650cd2e41eaeed21108507c2c67a6309508837171d102d593e02735a1e0a2cc7";
+      sha256 = "6549098573ef3c3adcd597a1483559a5a0a8eb7e401dbf9ed18ef4deead594c4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sat/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sat/firefox-133.0b8.tar.bz2";
       locale = "sat";
       arch = "linux-i686";
-      sha256 = "2cb887b7c51e566724cf9489886372ed9161132991d2c260e7d69588441132d4";
+      sha256 = "842bee692396ba181f8cda5a5a918bae723a34717ec855f08604222a00697613";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sc/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sc/firefox-133.0b8.tar.bz2";
       locale = "sc";
       arch = "linux-i686";
-      sha256 = "041db898dfacf1a0d87506f29b5babd7a28ba6973c8b0e7d2c86d4a0fdf9be01";
+      sha256 = "62679365f7c91710f4bdd4ee065471dbb7099508d3005309a5c7eda5d0fe4e8d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sco/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sco/firefox-133.0b8.tar.bz2";
       locale = "sco";
       arch = "linux-i686";
-      sha256 = "65ec1239b40178618588d4b0a03e475ef35932115a30a46d8953af638857a358";
+      sha256 = "cb42a66d29d28540447e6c6c1b9d5863cb0851c0ff9004f3e908a869b660b2b0";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/si/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/si/firefox-133.0b8.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "45acfa646287cc9050c59fecab6c638cbe0e226d919f083a2d0c9884ad2cb4ee";
+      sha256 = "e45eba9b17c8c6b01e218d3c5a0b507a5ca100c70ad7a488bedaf0ec4c01b276";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sk/firefox-133.0b8.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "c862d00528bbdb35c32b8be9f1d8b62bdf5bc46a8a739610027b770aa0741b38";
+      sha256 = "bcfc3e4297590477e83ca5c31f8ee84e23e6128f852b6229b7e6c61943b7eda6";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/skr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/skr/firefox-133.0b8.tar.bz2";
       locale = "skr";
       arch = "linux-i686";
-      sha256 = "5a177b6eaa8c73a2e65dcb639f93490d0fd7f037c96c751e36d5fe5ec573f227";
+      sha256 = "abb67aa15823687bc7c7f4be63df783b909e8b1b655cd5a9f33a48731ed26c6d";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sl/firefox-133.0b8.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "4f4a871f55d6a5425ad68cf7c0598e1c11ec6e01f76c909809cb2b6fd206d72b";
+      sha256 = "f30fed0f8757dbf60d5107e06d8a1d0d3d26357bb7f6922c132f3ed3f2800bce";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/son/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/son/firefox-133.0b8.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha256 = "a0337f72b3d035dd42989a975e9fd3f9d9ea81b99f93c06d26417a39713695ae";
+      sha256 = "d937c50c63d02c59ac32fd04fae3186a4f192a4dc7f1f53332e04abf6e552b57";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sq/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sq/firefox-133.0b8.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "d6df68305db893478c8655a68b2a082fa0b572ede2d14ee91a039d3c6369d212";
+      sha256 = "5bec7e5c24e9ced17fd0e5d6e69837a005a400e8b47d0a33f27050f1dd80f194";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sr/firefox-133.0b8.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "87407b36f26e794f56041a2ea6428d8f0121ecc22b6a7bfb1704c409d68da8ef";
+      sha256 = "bf36b83960523f27482a446b5121d8ae69aeb99578a198a082a8892a62df0de4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/sv-SE/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/sv-SE/firefox-133.0b8.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "0852cb4fb56302a3eff2d7b6432fd02ce329d9e17167045e63315088f152063f";
+      sha256 = "7ad7a8f8043e1bec62a5a0c8bed2971228cdd73d14c52e6d33bb54fee37a3e27";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/szl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/szl/firefox-133.0b8.tar.bz2";
       locale = "szl";
       arch = "linux-i686";
-      sha256 = "844871827b55ddc4491c69ffe08cf80b613ff9162a0292a43ed72d375dc58b2a";
+      sha256 = "027cb01013bfcec6e775b88dc1f034ca2e02fda82e81be4b8028548a24040d75";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ta/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ta/firefox-133.0b8.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha256 = "1800c04d244595fb7a26e082b21b501164b18f5f4c5550a7a96670054a0663a7";
+      sha256 = "bdf501accd6497d3e68748d271bf91ddd99457231278985910acbba53a754106";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/te/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/te/firefox-133.0b8.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha256 = "8ed94bfab760a2ee04a122a8588b87db99b8512d88fed19e57ccc9e038b283d8";
+      sha256 = "e3af0ecef02798c18857e21937e8b13b7f3bfb1b3f2c7bd2aaa52643e9710dfa";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/tg/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/tg/firefox-133.0b8.tar.bz2";
       locale = "tg";
       arch = "linux-i686";
-      sha256 = "c6b53362ebe59ded21c4e57886359899d8969525022423a0e05cd9d65463709c";
+      sha256 = "8a80cf4c06a4cb3b690de858bc7b138f3c9444d2678c2273152042e77510deae";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/th/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/th/firefox-133.0b8.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "ac9e2d172e3c8526262d83d93cd0475229af5c0004a7e03b4863f5b283e7f0e9";
+      sha256 = "e94cdc4d72d55365cc334fe3890707b0badd92259a2fe0954810f737a4aa2ff4";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/tl/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/tl/firefox-133.0b8.tar.bz2";
       locale = "tl";
       arch = "linux-i686";
-      sha256 = "b3ea503c94a4263a8c539fde23f7b9d58b4085e1785a83d697f79af5e1cdaf59";
+      sha256 = "59a3d3cdebd6a3619e03d9b2bf3d21967dd7599f9003afc1b591f3c29230c1ac";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/tr/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/tr/firefox-133.0b8.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "31a5595c6baa06652e10a4e7b7d01d65eb0ff31c8104fd0b06562af520177a95";
+      sha256 = "6a71497529786c256a30f0636e434b658552f68b306f3fd521abea7da0a29b27";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/trs/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/trs/firefox-133.0b8.tar.bz2";
       locale = "trs";
       arch = "linux-i686";
-      sha256 = "1abf2d47b26d7034d321d5de6ca26c0a72321bd4aeee2c37a77d35925ea66413";
+      sha256 = "635108cba31ba474a4a58c368f6dc5ea7dd3a53092100d0e90bdb6d5f70c84e1";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/uk/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/uk/firefox-133.0b8.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "2e265909a8f742c79dbaa8857e4e68897d6d9054c44eae6b7c54a7098698c0a7";
+      sha256 = "e57234d817eacb3daeff1a53aa68e71caf1b47afb2a274122a4ab94dc205f854";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/ur/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/ur/firefox-133.0b8.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha256 = "44123f29d3c3457fe90ed82b90e9a4a9bca4fce0766751f57b8f518f28c25633";
+      sha256 = "83921289b2c0d1d618335420f2e87f56083e020530ff017b9a0b78fdd62508d7";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/uz/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/uz/firefox-133.0b8.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "850e944116a2af20a7aa90bba3e6c5373ab61ce822871054b5781b040eca3919";
+      sha256 = "e304ef129f1dbd02f8d10afe78f52c5392974d28456da6593729e26c55c6e59b";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/vi/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/vi/firefox-133.0b8.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "fca3b3ec60297a124d4ba4731b2e06c342b12d466f7d8612a1e88e07dad6836b";
+      sha256 = "9622438d9ee44e8b2c355b32697965db1977ef61aeb04105e48d31e3a103ef1e";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/xh/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/xh/firefox-133.0b8.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha256 = "fbdf1d7bf2ef4846c31e0c1a1cc20ffb1b79e149f5eb2df4bd6df024b9d088c2";
+      sha256 = "0fb1dc33f05b4c089b50ccefeb7a5b49ce21b7d93e6f94a675d54e360f0a1e50";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/zh-CN/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/zh-CN/firefox-133.0b8.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "f64aa4de15054054aa95e0210c6274b251d6ad42cdb04b46a78adc871c1e8e7a";
+      sha256 = "8f978f537258a7fa7b1f685000fd7363ed1ccce20d4d7e70a3aa240bb0ce45f8";
     }
-    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b2/linux-i686/zh-TW/firefox-133.0b2.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/133.0b8/linux-i686/zh-TW/firefox-133.0b8.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "d5023d56de84e3bb34296865f909865f19f53535ad73597020c9ed9537b4dce2";
+      sha256 = "4c39eb2649a2cbf014b07793f2f7519e7587fae8338a4e7cd780755f09731e0a";
     }
     ];
 }
