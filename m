From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: added darwincereska
Date: Mon, 20 Jan 2025 23:12:25 +0000
Message-ID: <375405.patch.affe11f26720@nixpkgs.nixlore.dev>
In-Reply-To: <375405@nixpkgs.nixlore.dev>
References: <375405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375405/commits/affe11f267207c345ab56a403a098290804efebc
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 462 +++-----------------------------
 1 file changed, 38 insertions(+), 424 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 49f0a66f0f79..73da82257592 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -254,14 +254,6 @@
     githubId = 3417013;
     name = "Eske Nielsen";
   };
-  _4r7if3x = {
-    email = "the.artifex@proton.me";
-    matrix = "@4r7if3x:matrix.org";
-    github = "4r7if3x";
-    githubId = 8606282;
-    name = "4r7if3x";
-    keys = [ { fingerprint = "013C ED4B E769 745A CFC3  0F3C F23C 2613 2266 7A12"; } ];
-  };
   _6543 = {
     email = "6543@obermui.de";
     github = "6543";
@@ -612,12 +604,6 @@
     githubId = 25236206;
     name = "Adrian Dole";
   };
-  adrian-gierakowski = {
-    email = "adrian.gierakowski@gmail.com";
-    github = "adrian-gierakowski";
-    githubId = 330177;
-    name = "Adrian Gierakowski";
-  };
   adriangl = {
     email = "adrian@lauterer.it";
     matrix = "@adriangl:pvv.ntnu.no";
@@ -1632,12 +1618,6 @@
     matrix = "@anthonyrsl:matrix.org";
     keys = [ { fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E"; } ];
   };
-  antipatico = {
-    email = "code@bootkit.dev";
-    github = "antipatico";
-    githubId = 14838767;
-    name = "Jacopo Scannella";
-  };
   antoinerg = {
     email = "roygobeil.antoine@gmail.com";
     github = "antoinerg";
@@ -2066,12 +2046,6 @@
     githubId = 869771;
     name = "Kirill Boltaev";
   };
-  aspauldingcode = {
-    email = "aspauldingcode@gmail.com";
-    github = "aspauldingcode";
-    githubId = 10196826;
-    name = "Alex Spaulding";
-  };
   asppsa = {
     email = "asppsa@gmail.com";
     github = "asppsa";
@@ -2135,7 +2109,6 @@
     github = "asymmetric";
     githubId = 101816;
     name = "Lorenzo Manacorda";
-    matrix = "@asymmetric:matrix.dapp.org.uk";
   };
   aszlig = {
     email = "aszlig@nix.build";
@@ -2144,11 +2117,6 @@
     name = "aszlig";
     keys = [ { fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691"; } ];
   };
-  atagen = {
-    name = "atagen";
-    github = "atagen";
-    githubId = 11548989;
-  };
   atalii = {
     email = "taliauster@gmail.com";
     github = "atalii";
@@ -2333,12 +2301,6 @@
     githubId = 59499799;
     keys = [ { fingerprint = "A0FF 4F26 6B80 0B86 726D  EA5B 3C23 C7BD 9945 2036"; } ];
   };
-  av-gal = {
-    email = "alex.v.galvin@gmail.com";
-    github = "av-gal";
-    githubId = 32237198;
-    name = "Alex Galvin";
-  };
   avh4 = {
     email = "gruen0aermel@gmail.com";
     github = "avh4";
@@ -2534,12 +2496,6 @@
     githubId = 66330398;
     name = "Victor Hang";
   };
-  baongoc124 = {
-    email = "baongoc124@gmail.com";
-    github = "baongoc124";
-    githubId = 766221;
-    name = "Ngoc Nguyen";
-  };
   barab-i = {
     email = "barab_i@outlook.com";
     github = "barab-i";
@@ -3241,12 +3197,6 @@
     matrix = "@boozedog:matrix.org";
     name = "David A. Buser";
   };
-  boralg = {
-    name = "boralg";
-    github = "boralg";
-    githubId = 144260188;
-    matrix = "@boralg:matrix.org";
-  };
   borisbabic = {
     email = "boris.ivan.babic@gmail.com";
     github = "borisbabic";
@@ -3338,13 +3288,6 @@
     github = "brendanreis";
     githubId = 10686906;
   };
-  bretek = {
-    email = "josephmadden999@gmail.com";
-    github = "bretek";
-    githubId = 79257746;
-    name = "Joseph Madden";
-    keys = [ { fingerprint = "3CF8 E983 2219 AB4B 0E19  158E 6112 1921 C9F8 117C"; } ];
-  };
   brettlyons = {
     email = "blyons@fastmail.com";
     github = "brettlyons";
@@ -3382,12 +3325,6 @@
     github = "brianmcgillion";
     githubId = 1044263;
   };
-  britter = {
-    name = "Benedikt Ritter";
-    email = "beneritter@gmail.com";
-    github = "britter";
-    githubId = 1327662;
-  };
   brodes = {
     email = "me@brod.es";
     github = "brhoades";
@@ -4320,12 +4257,6 @@
     githubId = 71959829;
     name = "Cleeyv";
   };
-  clemjvdm = {
-    email = "clement.jvdm@gmail.com";
-    github = "clemjvdm";
-    githubId = 131002498;
-    name = "clement";
-  };
   clerie = {
     email = "nix@clerie.de";
     github = "clerie";
@@ -4407,12 +4338,6 @@
     github = "CnTeng";
     githubId = 56501688;
   };
-  cobalt = {
-    email = "cobalt@cobalt.rocks";
-    github = "Chaostheorie";
-    githubId = 42151227;
-    name = "Cobalt";
-  };
   CobaltCause = {
     name = "Charles Hall";
     email = "charles@computer.surgery";
@@ -4930,12 +4855,6 @@
     githubId = 217899;
     name = "Cyryl Płotnicki";
   };
-  cything = {
-    name = "cy";
-    email = "nix@cything.io";
-    github = "cything";
-    githubId = 45041772;
-  };
   d3vil0p3r = {
     name = "Antonio Voza";
     email = "vozaanthony@gmail.com";
@@ -4986,24 +4905,12 @@
     name = "Dov Alperin";
     keys = [ { fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61"; } ];
   };
-  da-luce = {
-    email = "daltonluce42@gmail.com";
-    github = "da-luce";
-    githubId = 102048662;
-    name = "Dalton Luce";
-  };
   damhiya = {
     name = "SoonWon Moon";
     email = "damhiya@gmail.com";
     github = "damhiya";
     githubId = 13533446;
   };
-  damidoug = {
-    email = "contact@damidoug.dev";
-    github = "damidoug";
-    githubId = 75175586;
-    name = "Douglas Damiano";
-  };
   DamienCassou = {
     email = "damien@cassou.me";
     github = "DamienCassou";
@@ -5166,6 +5073,12 @@
     github = "Daru-san";
     githubId = 135046711;
   };
+  darwincereska = {
+    name = "Darwin Cereska";
+    email = "darwin@durrstudios.dev";
+    github = "darwincereska";
+    githubId = 157426553;
+  };
   das-g = {
     email = "nixpkgs@raphael.dasgupta.ch";
     github = "das-g";
@@ -5855,12 +5768,6 @@
     githubId = 11946442;
     name = "Dipin Hora";
   };
-  diredocks = {
-    email = "chensudago@gmail.com";
-    github = "diredocks";
-    githubId = 26994007;
-    name = "Chen Xin";
-  };
   dirkx = {
     email = "dirkx@webweaving.org";
     github = "dirkx";
@@ -5947,11 +5854,6 @@
     githubId = 283316;
     name = "Dane Lipscombe";
   };
-  dlurak = {
-    github = "dlurak";
-    githubId = 84224239;
-    name = "dlurak";
-  };
   dmadisetti = {
     email = "nix@madisetti.me";
     github = "dmadisetti";
@@ -6048,12 +5950,6 @@
     githubId = 57304299;
     keys = [ { fingerprint = "33CD 5C0A 673C C54D 661E  5E4C 0DB5 361B EEE5 30AB"; } ];
   };
-  dopplerian = {
-    name = "Dopplerian";
-    github = "Dopplerian";
-    githubId = 53937537;
-    keys = [ { fingerprint = "BBC4 C071 516B A147 8D07  F9DC D2FD E6EC 2E8C 2BF4"; } ];
-  };
   doriath = {
     email = "tomasz.zurkowski@gmail.com";
     github = "doriath";
@@ -7060,23 +6956,12 @@
     githubId = 2544204;
     name = "Erik Skytthe";
   };
-  esrh = {
-    name = "Eshan Ramesh";
-    email = "esrh@esrh.me";
-    github = "eshrh";
-    githubId = 16175276;
-    keys = [ { fingerprint = "E4CE B0F0 B2EC 09A3 9678  F294 CC7A 7E3C 6CF3 1343"; } ];
-  };
   ethancedwards8 = {
     email = "ethan@ethancedwards.com";
-    matrix = "@ethancedwards8:matrix.org";
     github = "ethancedwards8";
     githubId = 60861925;
     name = "Ethan Carter Edwards";
-    keys = [
-      { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; }
-      { fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE"; }
-    ];
+    keys = [ { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; } ];
   };
   ethercrow = {
     email = "ethercrow@gmail.com";
@@ -7422,7 +7307,7 @@
     github = "FedX-sudo";
     githubId = 66258975;
     name = "Fedx sudo";
-    matrix = "@fedx:matrix.org";
+    matrix = "fedx:matrix.org";
   };
   fee1-dead = {
     email = "ent3rm4n@gmail.com";
@@ -7439,7 +7324,7 @@
   felbinger = {
     name = "Nico Felbinger";
     email = "nico@felbinger.eu";
-    matrix = "@nicof2000:matrix.org";
+    matrix = "@nico:felbinger.eu";
     github = "felbinger";
     githubId = 26925347;
     keys = [ { fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4"; } ];
@@ -7459,12 +7344,6 @@
     name = "Felix Albrigtsen";
     matrix = "@felixalb:feal.no";
   };
-  felixdorn = {
-    name = "Félix";
-    matrix = "@d:xfe.li";
-    github = "felixdorn";
-    githubId = 55788595;
-  };
   felixscheinost = {
     name = "Felix Scheinost";
     email = "felix.scheinost@posteo.de";
@@ -7976,12 +7855,6 @@
     githubId = 248148;
     name = "Sigrid Solveig Haflínudóttir";
   };
-  ftsimas = {
-    name = "Filippos Tsimas";
-    email = "filippos.tsimas@outlook.com";
-    github = "ftsimas";
-    githubId = 47324723;
-  };
   fuerbringer = {
     email = "severin@fuerbringer.info";
     github = "fuerbringer";
@@ -8344,11 +8217,10 @@
     name = "Tobias Happ";
   };
   getchoo = {
-    name = "Seth Flynn";
     email = "getchoo@tuta.io";
-    matrix = "@getchoo:matrix.org";
     github = "getchoo";
     githubId = 48872998;
+    name = "Seth";
   };
   getpsyched = {
     name = "Priyanshu Tripathi";
@@ -9308,13 +9180,6 @@
     githubId = 287215;
     keys = [ { fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15"; } ];
   };
-  hlad = {
-    email = "hlad+nix@hlad.org";
-    name = "Marek Hladky";
-    matrix = "@hlad:hlad.org";
-    github = "hlad";
-    githubId = 6285728;
-  };
   hleboulanger = {
     email = "hleboulanger@protonmail.com";
     name = "Harold Leboulanger";
@@ -9875,12 +9740,6 @@
     githubId = 36667224;
     name = "Yingchi Long";
   };
-  IncredibleLaser = {
-    github = "IncredibleLaser";
-    githubId = 45564436;
-    matrix = "@incrediblelaser:tchncs.de";
-    name = "Gereon Schomber";
-  };
   indexyz = {
     email = "indexyz@pm.me";
     github = "5aaee9";
@@ -10231,12 +10090,6 @@
     githubId = 45084216;
     keys = [ { fingerprint = "1BF9 8D10 E0D0 0B41 5723  5836 4C13 3A84 E646 9228"; } ];
   };
-  jaculabilis = {
-    name = "Tim Van Baak";
-    email = "tim.vanbaak@gmail.com";
-    github = "Jaculabilis";
-    githubId = 10787844;
-  };
   jaduff = {
     email = "jdduffpublic@proton.me";
     github = "jaduff";
@@ -10482,14 +10335,6 @@
     githubId = 938744;
     name = "John Chadwick";
   };
-  jcollie = {
-    email = "jeff@ocjtech.us";
-    github = "jcollie";
-    githubId = 740022;
-    matrix = "@jeff:ocjtech.us";
-    name = "Jeffrey C. Ollie";
-    keys = [ { fingerprint = "A8CF 5B72 ABC3 9A17 3FEA  620E 6F86 035A 6D97 044E"; } ];
-  };
   jcouyang = {
     email = "oyanglulu@gmail.com";
     github = "jcouyang";
@@ -11112,6 +10957,12 @@
     github = "johnpyp";
     githubId = 20625636;
   };
+  johnramsden = {
+    email = "johnramsden@riseup.net";
+    github = "johnramsden";
+    githubId = 8735102;
+    name = "John Ramsden";
+  };
   johnrichardrinehart = {
     email = "johnrichardrinehart@gmail.com";
     github = "johnrichardrinehart";
@@ -11232,11 +11083,11 @@
     githubId = 13179;
   };
   jopejoe1 = {
-    email = "nixpkgs@missing.ninja";
+    email = "johannes@joens.email";
     matrix = "@jopejoe1:matrix.org";
     github = "jopejoe1";
     githubId = 34899572;
-    name = "jopejoe1";
+    name = "Johannes Jöns";
   };
   jordanisaacs = {
     name = "Jordan Isaacs";
@@ -11809,12 +11660,6 @@
     githubId = 1730718;
     name = "Hideaki Kawai";
   };
-  kaylorben = {
-    email = "blkaylor22@gmail.com";
-    github = "kaylorben";
-    githubId = 41012641;
-    name = "Benjamin Kaylor";
-  };
   kazcw = {
     email = "kaz@lambdaverse.org";
     github = "kazcw";
@@ -12348,12 +12193,6 @@
     githubId = 1903418;
     name = "Kovacsics Robert";
   };
-  kpcyrd = {
-    email = "git@rxv.cc";
-    github = "kpcyrd";
-    githubId = 7763184;
-    name = "kpcyrd";
-  };
   kquick = {
     email = "quick@sparq.org";
     github = "kquick";
@@ -12614,12 +12453,6 @@
     githubId = 168301;
     name = "Victor Engmark";
   };
-  l1npengtul = {
-    email = "l1npengtul@l1npengtul.lol";
-    github = "l1npengtul";
-    githubId = 35755164;
-    name = "l1npengtul";
-  };
   l33tname = {
     name = "l33tname";
     email = "hi@l33t.name";
@@ -12879,7 +12712,7 @@
   };
   lenny = {
     name = "Lenny.";
-    matrix = "@lenny:flipdot.org";
+    matrix = "lenny@flipdot.org";
     keys = [ { fingerprint = "6D63 2D4D 0CFE 8D53 F5FD  C7ED 738F C800 6E9E A634"; } ];
   };
   leo248 = {
@@ -13421,12 +13254,6 @@
     githubId = 37505890;
     name = "Luis Wirth";
   };
-  lu1a = {
-    email = "lu5a@proton.me";
-    github = "lu1a";
-    githubId = 83420438;
-    name = "Lewis";
-  };
   LucaGuerra = {
     email = "luca@guerra.sh";
     github = "LucaGuerra";
@@ -13703,12 +13530,6 @@
     githubId = 7910815;
     name = "Alex McGrath";
   };
-  lyn = {
-    name = "Lyn";
-    matrix = "@lynatic:catgirl.cloud";
-    github = "lynatic1337";
-    githubId = 39234676;
-  };
   lyndeno = {
     name = "Lyndon Sanche";
     email = "lsanche@lyndeno.ca";
@@ -13853,17 +13674,6 @@
     githubId = 24735185;
     name = "Mahmoud Ayman";
   };
-  mahtaran = {
-    email = "luka.leer@gmail.com";
-    github = "mahtaran";
-    githubId = 22727323;
-    name = "Luka Leer";
-    keys = [
-      {
-        fingerprint = "C7FF B72E 0527 423A D470  E132 AA82 C4EB CB16 82E0";
-      }
-    ];
-  };
   majesticmullet = {
     email = "hoccthomas@gmail.com.au";
     github = "MajesticMullet";
@@ -13906,13 +13716,6 @@
     githubId = 1678126;
     name = "Marco A L Barbosa";
   };
-  malik = {
-    name = "Malik";
-    email = "abdelmalik.najhi@stud.hs-kempten.de";
-    github = "malikwirin";
-    githubId = 117918464;
-    keys = [ { fingerprint = "B5ED 595C 8C7E 133C 6B68  63C8 CFEF 1E35 0351 F72D"; } ];
-  };
   malo = {
     email = "mbourgon@gmail.com";
     github = "malob";
@@ -15014,6 +14817,12 @@
     name = "Marcin Mikuła";
     keys = [ { fingerprint = "5547 2A56 AC30 69C9 15C8  B98D 997F 71FA 1D74 6E37"; } ];
   };
+  milahu = {
+    email = "milahu@gmail.com";
+    github = "milahu";
+    githubId = 12958815;
+    name = "Milan Hauth";
+  };
   milesbreslin = {
     email = "milesbreslin@gmail.com";
     github = "MilesBreslin";
@@ -15135,12 +14944,6 @@
     githubId = 54669781;
     keys = [ { fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA"; } ];
   };
-  misilelab = {
-    name = "misilelab";
-    email = "misileminecord@gmail.com";
-    github = "misilelab";
-    githubId = 74066467;
-  };
   mislavzanic = {
     email = "mislavzanic3@gmail.com";
     github = "mislavzanic";
@@ -15439,12 +15242,6 @@
     githubId = 44561540;
     name = "Synth Morxemplum";
   };
-  MostafaKhaled = {
-    email = "mostafa.khaled.5422@gmail.com";
-    github = "mostafa-khaled775";
-    githubId = 112074172;
-    name = "Mostafa Khaled";
-  };
   MostAwesomeDude = {
     email = "cds@corbinsimpson.com";
     github = "MostAwesomeDude";
@@ -15772,12 +15569,6 @@
     githubId = 38578268;
     name = "Morgan Wolfe";
   };
-  mx2uller = {
-    email = "mx2uller@pm.me";
-    github = "mx2uller";
-    githubId = 93703653;
-    name = "Marko Müller";
-  };
   mxkrsv = {
     email = "mxkrsv@disroot.org";
     github = "mxkrsv";
@@ -15806,18 +15597,6 @@
     githubId = 9636071;
     name = "Myrl Hex";
   };
-  myypo = {
-    email = "nikirsmcgl@gmail.com";
-    github = "myypo";
-    githubId = 110892040;
-    name = "Mykyta Polchanov";
-  };
-  mzabani = {
-    email = "mzabani@gmail.com";
-    github = "mzabani";
-    githubId = 4662691;
-    name = "Marcelo Zabani";
-  };
   mzacho = {
     email = "nixpkgs@martinzacho.net";
     github = "mzacho";
@@ -15963,12 +15742,6 @@
     email = "nathaniel.brough@gmail.com";
     name = "Nathaniel Brough";
   };
-  nathanregner = {
-    email = "nathanregner@gmail.com";
-    github = "nathanregner";
-    githubId = 9659564;
-    name = "Nathan Regner";
-  };
   nathanruiz = {
     email = "nathanruiz@protonmail.com";
     github = "nathanruiz";
@@ -16598,18 +16371,6 @@
     githubId = 3521180;
     name = "Tom Sydney Kerckhove";
   };
-  normalcea = {
-    name = "normalcea";
-    email = "normalc@posteo.net";
-    github = "normalcea";
-    githubId = 190049873;
-    keys = [
-      {
-        fingerprint = "6057 1155 7BA4 B922 66D6 2064 3DE3 BCB2 142A 8C71";
-      }
-    ];
-    matrix = "@normalcea:matrix.org";
-  };
   nosewings = {
     name = "Nicholas Coltharp";
     email = "coltharpnicholas@gmail.com";
@@ -16655,12 +16416,6 @@
     githubId = 126072875;
     name = "nova madeline";
   };
-  novaviper = {
-    email = "coder.nova99@mailbox.org";
-    github = "novaviper";
-    githubId = 7191115;
-    name = "Nova Leary";
-  };
   novoxd = {
     email = "radnovox@gmail.com";
     github = "novoxd";
@@ -16747,13 +16502,6 @@
     githubId = 22592293;
     name = "Kartik Gokte";
   };
-  nullcube = {
-    email = "nullcub3@gmail.com";
-    name = "NullCube";
-    github = "nullcub3";
-    githubId = 51034487;
-    matrix = "@nullcube:matrix.org";
-  };
   nullishamy = {
     email = "spam@amyerskine.me";
     name = "nullishamy";
@@ -16761,16 +16509,10 @@
     githubId = 99221043;
   };
   numinit = {
-    email = "me+nixpkgs@numin.it";
-    name = "Morgan Jones";
+    email = "me@numin.it";
     github = "numinit";
     githubId = 369111;
-    keys = [
-      # >=2025
-      { fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491"; }
-      # <=2024
-      { fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF"; }
-    ];
+    name = "Morgan Jones";
   };
   numkem = {
     name = "Sebastien Bariteau";
@@ -17087,12 +16829,6 @@
     github = "jackyliu16";
     githubId = 50787361;
   };
-  one-d-wide = {
-    name = "Remy D. Farley";
-    email = "one-d-wide@protonmail.com";
-    github = "one-d-wide";
-    githubId = 116499566;
-  };
   onemoresuza = {
     name = "Coutinho de Souza";
     email = "dev@onemoresuza.com";
@@ -17209,12 +16945,6 @@
     githubId = 7820716;
     name = "orthros";
   };
-  osbm = {
-    email = "osmanfbayram@gmail.com";
-    github = "osbm";
-    githubId = 74963545;
-    name = "Osman Bayram";
-  };
   osener = {
     email = "ozan@ozansener.com";
     github = "ozanmakes";
@@ -17265,14 +16995,6 @@
     githubId = 108072;
     name = "Slawomir Gonet";
   };
-  outfoxxed = {
-    name = "outfoxxed";
-    email = "nixpkgs@outfoxxed.me";
-    matrix = "@outfoxxed:outfoxxed.me";
-    github = "outfoxxed";
-    githubId = 83010835;
-    keys = [ { fingerprint = "0181 FF89 4F34 7FCC EB06  5710 4C88 A185 FB89 301E"; } ];
-  };
   ovlach = {
     email = "ondrej@vlach.xyz";
     name = "Ondrej Vlach";
@@ -17567,12 +17289,6 @@
     githubId = 25278658;
     name = "Patrick Widmer";
   };
-  paukaifler = {
-    email = "pau@kaifler.me";
-    github = "PauKaifler";
-    githubId = 81905706;
-    name = "Pau Kaifler";
-  };
   paulsmith = {
     email = "paulsmith@pobox.com";
     github = "paulsmith";
@@ -18368,13 +18084,6 @@
     github = "potb";
     githubId = 10779093;
   };
-  pouya = {
-    email = "me@pouyacode.net";
-    github = "pouya-abbassi";
-    githubId = 8519318;
-    name = "Pouya Abbasi";
-    keys = [ { fingerprint = "8CC7 EB15 3563 4205 E9C2  AAD9 AF5A 5A4A D4FD 8797"; } ];
-  };
   poweredbypie = {
     name = "poweredbypie";
     github = "poweredbypie";
@@ -18690,8 +18399,8 @@
   };
   pwnwriter = {
     name = "Nabeen Tiwaree";
-    email = "hi@pwnwriter.me";
-    keys = [ { fingerprint = "C153 DE7C 0A0D 432E F033  2B0B A524 11EC 5582 DE3A"; } ];
+    email = "hey@pwnwriter.xyz";
+    keys = [ { fingerprint = "B681 763F 9B5B DF27 9A13  9E0C 0544 A89B C519 20AA"; } ];
     github = "pwnwriter";
     githubId = 90331517;
   };
@@ -18864,12 +18573,6 @@
     githubId = 40905037;
     name = "qwqawawow";
   };
-  qxrein = {
-    email = "mnv07@proton.me";
-    github = "qxrein";
-    githubId = 101001298;
-    name = "qxrein";
-  };
   qyliss = {
     email = "hi@alyssa.is";
     github = "alyssais";
@@ -19033,7 +18736,6 @@
   };
   rapiteanu = {
     email = "rapiteanu.catalin@gmail.com";
-    matrix = "@catalin:one.ems.host";
     github = "Steinhagen";
     githubId = 4029937;
     name = "Viorel-Cătălin Răpițeanu";
@@ -19529,12 +19231,6 @@
     githubId = 807447;
     name = "Robert Scott";
   };
-  Rishik-Y = {
-    name = "Rishik Yalamanchili";
-    email = "202301258@daiict.ac.in";
-    github = "Rishik-Y";
-    githubId = 73787402;
-  };
   risson = {
     name = "Marc Schmitt";
     email = "marc.schmitt@risson.space";
@@ -20196,7 +19892,7 @@
     github = "rytswd";
     githubId = 23435099;
     name = "Ryota";
-    keys = [ { fingerprint = "2FAC 1A25 5175 125E F60B  BC04 B89E C8B6 EE43 39C4"; } ];
+    keys = [ { fingerprint = "537E 712F 0EC3 91C2 B47F  56E2 EB5D 1A84 5333 43BB"; } ];
   };
   ryze = {
     name = "Ryze";
@@ -20504,11 +20200,6 @@
     githubId = 3958212;
     name = "Tom Sorlie";
   };
-  scd31 = {
-    name = "scd31";
-    github = "scd31";
-    githubId = 57571338;
-  };
   schinmai-akamai = {
     email = "schinmai@akamai.com";
     github = "tchinmai7";
@@ -20715,13 +20406,6 @@
     githubId = 71049646;
     keys = [ { fingerprint = "8BDF DFB5 6842 2393 82A0  441B 9238 BC70 9E05 516A"; } ];
   };
-  sehqlr = {
-    name = "Sam Hatfield";
-    email = "hey@samhatfield.me";
-    matrix = "@sehqlr:matrix.org";
-    github = "sehqlr";
-    githubId = 2746852;
-  };
   sei40kr = {
     name = "Seong Yong-ju";
     email = "sei40kr@gmail.com";
@@ -20952,12 +20636,6 @@
     githubId = 16765155;
     name = "Shardul Baral";
   };
-  sharpchen = {
-    github = "sharpchen";
-    githubId = 77432836;
-    name = "sharpchen";
-    email = "rui.chen.sharp@gmail.com";
-  };
   sharzy = {
     email = "me@sharzy.in";
     github = "SharzyL";
@@ -21192,12 +20870,6 @@
     githubId = 174749595;
     keys = [ { fingerprint = "E3CD E225 47C6 2DB6 6CCD  BC06 CC3A E2EA 0000 0000"; } ];
   };
-  sigmike = {
-    email = "mike+nixpkgs@lepton.fr";
-    github = "sigmike";
-    githubId = 28259;
-    name = "Michael Witrant";
-  };
   sikmir = {
     email = "sikmir@disroot.org";
     matrix = "@sikmir:matrix.org";
@@ -21370,12 +21042,6 @@
     githubId = 49844593;
     name = "skovati";
   };
-  skowalak = {
-    github = "skowalak";
-    githubId = 26260032;
-    name = "Sebastian Kowalak";
-    matrix = "@scl:tchncs.de";
-  };
   skyesoss = {
     name = "Skye Soss";
     matrix = "@skyesoss:matrix.org";
@@ -21789,12 +21455,6 @@
     github = "srounce";
     githubId = 60792;
   };
-  srv6d = {
-    name = "Marvin Vogt";
-    github = "SRv6d";
-    githubId = 18124752;
-    email = "m@rvinvogt.com";
-  };
   Srylax = {
     name = "Srylax";
     email = "srylax+nixpkgs@srylax.dev";
@@ -21918,13 +21578,6 @@
     githubId = 22163194;
     name = "Stel Abrego";
   };
-  stellessia = {
-    name = "Rachel Podya";
-    email = "homicide@disroot.org";
-    github = "stellessia";
-    githubId = 81514356;
-    keys = [ { fingerprint = "38E8 7F79 AE86 CA98 F8BC  45F8 1060 00A0 5E5B DB90"; } ];
-  };
   stepbrobd = {
     name = "Yifei Sun";
     email = "ysun@hey.com";
@@ -22006,13 +21659,6 @@
     githubId = 853468;
     name = "Steven Roose";
   };
-  stevestreza = {
-    email = "nixpkgs@stevestreza.com";
-    github = "stevestreza";
-    githubId = 28552;
-    name = "Steve Streza";
-    keys = [ { fingerprint = "DFED 4E42 34E7 348C 57D4  6568 C4DC 30F8 5ABC 6FA1"; } ];
-  };
   stianlagstad = {
     email = "stianlagstad@gmail.com";
     github = "stianlagstad";
@@ -22557,12 +22203,6 @@
     github = "teatwig";
     githubId = 18734648;
   };
-  tebriel = {
-    email = "tebriel@frodux.in";
-    name = "tebriel";
-    github = "tebriel";
-    githubId = 821688;
-  };
   techknowlogick = {
     email = "techknowlogick@gitea.com";
     github = "techknowlogick";
@@ -22978,6 +22618,11 @@
     github = "thilobillerbeck";
     githubId = 7442383;
   };
+  thinnerthinker = {
+    name = "thinnerthinker";
+    github = "thinnerthinker";
+    githubId = 144260188;
+  };
   thled = {
     name = "Thomas Le Duc";
     email = "dev@tleduc.de";
@@ -23314,12 +22959,6 @@
     githubId = 178444;
     name = "Thomas Bereknyei";
   };
-  tombert = {
-    email = "thomas@gebert.app";
-    github = "tombert";
-    githubId = 2027925;
-    name = "Thomas Gebert";
-  };
   tomfitzhenry = {
     email = "tom@tom-fitzhenry.me.uk";
     github = "tomfitzhenry";
@@ -23509,12 +23148,6 @@
     githubId = 504580;
     name = "Thibaut Robert";
   };
-  tropf = {
-    name = "tropf";
-    matrix = "@tropf:matrix.org";
-    github = "tropf";
-    githubId = 29873239;
-  };
   troydm = {
     email = "d.geurkov@gmail.com";
     github = "troydm";
@@ -23913,12 +23546,6 @@
     githubId = 2212422;
     name = "uwap";
   };
-  uxodb = {
-    name = "uxodb";
-    matrix = "@uxodb:matrix.org";
-    github = "uxodb";
-    githubId = 20535246;
-  };
   V = {
     name = "V";
     email = "v@anomalous.eu";
@@ -24684,13 +24311,6 @@
     githubId = 20464732;
     name = "Willi Butz";
   };
-  willow_ch = {
-    email = "nix@w.wolo.dev";
-    github = "spaghetus";
-    githubId = 28763739;
-    name = "Willow Carlson-Huber";
-    keys = [ { fingerprint = "FE21E0981CDFD50ADD086423C21A693BA4693A60"; } ];
-  };
   willswats = {
     email = "williamstuwatson@gmail.com";
     github = "willswats";
@@ -25212,12 +24832,6 @@
     githubId = 58453832;
     keys = [ { fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4"; } ];
   };
-  yechielw = {
-    name = "yechielw";
-    email = "yechielworen@gmail.com";
-    github = "yechielw";
-    githubId = 41305372;
-  };
   yelite = {
     name = "Lite Ye";
     email = "yelite958@gmail.com";
@@ -25386,8 +25000,8 @@
   yuka = {
     email = "yuka@yuka.dev";
     matrix = "@yuka:yuka.dev";
-    github = "yuyuyureka";
-    githubId = 193895068;
+    github = "yu-re-ka";
+    githubId = 86169957;
     name = "Yureka";
   };
   Yumasi = {
@@ -25810,4 +25424,4 @@
     name = "Mathias Zhang";
   };
 }
-# Keep the list alphabetically sorted.
+# Keep the list alphabetically sorted.
\ No newline at end of file
