From: "quinneden" <quinn@qeden.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add quinneden
Date: Sun, 15 Jun 2025 05:07:26 +0000
Message-ID: <416870.patch.e4778fb7d7fc@nixpkgs.nixlore.dev>
In-Reply-To: <416870@nixpkgs.nixlore.dev>
References: <416870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416870/commits/e4778fb7d7fcc9714edd067971a20f61859f7b6c
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 130 +++++++-------------------------
 1 file changed, 28 insertions(+), 102 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c45018a4b839..30c71e972933 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -531,11 +531,7 @@
     github = "acaloiaro";
     matrix = "@adriano@beeper.com";
     name = "Adriano Caloiaro";
-    keys = [
-      {
-        fingerprint = "DCBD 2175 8A30 9C1F 41D7  A0FC 890F FDB1 1860 FE1C";
-      }
-    ];
+    keys = [ { fingerprint = "DCBD 2175 8A30 9C1F 41D7  A0FC 890F FDB1 1860 FE1C"; } ];
   };
   Acconut = {
     email = "marius@transloadit.com";
@@ -1064,11 +1060,7 @@
     githubId = 16022854;
     matrix = "@albertodvp:matrix.org";
     name = "Alberto Fanton";
-    keys = [
-      {
-        fingerprint = "63FD 3A4F 4832 946C B808  8E3C C852 4052 69E7 A087";
-      }
-    ];
+    keys = [ { fingerprint = "63FD 3A4F 4832 946C B808  8E3C C852 4052 69E7 A087"; } ];
   };
   aldenparker = {
     github = "aldenparker";
@@ -1246,11 +1238,7 @@
     githubId = 36565196;
     name = "Alikind System";
 
-    keys = [
-      {
-        fingerprint = "7D31 15DC D912 C15A 2781  F7BB 511C B44B C752 2A89";
-      }
-    ];
+    keys = [ { fingerprint = "7D31 15DC D912 C15A 2781  F7BB 511C B44B C752 2A89"; } ];
   };
   alirezameskin = {
     email = "alireza.meskin@gmail.com";
@@ -3990,9 +3978,7 @@
     github = "cageyv";
     githubId = 51059484;
     name = "Vladmir Samoylov";
-    keys = [
-      { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; }
-    ];
+    keys = [ { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; } ];
   };
   CaiqueFigueiredo = {
     email = "public@caiquefigueiredo.me";
@@ -4059,11 +4045,7 @@
     matrix = "@cameo007:mintux.de";
     github = "Cameo007";
     githubId = 80521473;
-    keys = [
-      {
-        fingerprint = "2D62 24B9 1250 86AF E318 12A0 F1D1 5228 0511 FB91";
-      }
-    ];
+    keys = [ { fingerprint = "2D62 24B9 1250 86AF E318 12A0 F1D1 5228 0511 FB91"; } ];
   };
   camerondugan = {
     email = "cameron.dugan@protonmail.com";
@@ -5750,9 +5732,7 @@
     github = "DataHearth";
     githubId = 28595242;
     name = "DataHearth";
-    keys = [
-      { fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A"; }
-    ];
+    keys = [ { fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A"; } ];
   };
   dav-wolff = {
     email = "nixpkgs@dav.dev";
@@ -7964,11 +7944,7 @@
     name = "Jakob Beckmann";
     github = "f4z3r";
     githubId = 32326425;
-    keys = [
-      {
-        fingerprint = "358A 6251 E2ED EDC1 9717  14A7 96A8 BA6E C871 2183";
-      }
-    ];
+    keys = [ { fingerprint = "358A 6251 E2ED EDC1 9717  14A7 96A8 BA6E C871 2183"; } ];
   };
   fab = {
     email = "mail@fabian-affolter.ch";
@@ -8269,11 +8245,7 @@
     github = "FirelightFlagboy";
     githubId = 30697622;
     name = "Firelight Flagboy";
-    keys = [
-      {
-        fingerprint = "D6E2 4BD5 680C 609D D146  99B4 4304 CE0B A5E8 67D1";
-      }
-    ];
+    keys = [ { fingerprint = "D6E2 4BD5 680C 609D D146  99B4 4304 CE0B A5E8 67D1"; } ];
   };
   FireyFly = {
     email = "nix@firefly.nu";
@@ -9160,11 +9132,7 @@
     github = "gileri";
     githubId = 493438;
     name = "Éric Gillet";
-    keys = [
-      {
-        fingerprint = "E478 85DC 8F33 FA86 D3FC  183D 80A8 14DB 8ED5 70BC";
-      }
-    ];
+    keys = [ { fingerprint = "E478 85DC 8F33 FA86 D3FC  183D 80A8 14DB 8ED5 70BC"; } ];
   };
   gilice = {
     email = "gilice@proton.me";
@@ -11596,11 +11564,7 @@
     email = "jess+nix@jessie.cafe";
     github = "ttrssreal";
     githubId = 43591752;
-    keys = [
-      {
-        fingerprint = "8092 3BD1 ECD0 E436 671D  C8E9 BA33 5068 6C91 8606";
-      }
-    ];
+    keys = [ { fingerprint = "8092 3BD1 ECD0 E436 671D  C8E9 BA33 5068 6C91 8606"; } ];
   };
   jessemoore = {
     email = "jesse@jessemoore.dev";
@@ -11763,11 +11727,7 @@
     github = "jiriks74";
     githubId = 54378412;
     matrix = "@jiriks74:matrix.org";
-    keys = [
-      {
-        fingerprint = "563AC7887FD6414714A6ACAC1D5E30D3DB2264DE";
-      }
-    ];
+    keys = [ { fingerprint = "563AC7887FD6414714A6ACAC1D5E30D3DB2264DE"; } ];
   };
   jirkamarsik = {
     email = "jiri.marsik89@gmail.com";
@@ -14893,11 +14853,7 @@
     github = "Lykos153";
     githubId = 6453662;
     name = "Silvio Ankermann";
-    keys = [
-      {
-        fingerprint = "8D47 6294 7205 541C 62A4  9C88 F422 6CA3 971C 4E97";
-      }
-    ];
+    keys = [ { fingerprint = "8D47 6294 7205 541C 62A4  9C88 F422 6CA3 971C 4E97"; } ];
   };
   lyn = {
     name = "Lyn";
@@ -15093,11 +15049,7 @@
     github = "mahtaran";
     githubId = 22727323;
     name = "Luka Leer";
-    keys = [
-      {
-        fingerprint = "C7FF B72E 0527 423A D470  E132 AA82 C4EB CB16 82E0";
-      }
-    ];
+    keys = [ { fingerprint = "C7FF B72E 0527 423A D470  E132 AA82 C4EB CB16 82E0"; } ];
   };
   mahyarmirrashed = {
     email = "mah.mirr@gmail.com";
@@ -15474,11 +15426,7 @@
     github = "mateusauler";
     githubId = 24767687;
     name = "Mateus Auler";
-    keys = [
-      {
-        fingerprint = "A09D C093 3C37 4BFC 2B5A  269F 80A5 D62F 6EB7 D9F0";
-      }
-    ];
+    keys = [ { fingerprint = "A09D C093 3C37 4BFC 2B5A  269F 80A5 D62F 6EB7 D9F0"; } ];
   };
   math-42 = {
     email = "matheus.4200@gmail.com";
@@ -15550,11 +15498,7 @@
     github = "mattfield";
     githubId = 686826;
     name = "Matt Field";
-    keys = [
-      {
-        fingerprint = "8BEE 1295 D9EC 9560 0273  7E57 45B8 21B5 CB29 C07A";
-      }
-    ];
+    keys = [ { fingerprint = "8BEE 1295 D9EC 9560 0273  7E57 45B8 21B5 CB29 C07A"; } ];
   };
   matthew-levan = {
     email = "matthew@coeli.network";
@@ -18101,11 +18045,7 @@
     email = "normalc@posteo.net";
     github = "normalcea";
     githubId = 190049873;
-    keys = [
-      {
-        fingerprint = "6057 1155 7BA4 B922 66D6 2064 3DE3 BCB2 142A 8C71";
-      }
-    ];
+    keys = [ { fingerprint = "6057 1155 7BA4 B922 66D6 2064 3DE3 BCB2 142A 8C71"; } ];
     matrix = "@normalcea:matrix.org";
   };
   nosewings = {
@@ -20149,11 +20089,7 @@
     matrix = "@prince213:matrix.org";
     github = "Prince213";
     githubId = 25235514;
-    keys = [
-      {
-        fingerprint = "2589 45E5 C556 7B4D B36C  3E28 A64B 5235 356E 16D1";
-      }
-    ];
+    keys = [ { fingerprint = "2589 45E5 C556 7B4D B36C  3E28 A64B 5235 356E 16D1"; } ];
   };
   princemachiavelli = {
     name = "Josh Hoffer";
@@ -20581,6 +20517,12 @@
     githubId = 39039420;
     name = "Quinn Dougherty";
   };
+  quinneden = {
+    email = "quinn@qeden.dev";
+    github = "quinneden";
+    githubId = 125415641;
+    name = "Quinn Edenfield";
+  };
   QuiNzX = {
     name = "QuiNz-";
     github = "QuiNzX";
@@ -21336,9 +21278,7 @@
     matrix = "@ritiek:matrix.org";
     github = "ritiek";
     githubId = 20314742;
-    keys = [
-      { fingerprint = "66FF 6099 7B04 845F F4C0  CB4F EB6F C9F9 FC96 4257"; }
-    ];
+    keys = [ { fingerprint = "66FF 6099 7B04 845F F4C0  CB4F EB6F C9F9 FC96 4257"; } ];
   };
   rixed = {
     email = "rixed-github@happyleptic.org";
@@ -24182,11 +24122,7 @@
     github = "sweiglbosker";
     githubId = 124390044;
     name = "Stefan Weigl-Bosker";
-    keys = [
-      {
-        fingerprint = "B520 0ABF BD21 3FC9 C17C  6DB9 1291 CBBC F3B9 F225";
-      }
-    ];
+    keys = [ { fingerprint = "B520 0ABF BD21 3FC9 C17C  6DB9 1291 CBBC F3B9 F225"; } ];
   };
   swendel = {
     name = "Sebastian Wendel";
@@ -24390,11 +24326,7 @@
     github = "talhaHavadar";
     githubId = 6908462;
     name = "Talha Can Havadar";
-    keys = [
-      {
-        fingerprint = "1E13 12DF 4B71 58B6 EBF9  DE78 2574 3879 62FE B0D1";
-      }
-    ];
+    keys = [ { fingerprint = "1E13 12DF 4B71 58B6 EBF9  DE78 2574 3879 62FE B0D1"; } ];
   };
   taliyahwebb = {
     email = "taliyahmail@proton.me";
@@ -24968,9 +24900,7 @@
     github = "thevar1able";
     githubId = 875885;
     name = "Konstantin Bogdanov";
-    keys = [
-      { fingerprint = "3221 7A73 EB95 0E9E E550  36A3 DB39 9448 D9FE 52F1"; }
-    ];
+    keys = [ { fingerprint = "3221 7A73 EB95 0E9E E550  36A3 DB39 9448 D9FE 52F1"; } ];
   };
   theverygaming = {
     name = "theverygaming";
@@ -26900,11 +26830,7 @@
     email = "contact@thewizard.link";
     github = "wizardlink";
     githubId = 26727907;
-    keys = [
-      {
-        fingerprint = "A1D3 A2B4 E14B D7C0 445B  B749 A576 7B54 367C FBDF";
-      }
-    ];
+    keys = [ { fingerprint = "A1D3 A2B4 E14B D7C0 445B  B749 A576 7B54 367C FBDF"; } ];
   };
   wizeman = {
     email = "rcorreia@wizy.org";
