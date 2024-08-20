From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] elpa-packages: updated 2024-08-20 (from overlay)
Date: Tue, 20 Aug 2024 15:23:52 +0000
Message-ID: <336085.patch.f5b3a9cd32d9@nixpkgs.nixlore.dev>
In-Reply-To: <336085@nixpkgs.nixlore.dev>
References: <336085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336085/commits/f5b3a9cd32d98a3cbcd318592fa468052dfb0c87
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/elpa-generated.nix   | 1458 ++++++-----------
 1 file changed, 480 insertions(+), 978 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index 9610c4070262..d9839c4d46e5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -46,7 +46,6 @@
   activities = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       persist,
@@ -54,15 +53,12 @@
     elpaBuild {
       pname = "activities";
       ename = "activities";
-      version = "0.7";
+      version = "0.7.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/activities-0.7.tar";
-        sha256 = "1775cdk9hv257m6l7icg247fc36g7lwgjg8iivj52m6qg7p7cz9g";
+        url = "https://elpa.gnu.org/packages/activities-0.7.1.tar";
+        sha256 = "1khhkfyy251mag5zqybsvfg3sak0aac1qlsdl1wyiin7f6sq9563";
       };
-      packageRequires = [
-        emacs
-        persist
-      ];
+      packageRequires = [ persist ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/activities.html";
         license = lib.licenses.free;
@@ -72,7 +68,6 @@
   ada-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       gnat-compiler,
       lib,
@@ -88,7 +83,6 @@
         sha256 = "10k514al716qjx3qg1m4k1rnf70fa73vrmmx3pp75zrw1d0db9y6";
       };
       packageRequires = [
-        emacs
         gnat-compiler
         uniquify-files
         wisi
@@ -144,7 +138,6 @@
   adjust-parens = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -156,7 +149,7 @@
         url = "https://elpa.gnu.org/packages/adjust-parens-3.2.tar";
         sha256 = "1gdlykg7ix3833s40152p1ji4r1ycp18niqjr1f994y4ydqxq8yl";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/adjust-parens.html";
         license = lib.licenses.free;
@@ -166,7 +159,6 @@
   advice-patch = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -178,7 +170,7 @@
         url = "https://elpa.gnu.org/packages/advice-patch-0.1.tar";
         sha256 = "0km891648k257k4d6hbrv6jyz9663kww8gfarvzf9lv8i4qa5scp";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/advice-patch.html";
         license = lib.licenses.free;
@@ -188,7 +180,6 @@
   aggressive-completion = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -200,7 +191,7 @@
         url = "https://elpa.gnu.org/packages/aggressive-completion-1.7.tar";
         sha256 = "0d388w0yjpjzhqlar9fjrxsjxma09j8as6758sswv01r084gpdbk";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/aggressive-completion.html";
         license = lib.licenses.free;
@@ -210,7 +201,6 @@
   aggressive-indent = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -222,7 +212,7 @@
         url = "https://elpa.gnu.org/packages/aggressive-indent-1.10.0.tar";
         sha256 = "1c27g9qhqc4bh96bkxdcjbrhiwi7kzki1l4yhxvyvwwarisl6c7b";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/aggressive-indent.html";
         license = lib.licenses.free;
@@ -232,7 +222,6 @@
   ahungry-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -244,7 +233,7 @@
         url = "https://elpa.gnu.org/packages/ahungry-theme-1.10.0.tar";
         sha256 = "16k6wm1qss5bk45askhq5vswrqsjic5dijpkgnmwgvm8xsdlvni6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ahungry-theme.html";
         license = lib.licenses.free;
@@ -254,7 +243,6 @@
   aircon-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -266,7 +254,7 @@
         url = "https://elpa.gnu.org/packages/aircon-theme-0.0.6.tar";
         sha256 = "0dcnlk3q95bcghlwj8ii40xxhspnfbqcr9mvj1v3adl1s623fyp0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/aircon-theme.html";
         license = lib.licenses.free;
@@ -276,7 +264,6 @@
   all = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -288,7 +275,7 @@
         url = "https://elpa.gnu.org/packages/all-1.1.tar";
         sha256 = "067c5ynklw1inbjwd1l6dkbpx3vw487qv39y7mdl55a6nqx7hgk4";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/all.html";
         license = lib.licenses.free;
@@ -298,7 +285,6 @@
   altcaps = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -310,7 +296,7 @@
         url = "https://elpa.gnu.org/packages/altcaps-1.2.0.tar";
         sha256 = "1smqvq21jparnph03kyyzm47rv5kia6bna1m1pf8ibpkph64rykw";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/altcaps.html";
         license = lib.licenses.free;
@@ -384,7 +370,6 @@
   assess = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       m-buffer,
@@ -397,10 +382,7 @@
         url = "https://elpa.gnu.org/packages/assess-0.7.tar";
         sha256 = "1wka2idr63bn8fgh0cz4lf21jvlhkr895y0xnh3syp9vrss5hzsp";
       };
-      packageRequires = [
-        emacs
-        m-buffer
-      ];
+      packageRequires = [ m-buffer ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/assess.html";
         license = lib.licenses.free;
@@ -410,7 +392,6 @@
   async = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -422,7 +403,7 @@
         url = "https://elpa.gnu.org/packages/async-1.9.8.tar";
         sha256 = "0m9w7f8rgpcljsv2p6a9gwqx12whf66mbjranwwzacn98rwchh4v";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/async.html";
         license = lib.licenses.free;
@@ -432,7 +413,6 @@
   auctex = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -444,7 +424,7 @@
         url = "https://elpa.gnu.org/packages/auctex-14.0.6.tar";
         sha256 = "0cajri7x6770wjkrasa0p2s0dvcp74fpv1znac5wdfiwhvl1i9yr";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/auctex.html";
         license = lib.licenses.free;
@@ -455,7 +435,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -467,10 +446,7 @@
         url = "https://elpa.gnu.org/packages/auctex-cont-latexmk-0.2.tar";
         sha256 = "0ggyjxjqwpx3h1963i8w96m6kisc65ni9hksn2kjfjddnj1hx0hf";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/auctex-cont-latexmk.html";
         license = lib.licenses.free;
@@ -481,7 +457,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -493,10 +468,7 @@
         url = "https://elpa.gnu.org/packages/auctex-label-numbers-0.2.tar";
         sha256 = "1cd68yvpm061r9k4x6rvy3g2wdynv5gbjg2dyp06nkrgvakdb00x";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/auctex-label-numbers.html";
         license = lib.licenses.free;
@@ -591,7 +563,6 @@
   autocrypt = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -603,7 +574,7 @@
         url = "https://elpa.gnu.org/packages/autocrypt-0.4.2.tar";
         sha256 = "0mc4vb6x7qzn29dg9m05zgli6mwh9cj4vc5n6hvarzkn9lxl6mr3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/autocrypt.html";
         license = lib.licenses.free;
@@ -614,7 +585,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -626,10 +596,7 @@
         url = "https://elpa.gnu.org/packages/avy-0.5.0.tar";
         sha256 = "1xfcml38qmrwdd0rkhwrvv2s7dbznwhk3vy9pjd6ljpg22wkb80d";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/avy.html";
         license = lib.licenses.free;
@@ -640,7 +607,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -652,10 +618,7 @@
         url = "https://elpa.gnu.org/packages/bbdb-3.2.2.4.tar";
         sha256 = "1ymjydf54z3rbkxk4irvan5s8lc8wdhk01691741vfznx0nsc4a2";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/bbdb.html";
         license = lib.licenses.free;
@@ -665,7 +628,6 @@
   beacon = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -677,7 +639,7 @@
         url = "https://elpa.gnu.org/packages/beacon-1.3.4.tar";
         sha256 = "1hxb6vyvpppj7yzphknmh8m4a1h89lg6jr98g4d62k0laxazvdza";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/beacon.html";
         license = lib.licenses.free;
@@ -687,7 +649,6 @@
   beframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -699,7 +660,7 @@
         url = "https://elpa.gnu.org/packages/beframe-1.1.1.tar";
         sha256 = "0xx2zvgjilivi6nnr2x9bwwcifinj66j6r07wxjawqkrsknyypas";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/beframe.html";
         license = lib.licenses.free;
@@ -751,7 +712,6 @@
   blist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ilist,
       lib,
@@ -759,15 +719,12 @@
     elpaBuild {
       pname = "blist";
       ename = "blist";
-      version = "0.3";
+      version = "0.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/blist-0.3.tar";
-        sha256 = "1p10d9q14px19m3vajqmm71lmnbxxsc7qczgq11vhg485c20y3va";
+        url = "https://elpa.gnu.org/packages/blist-0.4.tar";
+        sha256 = "0k1h6rmyphqsgznk53hc1xbbnj2h2n2jknlb8vjxlv01z83s32wy";
       };
-      packageRequires = [
-        emacs
-        ilist
-      ];
+      packageRequires = [ ilist ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/blist.html";
         license = lib.licenses.free;
@@ -778,7 +735,6 @@
     {
       dash,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -790,10 +746,7 @@
         url = "https://elpa.gnu.org/packages/bluetooth-0.3.1.tar";
         sha256 = "1yjqjm6cis6bq18li63hbhc4qzki3486xvdjkzs2gj4chc1yw1x4";
       };
-      packageRequires = [
-        dash
-        emacs
-      ];
+      packageRequires = [ dash ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/bluetooth.html";
         license = lib.licenses.free;
@@ -804,7 +757,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -816,10 +768,7 @@
         url = "https://elpa.gnu.org/packages/bnf-mode-0.4.5.tar";
         sha256 = "1x6km8rhhb5bkas3yfmjfpyxlhyxkqnzviw1pqlq88c95j88h3d4";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/bnf-mode.html";
         license = lib.licenses.free;
@@ -829,7 +778,6 @@
   boxy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -841,7 +789,7 @@
         url = "https://elpa.gnu.org/packages/boxy-1.1.4.tar";
         sha256 = "0mwj1qc626f1iaq5iaqm1f4iwyz91hzqhzfk5f53gsqka7yz2fnf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/boxy.html";
         license = lib.licenses.free;
@@ -852,7 +800,6 @@
     {
       boxy,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -867,7 +814,6 @@
       };
       packageRequires = [
         boxy
-        emacs
         org
       ];
       meta = {
@@ -879,7 +825,6 @@
   breadcrumb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -892,10 +837,7 @@
         url = "https://elpa.gnu.org/packages/breadcrumb-1.0.1.tar";
         sha256 = "1s69a2z183mla4d4b5pcsswbwa3hjvsg1xj7r3hdw6j841b0l9dw";
       };
-      packageRequires = [
-        emacs
-        project
-      ];
+      packageRequires = [ project ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/breadcrumb.html";
         license = lib.licenses.free;
@@ -932,7 +874,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -944,10 +885,7 @@
         url = "https://elpa.gnu.org/packages/buffer-env-0.6.tar";
         sha256 = "08qaw4y1sszhh97ih13vfrm0r1nn1k410f2wwvffvncxhqgxz5lv";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/buffer-env.html";
         license = lib.licenses.free;
@@ -958,7 +896,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -970,10 +907,7 @@
         url = "https://elpa.gnu.org/packages/buffer-expose-0.4.3.tar";
         sha256 = "1ymjjjrbknp3hdfwd8zyzfrsn5n267245ffmplm7yk2s34kgxr0n";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/buffer-expose.html";
         license = lib.licenses.free;
@@ -983,7 +917,6 @@
   bufferlo = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -995,7 +928,7 @@
         url = "https://elpa.gnu.org/packages/bufferlo-0.8.tar";
         sha256 = "0ypd611xmjsir24nv8gr19pq7f1n0gbgq9yzvfy3m6k97gpw2jzq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/bufferlo.html";
         license = lib.licenses.free;
@@ -1031,7 +964,6 @@
   buildbot = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1043,7 +975,7 @@
         url = "https://elpa.gnu.org/packages/buildbot-0.0.1.tar";
         sha256 = "056jakpyslizsp8sik5f7m90dpcga8y38hb5rh1yfa7k1xwcrrk2";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/buildbot.html";
         license = lib.licenses.free;
@@ -1054,7 +986,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1066,10 +997,7 @@
         url = "https://elpa.gnu.org/packages/calibre-1.4.1.tar";
         sha256 = "1ak05y3cmmwpg8bijkwl97kvfxhxh9xxc74askyafc50n0jvaq87";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/calibre.html";
         license = lib.licenses.free;
@@ -1080,22 +1008,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "cape";
       ename = "cape";
-      version = "1.5";
+      version = "1.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/cape-1.5.tar";
-        sha256 = "1kg5a2x23gmdcv8kwzmz8qjfr05r9rfzwb7cj38ambpqpppxl7ij";
+        url = "https://elpa.gnu.org/packages/cape-1.6.tar";
+        sha256 = "1pqkdajl7nd510hxq4lph5cqj3j84mi01nl0ka2k4j8wrvb9zagn";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/cape.html";
         license = lib.licenses.free;
@@ -1105,7 +1029,6 @@
   capf-autosuggest = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1117,7 +1040,7 @@
         url = "https://elpa.gnu.org/packages/capf-autosuggest-0.3.tar";
         sha256 = "18cwiv227m8y1xqvsnjrzgd6f6kvvih742h8y38pphljssl109fk";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/capf-autosuggest.html";
         license = lib.licenses.free;
@@ -1233,7 +1156,6 @@
   clipboard-collector = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1245,7 +1167,7 @@
         url = "https://elpa.gnu.org/packages/clipboard-collector-0.3.tar";
         sha256 = "0v70f9pljq3jar3d1vpaj48nhrg90jzsvqcbzgv54989w8rvvcd6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/clipboard-collector.html";
         license = lib.licenses.free;
@@ -1277,7 +1199,6 @@
   code-cells = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1289,7 +1210,7 @@
         url = "https://elpa.gnu.org/packages/code-cells-0.4.tar";
         sha256 = "0kxpnydxlj8pqh54c4c80jlyc6jcplf89bkh3jmm509fmyr7sf20";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/code-cells.html";
         license = lib.licenses.free;
@@ -1300,7 +1221,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1312,10 +1232,7 @@
         url = "https://elpa.gnu.org/packages/colorful-mode-1.0.4.tar";
         sha256 = "0vy1rqv9aknns81v97j6dwr621hbs0489p7bhpg7k7qva39i97vs";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/colorful-mode.html";
         license = lib.licenses.free;
@@ -1325,7 +1242,6 @@
   comint-mime = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1337,7 +1253,7 @@
         url = "https://elpa.gnu.org/packages/comint-mime-0.4.tar";
         sha256 = "13vi973p0ahpvssv5m1pb63f2wkca0lz0nw3nsj6p4s3jzp46npa";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/comint-mime.html";
         license = lib.licenses.free;
@@ -1368,7 +1284,6 @@
   company = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1380,7 +1295,7 @@
         url = "https://elpa.gnu.org/packages/company-0.10.2.tar";
         sha256 = "1708cqrcw26y8z7inm4nzbn2y8gkan5nv5bjzc4ry8zhqz94sxkz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/company.html";
         license = lib.licenses.free;
@@ -1443,7 +1358,6 @@
     {
       company,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1455,10 +1369,7 @@
         url = "https://elpa.gnu.org/packages/company-statistics-0.2.3.tar";
         sha256 = "1gfwhgv7q9d3xjgaim25diyd6jfl9w3j07qrssphcrdxv0q24d14";
       };
-      packageRequires = [
-        company
-        emacs
-      ];
+      packageRequires = [ company ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/company-statistics.html";
         license = lib.licenses.free;
@@ -1468,7 +1379,6 @@
   compat = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -1481,10 +1391,7 @@
         url = "https://elpa.gnu.org/packages/compat-30.0.0.0.tar";
         sha256 = "0z7049xkdyx22ywq821d19lp73ywaz6brxj461h0h2a73y7999cl";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/compat.html";
         license = lib.licenses.free;
@@ -1495,22 +1402,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "consult";
       ename = "consult";
-      version = "1.7";
+      version = "1.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/consult-1.7.tar";
-        sha256 = "02ji5yxa92jj7chs6al5amjdag1waz2sngbbk45mgg9nv81b4d3c";
+        url = "https://elpa.gnu.org/packages/consult-1.8.tar";
+        sha256 = "0k3k1jmwdw4w8rr5z2030ba37mcia2zghh6p4c36ck51hwvfkb8w";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/consult.html";
         license = lib.licenses.free;
@@ -1522,7 +1425,6 @@
       consult,
       denote,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1537,7 +1439,6 @@
       packageRequires = [
         consult
         denote
-        emacs
       ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/consult-denote.html";
@@ -1548,7 +1449,6 @@
   consult-hoogle = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       haskell-mode,
       lib,
@@ -1561,10 +1461,7 @@
         url = "https://elpa.gnu.org/packages/consult-hoogle-0.2.1.tar";
         sha256 = "15am29sn0qx6yn8xcmdafzh1ijph10yd65cphcax02yx782hv6pr";
       };
-      packageRequires = [
-        emacs
-        haskell-mode
-      ];
+      packageRequires = [ haskell-mode ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/consult-hoogle.html";
         license = lib.licenses.free;
@@ -1575,7 +1472,6 @@
     {
       consult,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1587,10 +1483,7 @@
         url = "https://elpa.gnu.org/packages/consult-recoll-0.8.1.tar";
         sha256 = "1zdmkq9cjb6kb0hf3ngm07r3mhrjal27x34i1bm7ri3089wbsp8v";
       };
-      packageRequires = [
-        consult
-        emacs
-      ];
+      packageRequires = [ consult ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/consult-recoll.html";
         license = lib.licenses.free;
@@ -1600,7 +1493,6 @@
   context-coloring = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1612,7 +1504,7 @@
         url = "https://elpa.gnu.org/packages/context-coloring-8.1.0.tar";
         sha256 = "0mqdl34g493pps85ckin5i3iz8kwlqkcwjvsf2sj4nldjvvfk1ng";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/context-coloring.html";
         license = lib.licenses.free;
@@ -1623,22 +1515,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "corfu";
       ename = "corfu";
-      version = "1.4";
+      version = "1.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/corfu-1.4.tar";
-        sha256 = "0jsxrs08zwbwb1mzn8a2ja3wr2w34cx8ca09l4fz05labv7p7i85";
+        url = "https://elpa.gnu.org/packages/corfu-1.5.tar";
+        sha256 = "0m80slhpr9xd57b3nvrqgfxm44851v9gfcy8ky3d3v2g5i2mrm6x";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/corfu.html";
         license = lib.licenses.free;
@@ -1649,7 +1537,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1661,10 +1548,7 @@
         url = "https://elpa.gnu.org/packages/coterm-1.6.tar";
         sha256 = "0kgsg99dggirz6asyppwx1ydc0jh62xd1bfhnm2hyby5qkqz1yvk";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/coterm.html";
         license = lib.licenses.free;
@@ -1674,7 +1558,6 @@
   counsel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -1689,7 +1572,6 @@
         sha256 = "10jajfl2vhqj2awy991kqrf1hcsj8nkvn760cbxjsm2lhzvqqhj3";
       };
       packageRequires = [
-        emacs
         ivy
         swiper
       ];
@@ -1786,7 +1668,6 @@
   csharp-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1798,7 +1679,7 @@
         url = "https://elpa.gnu.org/packages/csharp-mode-2.0.0.tar";
         sha256 = "1jjxq5vkqq2v8rkcm2ygggpg355aqmrl2hdhh1xma3jlnj5carnf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/csharp-mode.html";
         license = lib.licenses.free;
@@ -1809,32 +1690,48 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "csv-mode";
       ename = "csv-mode";
-      version = "1.25";
+      version = "1.27";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/csv-mode-1.25.tar";
-        sha256 = "15yhhn742fqq7699i6jsimg3gpifrhhybiav1qwwzq4prmk9g984";
+        url = "https://elpa.gnu.org/packages/csv-mode-1.27.tar";
+        sha256 = "0jxf4id5c9696nh666x0xbzqx3vskyv810km61y9nkg7sp4ln2qf";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/csv-mode.html";
         license = lib.licenses.free;
       };
     }
   ) { };
+  cursor-undo = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "cursor-undo";
+      ename = "cursor-undo";
+      version = "1.1.5";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/cursor-undo-1.1.5.tar";
+        sha256 = "1zbn4wfirnwjhy4q0lz8s0zffp84v6zs1x6wjxlcr0la7xn2sx4v";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/cursor-undo.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   cursory = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1846,7 +1743,7 @@
         url = "https://elpa.gnu.org/packages/cursory-1.0.1.tar";
         sha256 = "09ddn7rlmznq833nsm6s6zhzrq94lrbmm1vln43hax9yf784pqbr";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/cursory.html";
         license = lib.licenses.free;
@@ -1877,7 +1774,6 @@
   dape = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       jsonrpc,
       lib,
@@ -1885,15 +1781,12 @@
     elpaBuild {
       pname = "dape";
       ename = "dape";
-      version = "0.13.0";
+      version = "0.14.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/dape-0.13.0.tar";
-        sha256 = "1zzghp73yh1vl9vf3njkqyhh6vmmx6klnd9z37p62467bd19wr8a";
+        url = "https://elpa.gnu.org/packages/dape-0.14.0.tar";
+        sha256 = "1aakk2v3nw1pl4ai9bb4h748z6bkfkilw283ndfah7jz61j90van";
       };
-      packageRequires = [
-        emacs
-        jsonrpc
-      ];
+      packageRequires = [ jsonrpc ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/dape.html";
         license = lib.licenses.free;
@@ -1925,7 +1818,6 @@
   dash = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1937,7 +1829,7 @@
         url = "https://elpa.gnu.org/packages/dash-2.19.1.tar";
         sha256 = "1c7yibfikkwlip8zh4kiamh3kljil3hyl250g8fkxpdyhljjdk6m";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/dash.html";
         license = lib.licenses.free;
@@ -1969,7 +1861,6 @@
   debbugs = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       soap-client,
@@ -1982,10 +1873,7 @@
         url = "https://elpa.gnu.org/packages/debbugs-0.40.tar";
         sha256 = "1agms2il38lgz02g4fswil9x5j1xwpl8kvhbd48jcx57nq18a7bl";
       };
-      packageRequires = [
-        emacs
-        soap-client
-      ];
+      packageRequires = [ soap-client ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/debbugs.html";
         license = lib.licenses.free;
@@ -2021,19 +1909,18 @@
   denote = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "denote";
       ename = "denote";
-      version = "3.0.6";
+      version = "3.0.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/denote-3.0.6.tar";
-        sha256 = "1wq44r4j624hiwpyzkrrbk998321wzj7x45y9rwy4gpi8f6xi1nv";
+        url = "https://elpa.gnu.org/packages/denote-3.0.8.tar";
+        sha256 = "0hqv0lbjjs3df2vjwx3mnyj98kl3shh9aahl2y9mnmfq4fingdi8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/denote.html";
         license = lib.licenses.free;
@@ -2044,22 +1931,18 @@
     {
       denote,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "denote-menu";
       ename = "denote-menu";
-      version = "1.2.0";
+      version = "1.3.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/denote-menu-1.2.0.tar";
-        sha256 = "042avabc97wgkz85x40dq7rmv4h9n5kmq935lrg9s20klbs9axs1";
+        url = "https://elpa.gnu.org/packages/denote-menu-1.3.0.tar";
+        sha256 = "0flkb3f1zpp3sbjx6h7qb6fnjgg44s53zkv3q3fj6cl7c0f11n02";
       };
-      packageRequires = [
-        denote
-        emacs
-      ];
+      packageRequires = [ denote ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/denote-menu.html";
         license = lib.licenses.free;
@@ -2069,7 +1952,6 @@
   detached = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2081,7 +1963,7 @@
         url = "https://elpa.gnu.org/packages/detached-0.10.1.tar";
         sha256 = "0w6xgidi0g1pc13xfm8hcgmc7i2h5brj443cykwgvr5wkqnpmp9m";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/detached.html";
         license = lib.licenses.free;
@@ -2091,7 +1973,6 @@
   devdocs = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2103,7 +1984,7 @@
         url = "https://elpa.gnu.org/packages/devdocs-0.6.1.tar";
         sha256 = "04m3jd3wymrsdlb1i7z6dz9pf1q8q38ihkbn3jisdca6xkk9jd6p";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/devdocs.html";
         license = lib.licenses.free;
@@ -2113,7 +1994,6 @@
   devicetree-ts-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2125,7 +2005,7 @@
         url = "https://elpa.gnu.org/packages/devicetree-ts-mode-0.3.tar";
         sha256 = "06j385pvlhd7hp9isqp5gcf378m8p6578q6nz81r8dx93ymaak79";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/devicetree-ts-mode.html";
         license = lib.licenses.free;
@@ -2135,7 +2015,6 @@
   dict-tree = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       heap,
       lib,
@@ -2151,7 +2030,6 @@
         sha256 = "0p4j0m3b9i38l4rcgzdps95wqk27zz156d4q73vq054kpcphrfpp";
       };
       packageRequires = [
-        emacs
         heap
         tNFA
         trie
@@ -2166,22 +2044,18 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "diff-hl";
       ename = "diff-hl";
-      version = "1.9.2";
+      version = "1.10.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/diff-hl-1.9.2.tar";
-        sha256 = "0skla012qw55qhzykgrk3zk5x76dfsj11kq8q2msyrq3jxcbyq6p";
+        url = "https://elpa.gnu.org/packages/diff-hl-1.10.0.tar";
+        sha256 = "0v8nm2sx3v405fj6i5v7nnar47j6na0q5cm5za9y33n6xaw3v2yh";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/diff-hl.html";
         license = lib.licenses.free;
@@ -2212,7 +2086,6 @@
   diminish = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2224,7 +2097,7 @@
         url = "https://elpa.gnu.org/packages/diminish-0.46.tar";
         sha256 = "1xqd6ldxl93l281ncddik1lfxjngi2drq61mv7v18r756c7bqr5r";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/diminish.html";
         license = lib.licenses.free;
@@ -2235,7 +2108,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2247,10 +2119,7 @@
         url = "https://elpa.gnu.org/packages/dired-du-0.5.2.tar";
         sha256 = "066yjy9vdbf20adcqdcknk5b0ml18fy2bm9gkgcp0qfg37yy1yjg";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/dired-du.html";
         license = lib.licenses.free;
@@ -2260,7 +2129,6 @@
   dired-duplicates = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2272,7 +2140,7 @@
         url = "https://elpa.gnu.org/packages/dired-duplicates-0.4.tar";
         sha256 = "1srih47bq7szg6n3qlz4yzzcijg79p8xpwmi5c4v9xscl94nnc4z";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/dired-duplicates.html";
         license = lib.licenses.free;
@@ -2282,7 +2150,6 @@
   dired-git-info = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2294,7 +2161,7 @@
         url = "https://elpa.gnu.org/packages/dired-git-info-0.3.1.tar";
         sha256 = "0rryvlbqx1j48wafja15yc39jd0fzgz9i6bzmq9jpql3w9445772";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/dired-git-info.html";
         license = lib.licenses.free;
@@ -2304,7 +2171,6 @@
   dired-preview = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2316,7 +2182,7 @@
         url = "https://elpa.gnu.org/packages/dired-preview-0.2.0.tar";
         sha256 = "15l01javijjjjc9bycljgshg9jv3clmfnsisy7f3caqxq78sb61l";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/dired-preview.html";
         license = lib.licenses.free;
@@ -2326,7 +2192,6 @@
   disk-usage = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2338,7 +2203,7 @@
         url = "https://elpa.gnu.org/packages/disk-usage-1.3.3.tar";
         sha256 = "02i7i7mrn6ky3lzhcadvq7wlznd0b2ay107h2b3yh4wwwxjxymyg";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/disk-usage.html";
         license = lib.licenses.free;
@@ -2391,7 +2256,6 @@
   do-at-point = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2403,7 +2267,7 @@
         url = "https://elpa.gnu.org/packages/do-at-point-0.1.2.tar";
         sha256 = "0kirhg78ra6311hx1f1kpqhpxjxxg61gnzsh9j6id10f92h6m5gz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/do-at-point.html";
         license = lib.licenses.free;
@@ -2413,7 +2277,6 @@
   doc-toc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2425,7 +2288,7 @@
         url = "https://elpa.gnu.org/packages/doc-toc-1.2.tar";
         sha256 = "09xwa0xgnzlaff0j5zy3kam6spcnw0npppc3gf6ka5bizbk4dq99";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/doc-toc.html";
         license = lib.licenses.free;
@@ -2457,7 +2320,6 @@
     {
       comint-mime,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2469,10 +2331,7 @@
         url = "https://elpa.gnu.org/packages/drepl-0.3.tar";
         sha256 = "0dy8xvx5nwibiyhddm6nhcw384vhkhsbbxcs4hah0yxwajfm8yds";
       };
-      packageRequires = [
-        comint-mime
-        emacs
-      ];
+      packageRequires = [ comint-mime ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/drepl.html";
         license = lib.licenses.free;
@@ -2482,7 +2341,6 @@
   dts-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2494,7 +2352,7 @@
         url = "https://elpa.gnu.org/packages/dts-mode-1.0.tar";
         sha256 = "16ads9xjbqgmgwzj63anhc6yb1j79qpcnxjafqrzdih1p5j7hrr9";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/dts-mode.html";
         license = lib.licenses.free;
@@ -2526,7 +2384,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2538,10 +2395,7 @@
         url = "https://elpa.gnu.org/packages/easy-kill-0.9.5.tar";
         sha256 = "1nwhqidy5zq6j867b21zng5ppb7n56drnhn3wjs7hjmkf23r63qy";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/easy-kill.html";
         license = lib.licenses.free;
@@ -2551,7 +2405,6 @@
   ebdb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -2564,10 +2417,7 @@
         url = "https://elpa.gnu.org/packages/ebdb-0.8.22.tar";
         sha256 = "0nmrhjk2ddml115ibsy8j4crw5hzq9fa94v8y41iyj9h3gf8irzc";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ebdb.html";
         license = lib.licenses.free;
@@ -2650,19 +2500,18 @@
   eev = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "eev";
       ename = "eev";
-      version = "20240710";
+      version = "20240811";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/eev-20240710.tar";
-        sha256 = "1mia27ilfg4zkkwvwy3m24ypgi1fm8k27rm77xwjpq87pb2wvr02";
+        url = "https://elpa.gnu.org/packages/eev-20240811.tar";
+        sha256 = "1m5d0jr408fc42kk5vdkdb2kk3x4k1q7k32hwbjb7fkmp8nkv7ll";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/eev.html";
         license = lib.licenses.free;
@@ -2672,7 +2521,6 @@
   ef-themes = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2684,7 +2532,7 @@
         url = "https://elpa.gnu.org/packages/ef-themes-1.7.0.tar";
         sha256 = "0d6rpwk1z9sc1yzfc4d4icb43pqwvdfvqap1m4r4aajvc5kasq1v";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ef-themes.html";
         license = lib.licenses.free;
@@ -2695,7 +2543,6 @@
     {
       eldoc,
       elpaBuild,
-      emacs,
       external-completion,
       fetchurl,
       flymake ? null,
@@ -2715,7 +2562,6 @@
       };
       packageRequires = [
         eldoc
-        emacs
         external-completion
         flymake
         jsonrpc
@@ -2733,7 +2579,6 @@
     {
       cl-print ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       stream,
@@ -2748,7 +2593,6 @@
       };
       packageRequires = [
         cl-print
-        emacs
         stream
       ];
       meta = {
@@ -2760,7 +2604,6 @@
   eldoc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2772,7 +2615,7 @@
         url = "https://elpa.gnu.org/packages/eldoc-1.15.0.tar";
         sha256 = "05fgk3y2rp0xrm3x0xmf9fm72l442y7ydxxg3xk006d9cq06h8kz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/eldoc.html";
         license = lib.licenses.free;
@@ -2800,6 +2643,36 @@
       };
     }
   ) { };
+  elisa = callPackage (
+    {
+      async,
+      ellama,
+      elpaBuild,
+      fetchurl,
+      lib,
+      llm,
+      plz,
+    }:
+    elpaBuild {
+      pname = "elisa";
+      ename = "elisa";
+      version = "1.0.4";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/elisa-1.0.4.tar";
+        sha256 = "07f9micfp3p8r58kdnqv0pa7i8nyqaz35llahwp2jl16c63pl9wn";
+      };
+      packageRequires = [
+        async
+        ellama
+        llm
+        plz
+      ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/elisa.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   elisp-benchmarks = callPackage (
     {
       elpaBuild,
@@ -2825,7 +2698,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       llm,
@@ -2834,14 +2706,13 @@
     elpaBuild {
       pname = "ellama";
       ename = "ellama";
-      version = "0.11.9";
+      version = "0.11.13";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ellama-0.11.9.tar";
-        sha256 = "0h41hsvz34v0gb9d7d8aw6phc7iyrpbs0r8djsz59yd0ijzbz12j";
+        url = "https://elpa.gnu.org/packages/ellama-0.11.13.tar";
+        sha256 = "1i5pn976a8y3b6927wq51cy9adjipn7xqlmdxy9gnhfnjsma2446";
       };
       packageRequires = [
         compat
-        emacs
         llm
         spinner
       ];
@@ -2854,7 +2725,6 @@
   emacs-gc-stats = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2866,7 +2736,7 @@
         url = "https://elpa.gnu.org/packages/emacs-gc-stats-1.4.2.tar";
         sha256 = "055ma32r92ksjnqy8xbzv0a79r7aap12h61dj860781fapfnifa3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/emacs-gc-stats.html";
         license = lib.licenses.free;
@@ -2877,7 +2747,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2889,10 +2758,7 @@
         url = "https://elpa.gnu.org/packages/embark-1.1.tar";
         sha256 = "074ggh7dkr5jdkwcndl6znhkq48jmc62rp7mc6vjidr6yxf8d1rn";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/embark.html";
         license = lib.licenses.free;
@@ -2904,7 +2770,6 @@
       compat,
       consult,
       elpaBuild,
-      emacs,
       embark,
       fetchurl,
       lib,
@@ -2920,7 +2785,6 @@
       packageRequires = [
         compat
         consult
-        emacs
         embark
       ];
       meta = {
@@ -2932,7 +2796,6 @@
   ement = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       map,
@@ -2952,7 +2815,6 @@
         sha256 = "1n1kxj5p6c6cnz6z54zayyb9lr6l54crfh5im2pbwpai1bk8lsld";
       };
       packageRequires = [
-        emacs
         map
         persist
         plz
@@ -2998,7 +2860,6 @@
   engrave-faces = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3010,7 +2871,7 @@
         url = "https://elpa.gnu.org/packages/engrave-faces-0.3.1.tar";
         sha256 = "0nl5wx61192dqd0191dvaszgjc7b2adrxsyc75f529fcyrfwgqfa";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/engrave-faces.html";
         license = lib.licenses.free;
@@ -3020,7 +2881,6 @@
   enwc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3032,7 +2892,7 @@
         url = "https://elpa.gnu.org/packages/enwc-2.0.tar";
         sha256 = "0y8154ykrashgg0bina5ambdrxw2qpimycvjldrk9d67hrccfh3m";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/enwc.html";
         license = lib.licenses.free;
@@ -3064,7 +2924,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3076,10 +2935,7 @@
         url = "https://elpa.gnu.org/packages/erc-5.6.tar";
         sha256 = "16qyfsa2q297xcfjiacjms9v14kjwwrsp3m8kcs5s50aavzfvc1s";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/erc.html";
         license = lib.licenses.free;
@@ -3090,7 +2946,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       undo-tree,
@@ -3105,7 +2960,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         undo-tree
       ];
       meta = {
@@ -3117,7 +2971,6 @@
   ess = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3129,7 +2982,7 @@
         url = "https://elpa.gnu.org/packages/ess-24.1.1.tar";
         sha256 = "11hn571q8vpjy1kx8d1hn8mm2sna0ar1q2z4vmb6rwqi9wsda6a0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ess.html";
         license = lib.licenses.free;
@@ -3140,7 +2993,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       fsm,
       lib,
@@ -3159,7 +3011,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         fsm
         nadvice
         soap-client
@@ -3175,7 +3026,6 @@
   expand-region = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3187,7 +3037,7 @@
         url = "https://elpa.gnu.org/packages/expand-region-1.0.0.tar";
         sha256 = "1rjx7w4gss8sbsjaljraa6cjpb57kdpx9zxmr30kbifb5lp511rd";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/expand-region.html";
         license = lib.licenses.free;
@@ -3197,7 +3047,6 @@
   expreg = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3209,7 +3058,7 @@
         url = "https://elpa.gnu.org/packages/expreg-1.3.1.tar";
         sha256 = "12msng4ypmw6s3pja66kkjxkbadla0fxmak1r3drxiihpwmh5zm6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/expreg.html";
         license = lib.licenses.free;
@@ -3241,7 +3090,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xelb,
@@ -3256,7 +3104,6 @@
       };
       packageRequires = [
         compat
-        emacs
         xelb
       ];
       meta = {
@@ -3289,7 +3136,6 @@
   face-shift = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3301,7 +3147,7 @@
         url = "https://elpa.gnu.org/packages/face-shift-0.2.1.tar";
         sha256 = "14sbafkxr7kmv6sd5rw7d7hcsh0hhx92wkh6arfbchxad8jzimr6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/face-shift.html";
         license = lib.licenses.free;
@@ -3312,7 +3158,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3324,10 +3169,7 @@
         url = "https://elpa.gnu.org/packages/filechooser-0.2.1.tar";
         sha256 = "1q9yxq4c6lp1fllcd60mcj4bs0ia03i649jilknkcp7jmjihq07i";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/filechooser.html";
         license = lib.licenses.free;
@@ -3337,7 +3179,6 @@
   filladapt = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3349,7 +3190,7 @@
         url = "https://elpa.gnu.org/packages/filladapt-2.12.2.tar";
         sha256 = "0nmgw6v2krxn5palddqj1jzqxrajhpyq9v2x9lw12cdcldm9ab4k";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/filladapt.html";
         license = lib.licenses.free;
@@ -3359,7 +3200,6 @@
   firefox-javascript-repl = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3371,7 +3211,7 @@
         url = "https://elpa.gnu.org/packages/firefox-javascript-repl-0.9.5.tar";
         sha256 = "07qmp6hfzgljrl9gkwy673xk67b3bgxq4kkw2kzr8ma4a7lx7a8l";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/firefox-javascript-repl.html";
         license = lib.licenses.free;
@@ -3403,7 +3243,6 @@
     {
       eldoc,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -3418,7 +3257,6 @@
       };
       packageRequires = [
         eldoc
-        emacs
         project
       ];
       meta = {
@@ -3431,7 +3269,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3443,10 +3280,7 @@
         url = "https://elpa.gnu.org/packages/flymake-codespell-0.1.tar";
         sha256 = "1x1bmdjmdaciknd702z54002bi1a5n51vvn9g7j6rnzjc1dxw97f";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/flymake-codespell.html";
         license = lib.licenses.free;
@@ -3456,7 +3290,6 @@
   flymake-proselint = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3468,7 +3301,7 @@
         url = "https://elpa.gnu.org/packages/flymake-proselint-0.3.0.tar";
         sha256 = "0bq7nc1qiqwxi848xy7wg1ig8k38nmq1w13xws10scjvndlbcjpl";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/flymake-proselint.html";
         license = lib.licenses.free;
@@ -3478,7 +3311,6 @@
   fontaine = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3490,7 +3322,7 @@
         url = "https://elpa.gnu.org/packages/fontaine-2.0.0.tar";
         sha256 = "1h3hsqfx16ff0s776xvnafrlmj0m0r66hjra1mq2j55ahvh0aavk";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/fontaine.html";
         license = lib.licenses.free;
@@ -3522,7 +3354,6 @@
     {
       avy,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       posframe,
@@ -3537,7 +3368,6 @@
       };
       packageRequires = [
         avy
-        emacs
         posframe
       ];
       meta = {
@@ -3550,7 +3380,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3562,10 +3391,7 @@
         url = "https://elpa.gnu.org/packages/fsm-0.2.1.tar";
         sha256 = "0kvm16077bn6bpbyw3k5935fhiq86ry2j1zcx9sj7dvb9w737qz4";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/fsm.html";
         license = lib.licenses.free;
@@ -3575,7 +3401,6 @@
   ftable = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3587,7 +3412,7 @@
         url = "https://elpa.gnu.org/packages/ftable-1.1.tar";
         sha256 = "052vqw8892wv8lh5slm90gcvfk7ws5sgl1mzbdi4d3sy4kc4q48h";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ftable.html";
         license = lib.licenses.free;
@@ -3597,7 +3422,6 @@
   gcmh = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3609,7 +3433,7 @@
         url = "https://elpa.gnu.org/packages/gcmh-0.2.1.tar";
         sha256 = "030w493ilmc7w13jizwqsc33a424qjgicy1yxvlmy08yipnw3587";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/gcmh.html";
         license = lib.licenses.free;
@@ -3619,7 +3443,6 @@
   ggtags = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3631,7 +3454,7 @@
         url = "https://elpa.gnu.org/packages/ggtags-0.9.0.tar";
         sha256 = "02gj8ghkk35clyscbvp1p1nlhmgm5h9g2cy4mavnfmx7jikmr4m3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ggtags.html";
         license = lib.licenses.free;
@@ -3642,7 +3465,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3654,10 +3476,7 @@
         url = "https://elpa.gnu.org/packages/gited-0.6.0.tar";
         sha256 = "1s2h6y1adh28pvm3h5bivfja2nqnzm8w9sfza894pxf96kwk3pg2";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/gited.html";
         license = lib.licenses.free;
@@ -3689,7 +3508,6 @@
   gnat-compiler = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       wisi,
@@ -3702,10 +3520,7 @@
         url = "https://elpa.gnu.org/packages/gnat-compiler-1.0.3.tar";
         sha256 = "1chydgswab2m81m3kbd31b1akyw4v1c9468wlfxpg2yydy8fc7vs";
       };
-      packageRequires = [
-        emacs
-        wisi
-      ];
+      packageRequires = [ wisi ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/gnat-compiler.html";
         license = lib.licenses.free;
@@ -3849,7 +3664,6 @@
   gpastel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3861,7 +3675,7 @@
         url = "https://elpa.gnu.org/packages/gpastel-0.5.0.tar";
         sha256 = "12y1ysgnqjvsdp5gal90mp2wplif7rq1cj61393l6gf3pgv6jkzc";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/gpastel.html";
         license = lib.licenses.free;
@@ -3871,7 +3685,6 @@
   gpr-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       gnat-compiler,
       lib,
@@ -3886,7 +3699,6 @@
         sha256 = "1qdk2pkdxggfhj8gm39jb2b29g0gbw50vgil6rv3z0q7nlhpm2fp";
       };
       packageRequires = [
-        emacs
         gnat-compiler
         wisi
       ];
@@ -3899,7 +3711,6 @@
   gpr-query = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       gnat-compiler,
       lib,
@@ -3914,7 +3725,6 @@
         sha256 = "1y283x549w544x37lmh25n19agyah2iz0b052hx8br4rnjdd9ii3";
       };
       packageRequires = [
-        emacs
         gnat-compiler
         wisi
       ];
@@ -3927,7 +3737,6 @@
   graphql = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3939,7 +3748,7 @@
         url = "https://elpa.gnu.org/packages/graphql-0.1.2.tar";
         sha256 = "1blpsj6sav3z9gj733cccdhpdnyvnvxp48z1hnjh0f0fl5avvkix";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/graphql.html";
         license = lib.licenses.free;
@@ -3950,7 +3759,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -3958,14 +3766,13 @@
     elpaBuild {
       pname = "greader";
       ename = "greader";
-      version = "0.11.13";
+      version = "0.11.15";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/greader-0.11.13.tar";
-        sha256 = "0kyfws0b5dahf96b9wx06hmx0a0qsmywx6bay6xl6a5a4lchszsn";
+        url = "https://elpa.gnu.org/packages/greader-0.11.15.tar";
+        sha256 = "0052gsjdqnlxgwd8l3h3x2zh2lzw76cwfdxvgxdk6x1g4cvhmjbx";
       };
       packageRequires = [
         compat
-        emacs
         seq
       ];
       meta = {
@@ -3998,19 +3805,18 @@
   gtags-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "gtags-mode";
       ename = "gtags-mode";
-      version = "1.8";
+      version = "1.8.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/gtags-mode-1.8.tar";
-        sha256 = "1rd0a3q45b5i46hi8snf25cyv65b7699ghbz8c6hrr4991h3ksll";
+        url = "https://elpa.gnu.org/packages/gtags-mode-1.8.1.tar";
+        sha256 = "1n4mc33hz12p0fljrs4big317148272vz2zn16n98sakpv7jk4b6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/gtags-mode.html";
         license = lib.licenses.free;
@@ -4021,7 +3827,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       nadvice,
@@ -4036,7 +3841,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         nadvice
       ];
       meta = {
@@ -4048,7 +3852,6 @@
   hcel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4060,7 +3863,7 @@
         url = "https://elpa.gnu.org/packages/hcel-1.0.0.tar";
         sha256 = "1pm3d0nz2mpf667jkjlmlidh203i4d4gk0n8xd3r66bzwc4l042b";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/hcel.html";
         license = lib.licenses.free;
@@ -4091,7 +3894,6 @@
   hiddenquote = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4103,7 +3905,7 @@
         url = "https://elpa.gnu.org/packages/hiddenquote-1.2.tar";
         sha256 = "051aqiq77n487lnsxxwa8q0vyzk6m2fwi3l7xwvrl49p5xpia6zr";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/hiddenquote.html";
         license = lib.licenses.free;
@@ -4134,7 +3936,6 @@
   hook-helpers = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4146,7 +3947,7 @@
         url = "https://elpa.gnu.org/packages/hook-helpers-1.1.1.tar";
         sha256 = "05nqlshdqh32smav58hzqg8wp04h7w9sxr239qrz4wqxwlxlv9im";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/hook-helpers.html";
         license = lib.licenses.free;
@@ -4203,7 +4004,6 @@
   hyperbole = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4215,7 +4015,7 @@
         url = "https://elpa.gnu.org/packages/hyperbole-9.0.1.tar";
         sha256 = "0gjscqa0zagbymm6wfilvc8g68f8myv90ryd8kqfcpy81fh4dhiz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/hyperbole.html";
         license = lib.licenses.free;
@@ -4252,10 +4052,10 @@
     elpaBuild {
       pname = "ilist";
       ename = "ilist";
-      version = "0.3";
+      version = "0.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ilist-0.3.tar";
-        sha256 = "01a522sqx7j5m6b1k8xn71963igm93cd7ms1aawh1v2wmb09vbhm";
+        url = "https://elpa.gnu.org/packages/ilist-0.4.tar";
+        sha256 = "1hsja208yaszviv8p3mzi04j0jz8ij02nbl1y6shk3b965sflhyp";
       };
       packageRequires = [ ];
       meta = {
@@ -4267,19 +4067,18 @@
   inspector = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "inspector";
       ename = "inspector";
-      version = "0.36";
+      version = "0.37";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/inspector-0.36.tar";
-        sha256 = "0hbh4a71w4yxicn7v7v492i7iv0ncv5sxwwsbwknbl9ixm482h2z";
+        url = "https://elpa.gnu.org/packages/inspector-0.37.tar";
+        sha256 = "0825qd5ldx63li3vf89dsizn6w2gj87jn16yrfw0bxxn5jg255a0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/inspector.html";
         license = lib.licenses.free;
@@ -4290,7 +4089,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4302,10 +4100,7 @@
         url = "https://elpa.gnu.org/packages/ioccur-2.6.tar";
         sha256 = "0xyx5xd46n5x078k7pv022h84xmxv7fkh31ddib872bmnirhk6ln";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ioccur.html";
         license = lib.licenses.free;
@@ -4315,7 +4110,6 @@
   isearch-mb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4327,7 +4121,7 @@
         url = "https://elpa.gnu.org/packages/isearch-mb-0.8.tar";
         sha256 = "1b4929vr5gib406p51zcvq1ysmzvnz6bs1lqwjp517kzp6r4gc5y";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/isearch-mb.html";
         license = lib.licenses.free;
@@ -4337,7 +4131,6 @@
   iterators = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4349,7 +4142,7 @@
         url = "https://elpa.gnu.org/packages/iterators-0.1.1.tar";
         sha256 = "1xcqvj9dail1irvj2nbfx9x106mcav104pp89jz2diamrky6ja49";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/iterators.html";
         license = lib.licenses.free;
@@ -4359,7 +4152,6 @@
   ivy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4371,7 +4163,7 @@
         url = "https://elpa.gnu.org/packages/ivy-0.14.2.tar";
         sha256 = "1h9gfkkcw9nfw85m0mh08qfmi2y0jkvdk54qx0iy5p04ysmhs6k1";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ivy.html";
         license = lib.licenses.free;
@@ -4382,7 +4174,6 @@
     {
       avy,
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -4397,7 +4188,6 @@
       };
       packageRequires = [
         avy
-        emacs
         ivy
       ];
       meta = {
@@ -4409,7 +4199,6 @@
   ivy-explorer = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -4422,10 +4211,7 @@
         url = "https://elpa.gnu.org/packages/ivy-explorer-0.3.2.tar";
         sha256 = "0wv7gp2kznc6f6g9ky1gvq72i78ihp582kyks82h13w25rvh6f0a";
       };
-      packageRequires = [
-        emacs
-        ivy
-      ];
+      packageRequires = [ ivy ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ivy-explorer.html";
         license = lib.licenses.free;
@@ -4435,7 +4221,6 @@
   ivy-hydra = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       hydra,
       ivy,
@@ -4450,7 +4235,6 @@
         sha256 = "1p08rpj3ac2rwjcqbzkq9r5pmc1d9ci7s9bl0qv5cj5r8wpl69mx";
       };
       packageRequires = [
-        emacs
         hydra
         ivy
       ];
@@ -4463,7 +4247,6 @@
   ivy-posframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -4478,7 +4261,6 @@
         sha256 = "027lbddg4rc44jpvxsqyw9n9pi1bnsssfislg2il3hbr86v88va9";
       };
       packageRequires = [
-        emacs
         ivy
         posframe
       ];
@@ -4491,7 +4273,6 @@
   jami-bot = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4503,7 +4284,7 @@
         url = "https://elpa.gnu.org/packages/jami-bot-0.0.4.tar";
         sha256 = "1dp4k5y7qy793m3fyxvkk57bfy42kac2w5wvy7zqzd4lckm0a93z";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/jami-bot.html";
         license = lib.licenses.free;
@@ -4513,7 +4294,6 @@
   jarchive = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4525,7 +4305,7 @@
         url = "https://elpa.gnu.org/packages/jarchive-0.11.0.tar";
         sha256 = "17klpdrv74hgpwnhknbihg90j6sbikf4j62lq0vbfv3s7r0a0gb8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/jarchive.html";
         license = lib.licenses.free;
@@ -4579,22 +4359,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "jinx";
       ename = "jinx";
-      version = "1.9";
+      version = "1.10";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/jinx-1.9.tar";
-        sha256 = "0k6km295y5w13kl18v9b6y0szdccf89nbar3zkdincy4iid5z6n1";
+        url = "https://elpa.gnu.org/packages/jinx-1.10.tar";
+        sha256 = "19l1wcrv610l6alb9xzyfmdkmnzgcf60z3557q4dkgvz35959p4y";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/jinx.html";
         license = lib.licenses.free;
@@ -4605,7 +4381,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4617,10 +4392,7 @@
         url = "https://elpa.gnu.org/packages/jit-spell-0.4.tar";
         sha256 = "0p9nf2n0x6c6xl32aczghzipx8n5aq7a1x6r2s78xvpwr299k998";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/jit-spell.html";
         license = lib.licenses.free;
@@ -4631,7 +4403,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4643,10 +4414,7 @@
         url = "https://elpa.gnu.org/packages/js2-mode-20231224.tar";
         sha256 = "023z76zxh5q6g26x7qlgf9476lj95sj84d5s3aqhy6xyskkyyg6c";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/js2-mode.html";
         license = lib.licenses.free;
@@ -4656,7 +4424,6 @@
   json-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4668,7 +4435,7 @@
         url = "https://elpa.gnu.org/packages/json-mode-0.2.tar";
         sha256 = "1ix8nq9rjfgbq8vzzjp179j2wa11il0ys8fjjy9gnlqwk6lnk86h";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/json-mode.html";
         license = lib.licenses.free;
@@ -4678,7 +4445,6 @@
   jsonrpc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4690,7 +4456,7 @@
         url = "https://elpa.gnu.org/packages/jsonrpc-1.0.25.tar";
         sha256 = "18f0g8j1rd2fpa707w6fll6ryj7mg6hbcy2pc3xff2a4ps8zv12b";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/jsonrpc.html";
         license = lib.licenses.free;
@@ -4721,7 +4487,6 @@
   kind-icon = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       svg-lib,
@@ -4734,10 +4499,7 @@
         url = "https://elpa.gnu.org/packages/kind-icon-0.2.2.tar";
         sha256 = "1zafx7rvfyahb7zzl2n9gpb2lc8x3k0bkcap2fl0n54aw4j98i69";
       };
-      packageRequires = [
-        emacs
-        svg-lib
-      ];
+      packageRequires = [ svg-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/kind-icon.html";
         license = lib.licenses.free;
@@ -4747,7 +4509,6 @@
   kiwix = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       request,
@@ -4760,10 +4521,7 @@
         url = "https://elpa.gnu.org/packages/kiwix-1.1.5.tar";
         sha256 = "1krmlyfjs8b7ibixbmv41vhg1gm7prck6lpp61v17fgig92a9k2s";
       };
-      packageRequires = [
-        emacs
-        request
-      ];
+      packageRequires = [ request ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/kiwix.html";
         license = lib.licenses.free;
@@ -4773,7 +4531,6 @@
   kmb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4785,13 +4542,34 @@
         url = "https://elpa.gnu.org/packages/kmb-0.1.tar";
         sha256 = "12klfmdjjlyjvrzz3rx8dmamnag1fwljhs05jqwd0dv4a2q11gg5";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/kmb.html";
         license = lib.licenses.free;
       };
     }
   ) { };
+  kubed = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "kubed";
+      ename = "kubed";
+      version = "0.3.2";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/kubed-0.3.2.tar";
+        sha256 = "1adr74gdfvg9djd8hr457jgx2p08drc235l3p4ni76fnjngki1z2";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/kubed.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   landmark = callPackage (
     {
       elpaBuild,
@@ -4817,7 +4595,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       transient,
@@ -4832,7 +4609,6 @@
       };
       packageRequires = [
         auctex
-        emacs
         transient
       ];
       meta = {
@@ -4844,7 +4620,6 @@
   leaf = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4856,7 +4631,7 @@
         url = "https://elpa.gnu.org/packages/leaf-4.5.5.tar";
         sha256 = "1nvpl9ffma0ybbr7vlpcj7q33ja17zrswvl91bqljlmb4lb5121m";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/leaf.html";
         license = lib.licenses.free;
@@ -4867,7 +4642,6 @@
     {
       dash,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       m-buffer,
@@ -4882,7 +4656,6 @@
       };
       packageRequires = [
         dash
-        emacs
         m-buffer
       ];
       meta = {
@@ -4920,7 +4693,6 @@
   let-alist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4932,7 +4704,7 @@
         url = "https://elpa.gnu.org/packages/let-alist-1.0.6.tar";
         sha256 = "1fk1yl2cg4gxcn02n2gki289dgi3lv56n0akkm2h7dhhbgfr6gqm";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/let-alist.html";
         license = lib.licenses.free;
@@ -4963,19 +4735,18 @@
   lin = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "lin";
       ename = "lin";
-      version = "1.0.0";
+      version = "1.1.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/lin-1.0.0.tar";
-        sha256 = "1yxvpgh3sbw0d0zkjfgbhjc2bziqvkyj7fgwcl3814q7hh8m4146";
+        url = "https://elpa.gnu.org/packages/lin-1.1.0.tar";
+        sha256 = "1rf81r8ylq2cccx4svdkiy2rvz1rq6cw0dakrcd4jrrscww52d7c";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/lin.html";
         license = lib.licenses.free;
@@ -4985,7 +4756,6 @@
   listen = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       persist,
@@ -5002,7 +4772,6 @@
         sha256 = "1g1sv8fs8vl93fah7liaqzgwvc4b1chasx5151ayizz4q2qgwwbp";
       };
       packageRequires = [
-        emacs
         persist
         taxy
         taxy-magit-section
@@ -5017,7 +4786,6 @@
   literate-scratch = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5029,7 +4797,7 @@
         url = "https://elpa.gnu.org/packages/literate-scratch-1.0.tar";
         sha256 = "1rby70wfj6g0p4hc6xqzwgqj2g8780qm5mnjn95bl2wrvdi0ds6n";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/literate-scratch.html";
         license = lib.licenses.free;
@@ -5039,7 +4807,6 @@
   llm = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       plz,
@@ -5047,15 +4814,12 @@
     elpaBuild {
       pname = "llm";
       ename = "llm";
-      version = "0.16.1";
+      version = "0.17.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/llm-0.16.1.tar";
-        sha256 = "1fqn4fdxhazpmlh8pf6ihnh132zjqrixry3kyymsmwang6vh2y7s";
+        url = "https://elpa.gnu.org/packages/llm-0.17.1.tar";
+        sha256 = "15raqqychsag53q4pnlh6iwzb81z9zmi7nd0x5zkfpf4q71llsxc";
       };
-      packageRequires = [
-        emacs
-        plz
-      ];
+      packageRequires = [ plz ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/llm.html";
         license = lib.licenses.free;
@@ -5149,7 +4913,6 @@
   loccur = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5161,7 +4924,7 @@
         url = "https://elpa.gnu.org/packages/loccur-1.2.5.tar";
         sha256 = "0dp7nhafx5x0aw4svd826bqsrn6qk46w12p04w7khpk7d9768a8x";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/loccur.html";
         license = lib.licenses.free;
@@ -5171,7 +4934,6 @@
   logos = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5183,7 +4945,7 @@
         url = "https://elpa.gnu.org/packages/logos-1.1.1.tar";
         sha256 = "0dyy1y6225kbmsl5zy4hp0bdnnp06l05m8zqxc22alsivy2qvkjb";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/logos.html";
         license = lib.licenses.free;
@@ -5193,7 +4955,6 @@
   luwak = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5205,7 +4966,7 @@
         url = "https://elpa.gnu.org/packages/luwak-1.0.0.tar";
         sha256 = "0z6h1cg7nshv87zl4fia6l5gwf9ax6f4wgxijf2smi8cpwmv6j79";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/luwak.html";
         license = lib.licenses.free;
@@ -5258,7 +5019,6 @@
   map = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5270,7 +5030,7 @@
         url = "https://elpa.gnu.org/packages/map-3.3.1.tar";
         sha256 = "1za8wjdvyxsxvmzla823f7z0s4wbl22l8k08v8b4h4m6i7w356lp";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/map.html";
         license = lib.licenses.free;
@@ -5281,22 +5041,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "marginalia";
       ename = "marginalia";
-      version = "1.6";
+      version = "1.7";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/marginalia-1.6.tar";
-        sha256 = "0an3ayka1f7n511bjfwz42h9g5b1vhb6x47jy0k9psscr7pbhszg";
+        url = "https://elpa.gnu.org/packages/marginalia-1.7.tar";
+        sha256 = "1bwbkz71w81zcqsydvqic2xri52pm1h9nac8i7i04nl5b98pszkk";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/marginalia.html";
         license = lib.licenses.free;
@@ -5348,7 +5104,6 @@
   mct = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5360,7 +5115,7 @@
         url = "https://elpa.gnu.org/packages/mct-1.0.0.tar";
         sha256 = "0f8znz4basrdh56pcldsazxv3mwqir807lsaza2g5bfqws0c7h8k";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/mct.html";
         license = lib.licenses.free;
@@ -5413,7 +5168,6 @@
   midi-kbd = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5425,7 +5179,7 @@
         url = "https://elpa.gnu.org/packages/midi-kbd-0.2.tar";
         sha256 = "0jd92rainjd1nx72z7mrvsxs3az6axxiw1v9sbpsj03x8qq0129q";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/midi-kbd.html";
         license = lib.licenses.free;
@@ -5436,7 +5190,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5448,10 +5201,7 @@
         url = "https://elpa.gnu.org/packages/mines-1.6.tar";
         sha256 = "0j52n43mv963hpgdh5kk1k9wi821r6w3diwdp47rfwsijdd0wnhs";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/mines.html";
         license = lib.licenses.free;
@@ -5461,7 +5211,6 @@
   minibuffer-header = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5473,7 +5222,7 @@
         url = "https://elpa.gnu.org/packages/minibuffer-header-0.5.tar";
         sha256 = "1qic33wsdba5xw3qxigq18nibwhj45ggk0ragy4zj9cfy1l2ni44";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/minibuffer-header.html";
         license = lib.licenses.free;
@@ -5526,7 +5275,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5538,10 +5286,7 @@
         url = "https://elpa.gnu.org/packages/mmm-mode-0.5.11.tar";
         sha256 = "0dh76lk0am07j2zi7hhbmr6cnnss7l0b9rhi9is0w0n5i7j4i0p2";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/mmm-mode.html";
         license = lib.licenses.free;
@@ -5551,7 +5296,6 @@
   modus-themes = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5563,7 +5307,7 @@
         url = "https://elpa.gnu.org/packages/modus-themes-4.4.0.tar";
         sha256 = "1bqvyf8xq55dligwqhw4d6z9bv529rhnijxv5y5gdlzap973bf71";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/modus-themes.html";
         license = lib.licenses.free;
@@ -5573,7 +5317,6 @@
   mpdired = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5585,7 +5328,7 @@
         url = "https://elpa.gnu.org/packages/mpdired-2.tar";
         sha256 = "0synpanyqka8nyz9mma69na307vm5pjvn21znbdvz56gka2mbg23";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/mpdired.html";
         license = lib.licenses.free;
@@ -5659,7 +5402,6 @@
   myers = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5671,7 +5413,7 @@
         url = "https://elpa.gnu.org/packages/myers-0.1.tar";
         sha256 = "0a053w7nj0qfryvsh1ss854wxwbk5mhkl8a5nprcfgsh4qh2m487";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/myers.html";
         license = lib.licenses.free;
@@ -5702,7 +5444,6 @@
   nameless = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5714,7 +5455,7 @@
         url = "https://elpa.gnu.org/packages/nameless-1.0.2.tar";
         sha256 = "0m3z701j2i13zmr4g0wjd3ms6ajr6w371n5kx95n9ssxyjwjppcm";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/nameless.html";
         license = lib.licenses.free;
@@ -5725,7 +5466,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5737,10 +5477,7 @@
         url = "https://elpa.gnu.org/packages/names-20151201.0.tar";
         sha256 = "0nf6n8hk58a7r56d899s5dsva3jjvh3qx9g2d1hra403fwlds74k";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/names.html";
         license = lib.licenses.free;
@@ -5750,7 +5487,6 @@
   nano-agenda = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5762,7 +5498,7 @@
         url = "https://elpa.gnu.org/packages/nano-agenda-0.3.tar";
         sha256 = "12sh6wqqd13sv966wj4k4djidn238fdb6l4wg3z9ib0dx36nygcr";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/nano-agenda.html";
         license = lib.licenses.free;
@@ -5772,7 +5508,6 @@
   nano-modeline = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5784,7 +5519,7 @@
         url = "https://elpa.gnu.org/packages/nano-modeline-1.1.0.tar";
         sha256 = "1x4b4j82vzbi1mhbs9bwgw41hcagnfk56kswjk928i179pnkr0cx";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/nano-modeline.html";
         license = lib.licenses.free;
@@ -5794,7 +5529,6 @@
   nano-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5806,7 +5540,7 @@
         url = "https://elpa.gnu.org/packages/nano-theme-0.3.4.tar";
         sha256 = "0x49lk0kx8mz72a81li6gwg3kivn7bn4ld0mml28smzqqfr3873a";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/nano-theme.html";
         license = lib.licenses.free;
@@ -5816,7 +5550,6 @@
   nftables-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5828,7 +5561,7 @@
         url = "https://elpa.gnu.org/packages/nftables-mode-1.1.tar";
         sha256 = "1wjw6n60kj84j8gj62mr6s97xd0aqvr4v7npyxwmhckw9z13xcqv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/nftables-mode.html";
         license = lib.licenses.free;
@@ -5839,7 +5572,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5851,10 +5583,7 @@
         url = "https://elpa.gnu.org/packages/nhexl-mode-1.5.tar";
         sha256 = "1i1by5bp5dby2r2jhzr0jvnchrybgnzmc5ln84w66180shk2s3yk";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/nhexl-mode.html";
         license = lib.licenses.free;
@@ -5906,7 +5635,6 @@
   notmuch-indicator = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5918,7 +5646,7 @@
         url = "https://elpa.gnu.org/packages/notmuch-indicator-1.2.0.tar";
         sha256 = "1n525slxs0l5nbila1sy62fz384yz7f54nrq1ixdlq0j3czgh9kz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/notmuch-indicator.html";
         license = lib.licenses.free;
@@ -6039,7 +5767,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6051,10 +5778,7 @@
         url = "https://elpa.gnu.org/packages/objed-0.8.3.tar";
         sha256 = "1shgpha6f1pql95v86whsw6w6j7v35cas98fyygwrpkcrxx9a56r";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/objed.html";
         license = lib.licenses.free;
@@ -6107,19 +5831,18 @@
   openpgp = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "openpgp";
       ename = "openpgp";
-      version = "1.0.1";
+      version = "1.0.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/openpgp-1.0.1.tar";
-        sha256 = "052wh38q6r09avxa0bgc5gn4769763zmgijza76mb0b3lzj66syv";
+        url = "https://elpa.gnu.org/packages/openpgp-1.0.2.tar";
+        sha256 = "1gaq6hf9mwk52zjqw3d0wrj9l8mgzrbrk7nzywap4psnriq0vs0j";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/openpgp.html";
         license = lib.licenses.free;
@@ -6129,7 +5852,6 @@
   orderless = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6141,7 +5863,7 @@
         url = "https://elpa.gnu.org/packages/orderless-1.1.tar";
         sha256 = "1qjxln21ydc86kabk5kwa6ky40qjqcrk5nmc92w42x3ypxs711f3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/orderless.html";
         license = lib.licenses.free;
@@ -6151,19 +5873,18 @@
   org = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "org";
       ename = "org";
-      version = "9.7.6";
+      version = "9.7.10";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/org-9.7.6.tar";
-        sha256 = "0pxjc2bydnzd31wg71nfh7zzf3mhsnzm2nd7p736bj1w0pvg89ng";
+        url = "https://elpa.gnu.org/packages/org-9.7.10.tar";
+        sha256 = "0rabxq2diikdwifybril1b9cxkwry7agyw8gsdyf1n800f8vq5ka";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org.html";
         license = lib.licenses.free;
@@ -6173,7 +5894,6 @@
   org-contacts = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6186,10 +5906,7 @@
         url = "https://elpa.gnu.org/packages/org-contacts-1.1.tar";
         sha256 = "0gqanhnrxajx5cf7g9waks23sclbmvmwjqrs0q4frcih3gs2nhix";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org-contacts.html";
         license = lib.licenses.free;
@@ -6199,7 +5916,6 @@
   org-edna = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6214,7 +5930,6 @@
         sha256 = "1pifs5mbcjab21ylclck4kjdcds1xkvym27ncn9wwr8fl3fff2yl";
       };
       packageRequires = [
-        emacs
         org
         seq
       ];
@@ -6227,7 +5942,6 @@
   org-jami-bot = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       jami-bot,
       lib,
@@ -6240,10 +5954,7 @@
         url = "https://elpa.gnu.org/packages/org-jami-bot-0.0.5.tar";
         sha256 = "1fiv0a7k6alvfvb7c6av0kbkwbw58plw05hhcf1vnkr9gda3s13y";
       };
-      packageRequires = [
-        emacs
-        jami-bot
-      ];
+      packageRequires = [ jami-bot ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org-jami-bot.html";
         license = lib.licenses.free;
@@ -6254,22 +5965,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "org-modern";
       ename = "org-modern";
-      version = "1.3";
+      version = "1.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/org-modern-1.3.tar";
-        sha256 = "1lpl9q9ijyp6pwb0qap9ydzkq0pd5xkbfpaqy1nvcy5b906jmkdj";
+        url = "https://elpa.gnu.org/packages/org-modern-1.5.tar";
+        sha256 = "08s253r3z5r37swlsgrp97ls7p3bdr4hr2xvyb1pm57j7livv74b";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org-modern.html";
         license = lib.licenses.free;
@@ -6279,7 +5986,6 @@
   org-notify = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6291,7 +5997,7 @@
         url = "https://elpa.gnu.org/packages/org-notify-0.1.1.tar";
         sha256 = "1vg0h32x5lc3p5n71m23q8mfdd1fq9ffmy9rsm5rcdphfk8s9x5l";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org-notify.html";
         license = lib.licenses.free;
@@ -6302,7 +6008,6 @@
     {
       boxy,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6317,7 +6022,6 @@
       };
       packageRequires = [
         boxy
-        emacs
         org
       ];
       meta = {
@@ -6329,7 +6033,6 @@
   org-remark = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6342,10 +6045,7 @@
         url = "https://elpa.gnu.org/packages/org-remark-1.2.2.tar";
         sha256 = "01iprzgbyvbfpxp6fls4lfx2lxx7xkff80m35s9kc0ih5jlxc5qs";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org-remark.html";
         license = lib.licenses.free;
@@ -6355,7 +6055,6 @@
   org-transclusion = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6368,10 +6067,7 @@
         url = "https://elpa.gnu.org/packages/org-transclusion-1.4.0.tar";
         sha256 = "0ci6xja3jkj1a9f76sf3780gcjrdpbds2y2bwba3b55fjmr1fscl";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org-transclusion.html";
         license = lib.licenses.free;
@@ -6381,7 +6077,6 @@
   org-translate = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6394,10 +6089,7 @@
         url = "https://elpa.gnu.org/packages/org-translate-0.1.4.tar";
         sha256 = "0s0vqpncb6rvhpxdir5ghanjyhpw7bplqfh3bpgri5ay2b46kj4f";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/org-translate.html";
         license = lib.licenses.free;
@@ -6407,7 +6099,6 @@
   orgalist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6419,7 +6110,7 @@
         url = "https://elpa.gnu.org/packages/orgalist-1.16.tar";
         sha256 = "0j78g12q66piclraa2nvd1h4ri8d6cnw5jahw6k5zi4xfjag6yx3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/orgalist.html";
         license = lib.licenses.free;
@@ -6451,22 +6142,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "osm";
       ename = "osm";
-      version = "1.3";
+      version = "1.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/osm-1.3.tar";
-        sha256 = "0s5k6akdvbm9gsgzjlz795vgfy3pkl4qdk45p16p40f59dr49g4r";
+        url = "https://elpa.gnu.org/packages/osm-1.4.tar";
+        sha256 = "0cix4jn3919xnlsj85l4m83znkqf4m2988zzqwcsvvvjrmgccanh";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/osm.html";
         license = lib.licenses.free;
@@ -6476,7 +6163,6 @@
   other-frame-window = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6488,7 +6174,7 @@
         url = "https://elpa.gnu.org/packages/other-frame-window-1.0.6.tar";
         sha256 = "1x8i6hbl48vmp5h43drr35lwaiwhcyr3vnk7rcyim5jl2ijw8yc0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/other-frame-window.html";
         license = lib.licenses.free;
@@ -6498,7 +6184,6 @@
   pabbrev = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6510,7 +6195,7 @@
         url = "https://elpa.gnu.org/packages/pabbrev-4.3.0.tar";
         sha256 = "1fplbmzqz066gsmvmf2indg4n348vdgs2m34dm32gnrjghfrxxhs";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/pabbrev.html";
         license = lib.licenses.free;
@@ -6521,7 +6206,6 @@
     {
       async,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6533,10 +6217,7 @@
         url = "https://elpa.gnu.org/packages/paced-1.1.3.tar";
         sha256 = "0j2362zq22j6qma6bb6jh6qpd12zrc161pgl9cfhnq5m3s9i1sz4";
       };
-      packageRequires = [
-        async
-        emacs
-      ];
+      packageRequires = [ async ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/paced.html";
         license = lib.licenses.free;
@@ -6547,7 +6228,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6559,10 +6239,7 @@
         url = "https://elpa.gnu.org/packages/parsec-0.1.3.tar";
         sha256 = "032m9iks5a05vbc4159dfs9b7shmqm6mk05jgbs9ndvy400drwd6";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/parsec.html";
         license = lib.licenses.free;
@@ -6572,7 +6249,6 @@
   parser-generator = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6584,7 +6260,7 @@
         url = "https://elpa.gnu.org/packages/parser-generator-0.2.1.tar";
         sha256 = "1vrgkvcj16550frq2jivw31cmq6rhwrifmdk4rf0266br3jdarpf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/parser-generator.html";
         license = lib.licenses.free;
@@ -6594,7 +6270,6 @@
   path-iterator = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6606,7 +6281,7 @@
         url = "https://elpa.gnu.org/packages/path-iterator-1.0.tar";
         sha256 = "0v9gasc0wlqd7pks6k3695md7mdfnaknh6xinmp4pkvvalfh7shv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/path-iterator.html";
         license = lib.licenses.free;
@@ -6616,7 +6291,6 @@
   peg = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6628,7 +6302,7 @@
         url = "https://elpa.gnu.org/packages/peg-1.0.1.tar";
         sha256 = "14ll56fn9n11nydydslp7xyn79122dprm89i181ks170v0qcsps3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/peg.html";
         license = lib.licenses.free;
@@ -6638,7 +6312,6 @@
   perl-doc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6650,7 +6323,7 @@
         url = "https://elpa.gnu.org/packages/perl-doc-0.81.tar";
         sha256 = "1828jfl5dwk1751jsrpr2gr8hs1x315xlb9vhiis8frzvqmsribw";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/perl-doc.html";
         license = lib.licenses.free;
@@ -6660,7 +6333,6 @@
   persist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6672,7 +6344,7 @@
         url = "https://elpa.gnu.org/packages/persist-0.6.1.tar";
         sha256 = "1a7lls81q247mbkcnifmsva16cfjjma6yihxmj5zrj8ac774z9j3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/persist.html";
         license = lib.licenses.free;
@@ -6682,7 +6354,6 @@
   phps-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6694,7 +6365,7 @@
         url = "https://elpa.gnu.org/packages/phps-mode-0.4.49.tar";
         sha256 = "1zxzv6h2075s0ldwr9izfy3sxrrg3x5y5vilnlgnwd7prcq8qa8y";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/phps-mode.html";
         license = lib.licenses.free;
@@ -6725,29 +6396,71 @@
   plz = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "plz";
       ename = "plz";
-      version = "0.9";
+      version = "0.9.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/plz-0.9.tar";
-        sha256 = "1wgcfwrmbw6bl00midhn99hn3fvbavkibb4r6s99yzmd48vyapr8";
+        url = "https://elpa.gnu.org/packages/plz-0.9.1.tar";
+        sha256 = "0kx8zjqczsqhxd95bdy9b0kkpgkva4zq549d2hcfrkqhrqivm6qd";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/plz.html";
         license = lib.licenses.free;
       };
     }
   ) { };
+  plz-event-source = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+      plz-media-type,
+    }:
+    elpaBuild {
+      pname = "plz-event-source";
+      ename = "plz-event-source";
+      version = "0.1.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/plz-event-source-0.1.1.tar";
+        sha256 = "0mraza6r8p6rwmsmgz7kkllhwi6spz8jzkk458jlgqxilm0jajib";
+      };
+      packageRequires = [ plz-media-type ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/plz-event-source.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
+  plz-media-type = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+      plz,
+    }:
+    elpaBuild {
+      pname = "plz-media-type";
+      ename = "plz-media-type";
+      version = "0.2.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/plz-media-type-0.2.1.tar";
+        sha256 = "05hr78iw9s34vf2lpyh79xfnd4gs4q07rha1ahdrmxvkk9mnmk90";
+      };
+      packageRequires = [ plz ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/plz-media-type.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   plz-see = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       plz,
@@ -6760,10 +6473,7 @@
         url = "https://elpa.gnu.org/packages/plz-see-0.1.tar";
         sha256 = "1mi35d9b26d425v1kkmmbh477klcxf76fnyg154ddjm0nkgqq90d";
       };
-      packageRequires = [
-        emacs
-        plz
-      ];
+      packageRequires = [ plz ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/plz-see.html";
         license = lib.licenses.free;
@@ -6773,7 +6483,6 @@
   poke = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6785,7 +6494,7 @@
         url = "https://elpa.gnu.org/packages/poke-3.2.tar";
         sha256 = "15j4g5y427d9mja2irv3ak6x60ik4kpnscnwl9pqym7qly7sa3v9";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/poke.html";
         license = lib.licenses.free;
@@ -6837,7 +6546,6 @@
   popper = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6849,7 +6557,7 @@
         url = "https://elpa.gnu.org/packages/popper-0.4.6.tar";
         sha256 = "0xwy4p9g0lfd4ybamsl5gsppmx79yv16s4lh095x5y5qfmgcvq2c";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/popper.html";
         license = lib.licenses.free;
@@ -6859,7 +6567,6 @@
   posframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6871,7 +6578,7 @@
         url = "https://elpa.gnu.org/packages/posframe-1.4.3.tar";
         sha256 = "1kw37dhyd6qxj0h2qpzi539jrgc0pj90psf2k58z4jc9199bgsax";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/posframe.html";
         license = lib.licenses.free;
@@ -6881,7 +6588,6 @@
   pq = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6893,7 +6599,7 @@
         url = "https://elpa.gnu.org/packages/pq-0.2.tar";
         sha256 = "0d8ylsbmypaj29w674a4k445zr6hnggic8rsv7wx7jml6p2zph2n";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/pq.html";
         license = lib.licenses.free;
@@ -6904,7 +6610,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6916,10 +6621,7 @@
         url = "https://elpa.gnu.org/packages/preview-auto-0.3.tar";
         sha256 = "19jih2bn6ac82jx6w7jhv9hbz47c8argv24lfglvv6532fda218r";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/preview-auto.html";
         license = lib.licenses.free;
@@ -6930,7 +6632,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6942,10 +6643,7 @@
         url = "https://elpa.gnu.org/packages/preview-tailor-0.2.tar";
         sha256 = "1mqh2myz5w84f4n01ibd695h4mnqwjxmg7rvs7pz3sylz1xqyks7";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/preview-tailor.html";
         license = lib.licenses.free;
@@ -6955,7 +6653,6 @@
   project = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xref,
@@ -6968,10 +6665,7 @@
         url = "https://elpa.gnu.org/packages/project-0.11.1.tar";
         sha256 = "1973d6z7nx9pp5gadqk8p71v6s5wqja40a0f8zjrn6rrnfarrcd0";
       };
-      packageRequires = [
-        emacs
-        xref
-      ];
+      packageRequires = [ xref ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/project.html";
         license = lib.licenses.free;
@@ -7023,7 +6717,6 @@
   pulsar = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7035,7 +6728,7 @@
         url = "https://elpa.gnu.org/packages/pulsar-1.0.1.tar";
         sha256 = "0xljxkls6lckfg5whx2kb44dp67q2jfs7cbk6ih5b3zm6h599d4k";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/pulsar.html";
         license = lib.licenses.free;
@@ -7046,7 +6739,6 @@
     {
       async,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xr,
@@ -7061,7 +6753,6 @@
       };
       packageRequires = [
         async
-        emacs
         xr
       ];
       meta = {
@@ -7095,7 +6786,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7107,10 +6797,7 @@
         url = "https://elpa.gnu.org/packages/python-0.28.tar";
         sha256 = "042jhg87bnc750wwjwvp32ici3pyswx1pza2qz014ykdqqnsx0aq";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/python.html";
         license = lib.licenses.free;
@@ -7204,7 +6891,6 @@
   rcirc-color = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7216,7 +6902,7 @@
         url = "https://elpa.gnu.org/packages/rcirc-color-0.4.5.tar";
         sha256 = "0sfwmi0sspj7sx1psij4fzq1knwva8706w0204mbjxsq2nh5s9f3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/rcirc-color.html";
         license = lib.licenses.free;
@@ -7247,7 +6933,6 @@
   rcirc-sqlite = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7259,7 +6944,7 @@
         url = "https://elpa.gnu.org/packages/rcirc-sqlite-1.0.2.tar";
         sha256 = "128wq3mm2ckcchly6c31i87jrkq19q7ysvx5fg34jhjg53dkrz28";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/rcirc-sqlite.html";
         license = lib.licenses.free;
@@ -7269,7 +6954,6 @@
   realgud = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7285,7 +6969,6 @@
         sha256 = "1iisvzxvdsifxkz7b2wacw85dkjagrmbcdhcfsnswnfbp3r3kg35";
       };
       packageRequires = [
-        emacs
         load-relative
         loc-changes
         test-simple
@@ -7299,7 +6982,6 @@
   realgud-ipdb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       realgud,
@@ -7312,10 +6994,7 @@
         url = "https://elpa.gnu.org/packages/realgud-ipdb-1.0.0.tar";
         sha256 = "0zmgsrb15rmgszidx4arjazb6fz523q5w516z5k5cn92wfzfyncr";
       };
-      packageRequires = [
-        emacs
-        realgud
-      ];
+      packageRequires = [ realgud ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/realgud-ipdb.html";
         license = lib.licenses.free;
@@ -7326,7 +7005,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7342,7 +7020,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         load-relative
         realgud
       ];
@@ -7355,7 +7032,6 @@
   realgud-lldb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7370,7 +7046,6 @@
         sha256 = "1g4spjrldyi9rrh5dwrcqpz5qm37fq2qpvmirxvdqgfbwl6gapzj";
       };
       packageRequires = [
-        emacs
         load-relative
         realgud
       ];
@@ -7384,7 +7059,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7400,7 +7074,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         load-relative
         realgud
       ];
@@ -7414,7 +7087,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7430,7 +7102,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         load-relative
         realgud
       ];
@@ -7444,7 +7115,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7460,7 +7130,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         load-relative
         realgud
       ];
@@ -7473,7 +7142,6 @@
   realgud-trepan-xpy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7488,7 +7156,6 @@
         sha256 = "13fll0c6p2idg56q0czgv6s00vvb585b40dn3b14hdpy0givrc0x";
       };
       packageRequires = [
-        emacs
         load-relative
         realgud
       ];
@@ -7501,7 +7168,6 @@
   rec-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7513,7 +7179,7 @@
         url = "https://elpa.gnu.org/packages/rec-mode-1.9.3.tar";
         sha256 = "00hps4pi7r20qqqlfl8g5dqwipgyqqrhxc4hi5igl0rg563jc1wx";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/rec-mode.html";
         license = lib.licenses.free;
@@ -7544,7 +7210,6 @@
   relint = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xr,
@@ -7552,15 +7217,12 @@
     elpaBuild {
       pname = "relint";
       ename = "relint";
-      version = "1.24";
+      version = "2.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/relint-1.24.tar";
-        sha256 = "0pnv2pkx5jq30049zplrmspkm1cc7p6vy9xfv215d27v8nas0374";
+        url = "https://elpa.gnu.org/packages/relint-2.0.tar";
+        sha256 = "0r89b5yk5lp92k4gnr0sx6ccilqzpv6kd5csqhxydk0xmqh8rsff";
       };
-      packageRequires = [
-        emacs
-        xr
-      ];
+      packageRequires = [ xr ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/relint.html";
         license = lib.licenses.free;
@@ -7570,7 +7232,6 @@
   repology = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7582,7 +7243,7 @@
         url = "https://elpa.gnu.org/packages/repology-1.2.4.tar";
         sha256 = "0nj4dih9mv8crqq8rd4k8dzgq7l0195syfxsf2gyikmqz9sjbr85";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/repology.html";
         license = lib.licenses.free;
@@ -7680,7 +7341,6 @@
       cl-lib ? null,
       cl-print ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7696,7 +7356,6 @@
         cl-generic
         cl-lib
         cl-print
-        emacs
       ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/rudel.html";
@@ -7707,7 +7366,6 @@
   satchel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -7720,10 +7378,7 @@
         url = "https://elpa.gnu.org/packages/satchel-0.2.tar";
         sha256 = "115rkq2ygawsg8ph44zfqwsd9ykm4370v0whgjwhc1wx2iyn5ir9";
       };
-      packageRequires = [
-        emacs
-        project
-      ];
+      packageRequires = [ project ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/satchel.html";
         license = lib.licenses.free;
@@ -7734,7 +7389,6 @@
     {
       dash,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7746,10 +7400,7 @@
         url = "https://elpa.gnu.org/packages/scanner-0.2.tar";
         sha256 = "1c42mg7m6fa7xw3svv741sgrc9zjl1zcq0vg45k61iqmnx8d44vp";
       };
-      packageRequires = [
-        dash
-        emacs
-      ];
+      packageRequires = [ dash ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/scanner.html";
         license = lib.licenses.free;
@@ -7822,7 +7473,6 @@
   setup = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7834,7 +7484,7 @@
         url = "https://elpa.gnu.org/packages/setup-1.4.0.tar";
         sha256 = "0id7j8xvbkbpfiv7m55dl64y27dpiczljagldf4p9q6qwlhf42f7";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/setup.html";
         license = lib.licenses.free;
@@ -7865,7 +7515,6 @@
   shell-command-plus = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7877,7 +7526,7 @@
         url = "https://elpa.gnu.org/packages/shell-command+-2.4.2.tar";
         sha256 = "1kjj8n3nws7dl7k3ksnfx0s0kwvqb9wzy9k42xs5s51k7xrp1l18";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/shell-command+.html";
         license = lib.licenses.free;
@@ -7929,7 +7578,6 @@
   site-lisp = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7941,7 +7589,7 @@
         url = "https://elpa.gnu.org/packages/site-lisp-0.1.2.tar";
         sha256 = "1w27nd061y7a5qhdmij2056751wx9nwv89qx3hxcl473iz03b09l";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/site-lisp.html";
         license = lib.licenses.free;
@@ -8036,7 +7684,6 @@
   smart-yank = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8048,7 +7695,7 @@
         url = "https://elpa.gnu.org/packages/smart-yank-0.1.1.tar";
         sha256 = "08dc4c60jcjyiixyzckxk5qk6s2pl1jmrp4h1bj53ssd1kn4208m";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/smart-yank.html";
         license = lib.licenses.free;
@@ -8059,7 +7706,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8071,10 +7717,7 @@
         url = "https://elpa.gnu.org/packages/sml-mode-6.12.tar";
         sha256 = "10zp0gi5rbjjxjzn9k6klvdms9k3yxx0qry0wa75a68sj5x2rdzh";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/sml-mode.html";
         license = lib.licenses.free;
@@ -8084,7 +7727,6 @@
   so-long = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8096,7 +7738,7 @@
         url = "https://elpa.gnu.org/packages/so-long-1.1.2.tar";
         sha256 = "01qdxlsllpj5ajixkqf7v9p95zn9qnvjdnp30v54ymj2pd0d9a32";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/so-long.html";
         license = lib.licenses.free;
@@ -8107,7 +7749,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8119,10 +7760,7 @@
         url = "https://elpa.gnu.org/packages/soap-client-3.2.3.tar";
         sha256 = "1yhs661g0vqxpxqcxgsxvljmrpcqzl0y52lz6jvfilmshw7r6k2s";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/soap-client.html";
         license = lib.licenses.free;
@@ -8133,7 +7771,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8145,10 +7782,7 @@
         url = "https://elpa.gnu.org/packages/sokoban-1.4.9.tar";
         sha256 = "1l3d4al96252kdhyn4dr88ir67kay57n985w0qy8p930ncrs846v";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/sokoban.html";
         license = lib.licenses.free;
@@ -8158,7 +7792,6 @@
   sotlisp = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8170,7 +7803,7 @@
         url = "https://elpa.gnu.org/packages/sotlisp-1.6.2.tar";
         sha256 = "0q65iwr89cwwqnc1kndf2agq5wp48a7k02qsksgaj0n6zv7i4dfn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/sotlisp.html";
         license = lib.licenses.free;
@@ -8180,7 +7813,6 @@
   spacious-padding = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8192,7 +7824,7 @@
         url = "https://elpa.gnu.org/packages/spacious-padding-0.5.0.tar";
         sha256 = "0x5bsyd6b1d3bzrsrpf9nvw7xj5ch114m2dilq64bg8y2db3452z";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/spacious-padding.html";
         license = lib.licenses.free;
@@ -8202,7 +7834,6 @@
   spinner = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8214,7 +7845,7 @@
         url = "https://elpa.gnu.org/packages/spinner-1.7.4.tar";
         sha256 = "0lq8q62q5an8199p8pyafg5l6hdnnqi6i6sybnk60sdcqy62pa6r";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/spinner.html";
         license = lib.licenses.free;
@@ -8245,7 +7876,6 @@
   sql-cassandra = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8257,7 +7887,7 @@
         url = "https://elpa.gnu.org/packages/sql-cassandra-0.2.2.tar";
         sha256 = "154rymq0k6869cw7sc7nhx3di5qv1ffgf8shkxc22gvkrj2s7p9b";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/sql-cassandra.html";
         license = lib.licenses.free;
@@ -8289,7 +7919,6 @@
   srht = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       plz,
@@ -8304,7 +7933,6 @@
         sha256 = "0ps49syzlaf4lxvji61y6y7r383r65v96d57hj75xkn6hvyrz74n";
       };
       packageRequires = [
-        emacs
         plz
         transient
       ];
@@ -8317,7 +7945,6 @@
   ssh-deploy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8329,7 +7956,7 @@
         url = "https://elpa.gnu.org/packages/ssh-deploy-3.1.16.tar";
         sha256 = "0fb88l3270d7l808q8x16zcvjgsjbyhgifgv17syfsj0ja63x28p";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ssh-deploy.html";
         license = lib.licenses.free;
@@ -8339,19 +7966,18 @@
   standard-themes = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "standard-themes";
       ename = "standard-themes";
-      version = "2.0.1";
+      version = "2.1.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/standard-themes-2.0.1.tar";
-        sha256 = "0cyr3n9w359sa8ylcgzsvhxrk9f1rl1scb5339ci2la7zpg5vxwr";
+        url = "https://elpa.gnu.org/packages/standard-themes-2.1.0.tar";
+        sha256 = "0x7fphd36kwg4vfwix5rq7260xl6x6cjfwsq11rj4af30sm4hlfn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/standard-themes.html";
         license = lib.licenses.free;
@@ -8361,7 +7987,6 @@
   stream = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8373,7 +7998,7 @@
         url = "https://elpa.gnu.org/packages/stream-2.3.0.tar";
         sha256 = "0224hjcxvy3cxv1c3pz9j2laxld2cxqbs5sigr02fcdcb9qn7hay";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/stream.html";
         license = lib.licenses.free;
@@ -8383,7 +8008,6 @@
   substitute = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8395,7 +8019,7 @@
         url = "https://elpa.gnu.org/packages/substitute-0.3.1.tar";
         sha256 = "0038kkn6v2w3asg9abwary2cacr9wbw90wdvq7q9wyk1818cygff";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/substitute.html";
         license = lib.licenses.free;
@@ -8405,7 +8029,6 @@
   svg = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8417,7 +8040,7 @@
         url = "https://elpa.gnu.org/packages/svg-1.1.tar";
         sha256 = "10x2rry349ibzd9awy4rg18cd376yvkzqsyq0fm4i05kq4dzqp4a";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/svg.html";
         license = lib.licenses.free;
@@ -8427,7 +8050,6 @@
   svg-clock = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       svg,
@@ -8440,10 +8062,7 @@
         url = "https://elpa.gnu.org/packages/svg-clock-1.2.tar";
         sha256 = "0r0wayb1q0dd2yi1nqa0m4jfy36lydxxa6xvvd6amgh9sy499qs8";
       };
-      packageRequires = [
-        emacs
-        svg
-      ];
+      packageRequires = [ svg ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/svg-clock.html";
         license = lib.licenses.free;
@@ -8453,7 +8072,6 @@
   svg-lib = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8465,7 +8083,7 @@
         url = "https://elpa.gnu.org/packages/svg-lib-0.3.tar";
         sha256 = "1s7n3j1yzprs9frb554c66pcrv3zss1y26y6qgndii4bbzpa7jh8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/svg-lib.html";
         license = lib.licenses.free;
@@ -8475,7 +8093,6 @@
   svg-tag-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       svg-lib,
@@ -8488,10 +8105,7 @@
         url = "https://elpa.gnu.org/packages/svg-tag-mode-0.3.2.tar";
         sha256 = "0wzcq00kbjpbwz7acn4d7jd98v5kicq3iwgf6dnmz2kflvkfwkvr";
       };
-      packageRequires = [
-        emacs
-        svg-lib
-      ];
+      packageRequires = [ svg-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/svg-tag-mode.html";
         license = lib.licenses.free;
@@ -8501,7 +8115,6 @@
   swiper = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -8514,10 +8127,7 @@
         url = "https://elpa.gnu.org/packages/swiper-0.14.2.tar";
         sha256 = "1rzp78ix19ddm7fx7p4i5iybd5lw244kqvf3nrafz3r7q6hi8yds";
       };
-      packageRequires = [
-        emacs
-        ivy
-      ];
+      packageRequires = [ ivy ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/swiper.html";
         license = lib.licenses.free;
@@ -8528,7 +8138,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8540,10 +8149,7 @@
         url = "https://elpa.gnu.org/packages/switchy-window-1.3.tar";
         sha256 = "0ym5cy6czsrd15f8rgh3dad8fwn8pb2xrvhlmdikc59cc29zamrv";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/switchy-window.html";
         license = lib.licenses.free;
@@ -8553,7 +8159,6 @@
   sxhkdrc-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8565,7 +8170,7 @@
         url = "https://elpa.gnu.org/packages/sxhkdrc-mode-1.0.0.tar";
         sha256 = "0gfv5l71md2ica9jfa8ynwfag3zvayc435pl91lzcz92qy5n0hlj";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/sxhkdrc-mode.html";
         license = lib.licenses.free;
@@ -8575,7 +8180,6 @@
   system-packages = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8587,7 +8191,7 @@
         url = "https://elpa.gnu.org/packages/system-packages-1.0.13.tar";
         sha256 = "0xlbq44c7f2assp36g5z9hn5gldq76wzpcinp782whqzpgz2k4sy";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/system-packages.html";
         license = lib.licenses.free;
@@ -8619,7 +8223,6 @@
   tam = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       queue,
@@ -8632,10 +8235,7 @@
         url = "https://elpa.gnu.org/packages/tam-0.1.tar";
         sha256 = "16ms55cwm2cwixl03a3bbsqs159c3r3dv5kaazvsghby6c511bx8";
       };
-      packageRequires = [
-        emacs
-        queue
-      ];
+      packageRequires = [ queue ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tam.html";
         license = lib.licenses.free;
@@ -8645,19 +8245,18 @@
   taxy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "taxy";
       ename = "taxy";
-      version = "0.10.1";
+      version = "0.10.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/taxy-0.10.1.tar";
-        sha256 = "0r4kv0lqjk720p8kfah256370miqg68598jp5466sc6v9qax4wd9";
+        url = "https://elpa.gnu.org/packages/taxy-0.10.2.tar";
+        sha256 = "1nmlx2rvlgzvmz1h3s5yn3qnad12pn2a83gjzxf3ln79p8rv1mj6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/taxy.html";
         license = lib.licenses.free;
@@ -8667,7 +8266,6 @@
   taxy-magit-section = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       magit-section,
@@ -8676,13 +8274,12 @@
     elpaBuild {
       pname = "taxy-magit-section";
       ename = "taxy-magit-section";
-      version = "0.13";
+      version = "0.14";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/taxy-magit-section-0.13.tar";
-        sha256 = "06sivl4rc06qr67qw2gqpw7lsaqf3j78llkrljwby7a77yzlhbrj";
+        url = "https://elpa.gnu.org/packages/taxy-magit-section-0.14.tar";
+        sha256 = "13xwhqlvzfkm5gpprv683r8jri6wy54bhbzg3wiw3m020hqw6ygi";
       };
       packageRequires = [
-        emacs
         magit-section
         taxy
       ];
@@ -8695,7 +8292,6 @@
   temp-buffer-browse = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8707,7 +8303,7 @@
         url = "https://elpa.gnu.org/packages/temp-buffer-browse-1.5.tar";
         sha256 = "00hbh25fj5fm9dsp8fpdk8lap3gi5jlva6f0m6kvjqnmvc06q36r";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/temp-buffer-browse.html";
         license = lib.licenses.free;
@@ -8718,22 +8314,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "tempel";
       ename = "tempel";
-      version = "1.1";
+      version = "1.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/tempel-1.1.tar";
-        sha256 = "01zrp3wi4nvp67wda1b5fyjfxd0akhk7aqc2nqh1sk4mjp5zpnsq";
+        url = "https://elpa.gnu.org/packages/tempel-1.2.tar";
+        sha256 = "0lvdd7lvdx4yf0zhrv380y5q3zvvk7gsxjgxj2c40np86c4q2q7m";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tempel.html";
         license = lib.licenses.free;
@@ -8765,7 +8357,6 @@
   tex-item = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8777,7 +8368,7 @@
         url = "https://elpa.gnu.org/packages/tex-item-0.1.tar";
         sha256 = "0ggbn3lk64cv6pnw97ww7vn250jchj80zx3hvkcqlccyw34x6ziy";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tex-item.html";
         license = lib.licenses.free;
@@ -8788,7 +8379,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8800,10 +8390,7 @@
         url = "https://elpa.gnu.org/packages/tex-parens-0.4.tar";
         sha256 = "08mj18sh32z61kjizf3y6bb0zvb6qgdhrk9q7b15bi5mllk834zd";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tex-parens.html";
         license = lib.licenses.free;
@@ -8813,7 +8400,6 @@
   theme-buffet = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8825,7 +8411,7 @@
         url = "https://elpa.gnu.org/packages/theme-buffet-0.1.2.tar";
         sha256 = "1cfrrl41rlxdbybvxs8glkgmgkznwgpq70h58rkvwm6b5jfs8wv0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/theme-buffet.html";
         license = lib.licenses.free;
@@ -8836,7 +8422,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8848,10 +8433,7 @@
         url = "https://elpa.gnu.org/packages/timerfunctions-1.4.2.el";
         sha256 = "122q8nv08pz1mkgilvi9qfrs7rsnc5picr7jyz2jpnvpd9qw6jw5";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/timerfunctions.html";
         license = lib.licenses.free;
@@ -8882,7 +8464,6 @@
   tmr = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8894,7 +8475,7 @@
         url = "https://elpa.gnu.org/packages/tmr-0.4.0.tar";
         sha256 = "0vvsanjs6b9m3gxm84qr0ywwdj0378y5jkv1nzqdn980rfgfimsv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tmr.html";
         license = lib.licenses.free;
@@ -8904,7 +8485,6 @@
   tomelr = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       map,
@@ -8919,7 +8499,6 @@
         sha256 = "0r2f4dl10fl75ygvbmb4vkqixy24k0z2wpr431ljzp5m29bn74kh";
       };
       packageRequires = [
-        emacs
         map
         seq
       ];
@@ -8932,7 +8511,6 @@
   topspace = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8944,7 +8522,7 @@
         url = "https://elpa.gnu.org/packages/topspace-0.3.1.tar";
         sha256 = "0m8z2q1gdi0zfh1df5xb2v0sg1v5fysrl00fv2qqgnd61c2n0hhz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/topspace.html";
         license = lib.licenses.free;
@@ -8954,7 +8532,6 @@
   track-changes = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8966,7 +8543,7 @@
         url = "https://elpa.gnu.org/packages/track-changes-1.2.tar";
         sha256 = "0al6a1xjs6p2pn6z976pnmfqz2x5xcz99b5gkdzz90ywbn7018m4";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/track-changes.html";
         license = lib.licenses.free;
@@ -8976,19 +8553,18 @@
   tramp = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "tramp";
       ename = "tramp";
-      version = "2.7.1";
+      version = "2.7.1.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/tramp-2.7.1.tar";
-        sha256 = "128k591219ffwbk1cifki0xx94rg6b7crh7gmhaiqfa6jylqhcg8";
+        url = "https://elpa.gnu.org/packages/tramp-2.7.1.1.tar";
+        sha256 = "1b14gwgfwx9n01mvbpi8q8lr9n4ik8lm580b8dvcaz456pm7bxb8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tramp.html";
         license = lib.licenses.free;
@@ -8998,7 +8574,6 @@
   tramp-nspawn = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9010,7 +8585,7 @@
         url = "https://elpa.gnu.org/packages/tramp-nspawn-1.0.1.tar";
         sha256 = "0cy8l389s6pi135gxcygv1vna6k3gizqd33avf3wsdbnqdf2pjnc";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tramp-nspawn.html";
         license = lib.licenses.free;
@@ -9020,7 +8595,6 @@
   tramp-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9032,7 +8606,7 @@
         url = "https://elpa.gnu.org/packages/tramp-theme-0.2.tar";
         sha256 = "0dz8ndnmwc38g1gy30f3jcjqg5nzdi6721x921r4s5a8i1mx2kpm";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tramp-theme.html";
         license = lib.licenses.free;
@@ -9064,7 +8638,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -9072,14 +8645,13 @@
     elpaBuild {
       pname = "transient";
       ename = "transient";
-      version = "0.7.2";
+      version = "0.7.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/transient-0.7.2.tar";
-        sha256 = "0i68wpwxf729qxjxhafkp098wcmkqn06ka3hcqnlky2p1zl29hby";
+        url = "https://elpa.gnu.org/packages/transient-0.7.4.tar";
+        sha256 = "00fcrbdk7gxaa25n5j1g688mlislnyj6w4743870liavvg982z9w";
       };
       packageRequires = [
         compat
-        emacs
         seq
       ];
       meta = {
@@ -9091,7 +8663,6 @@
   transient-cycles = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9103,7 +8674,7 @@
         url = "https://elpa.gnu.org/packages/transient-cycles-1.0.tar";
         sha256 = "0s6cxagqxj4i3qf4kx8mdrihciz3v6ga7zw19jcv896rdhx75bx5";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/transient-cycles.html";
         license = lib.licenses.free;
@@ -9113,7 +8684,6 @@
   tree-inspector = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       treeview,
@@ -9126,10 +8696,7 @@
         url = "https://elpa.gnu.org/packages/tree-inspector-0.4.tar";
         sha256 = "0v59kp1didml9k245m1v0s0ahh2r79cc0hp5ika93iamrdxkxaiz";
       };
-      packageRequires = [
-        emacs
-        treeview
-      ];
+      packageRequires = [ treeview ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tree-inspector.html";
         license = lib.licenses.free;
@@ -9165,7 +8732,6 @@
   triples = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -9178,10 +8744,7 @@
         url = "https://elpa.gnu.org/packages/triples-0.3.5.tar";
         sha256 = "1wvmfw8yc7nh42f1skmpxqz5f57vkhg7x2cdngpq11lqbgvypj7m";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/triples.html";
         license = lib.licenses.free;
@@ -9191,7 +8754,6 @@
   typo = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9203,7 +8765,7 @@
         url = "https://elpa.gnu.org/packages/typo-1.0.1.tar";
         sha256 = "1w4m2admlgmx7d661l70rryyxbaahfvrvhxc1b9sq41nx88bmgn1";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/typo.html";
         license = lib.licenses.free;
@@ -9213,7 +8775,6 @@
   ulisp-repl = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9225,7 +8786,7 @@
         url = "https://elpa.gnu.org/packages/ulisp-repl-1.0.3.tar";
         sha256 = "1c23d66vydfp29px2dlvgl5xg91a0rh4w4b79q8ach533nfag3ia";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/ulisp-repl.html";
         license = lib.licenses.free;
@@ -9278,7 +8839,6 @@
   uniquify-files = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9290,7 +8850,7 @@
         url = "https://elpa.gnu.org/packages/uniquify-files-1.0.4.tar";
         sha256 = "0xw2l49xhdy5qgwja8bkiq2ibdppl45xzqlr17z92l1vfq4akpzp";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/uniquify-files.html";
         license = lib.licenses.free;
@@ -9301,7 +8861,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -9316,7 +8875,6 @@
       };
       packageRequires = [
         compat
-        emacs
         project
       ];
       meta = {
@@ -9377,7 +8935,6 @@
   url-scgi = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9389,7 +8946,7 @@
         url = "https://elpa.gnu.org/packages/url-scgi-0.9.tar";
         sha256 = "19lvr4d2y9rd5gibaavp7ghkxmdh5zad9ynarbi2w4rjgmz5y981";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/url-scgi.html";
         license = lib.licenses.free;
@@ -9400,7 +8957,6 @@
     {
       bind-key,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9412,10 +8968,7 @@
         url = "https://elpa.gnu.org/packages/use-package-2.4.5.tar";
         sha256 = "060bbrbmx3psv4jkn95zjyhbyfidip86sfi8975fhqcc0aagnwhp";
       };
-      packageRequires = [
-        bind-key
-        emacs
-      ];
+      packageRequires = [ bind-key ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/use-package.html";
         license = lib.licenses.free;
@@ -9426,7 +8979,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -9441,7 +8993,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         seq
       ];
       meta = {
@@ -9453,7 +9004,6 @@
   valign = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9465,7 +9015,7 @@
         url = "https://elpa.gnu.org/packages/valign-3.1.1.tar";
         sha256 = "16v2mmrih0ykk4z6qmy29gajjb3v83q978gzn3y6pg8y48b2wxpb";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/valign.html";
         license = lib.licenses.free;
@@ -9496,7 +9046,6 @@
   vc-got = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9508,7 +9057,7 @@
         url = "https://elpa.gnu.org/packages/vc-got-1.2.tar";
         sha256 = "04m1frrnla4zc8db728280r9fbk50bgjkk4k7dizb0hawghk4r3p";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/vc-got.html";
         license = lib.licenses.free;
@@ -9518,7 +9067,6 @@
   vc-hgcmd = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9530,7 +9078,7 @@
         url = "https://elpa.gnu.org/packages/vc-hgcmd-1.14.1.tar";
         sha256 = "0a8a4d9difrp2r6ac8micxn8ij96inba390324w087yxwqzkgk1g";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/vc-hgcmd.html";
         license = lib.licenses.free;
@@ -9540,7 +9088,6 @@
   vcard = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9552,7 +9099,7 @@
         url = "https://elpa.gnu.org/packages/vcard-0.2.2.tar";
         sha256 = "0r56y3q2gigm8rxifly50m5h1k948y987541cqd8w207wf1b56bh";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/vcard.html";
         license = lib.licenses.free;
@@ -9583,7 +9130,6 @@
   vdiff = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       hydra,
       lib,
@@ -9596,10 +9142,7 @@
         url = "https://elpa.gnu.org/packages/vdiff-0.2.4.tar";
         sha256 = "0crgb32dk0yzcgvjai0b67wcbcfppc3h0ppfqgdrim1nincbwc1m";
       };
-      packageRequires = [
-        emacs
-        hydra
-      ];
+      packageRequires = [ hydra ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/vdiff.html";
         license = lib.licenses.free;
@@ -9631,22 +9174,18 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "vertico";
       ename = "vertico";
-      version = "1.8";
+      version = "1.9";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/vertico-1.8.tar";
-        sha256 = "0k6sfla0183vyjf2yd9sycck9nxz0x659kygxgiaip3zq7f9zkg8";
+        url = "https://elpa.gnu.org/packages/vertico-1.9.tar";
+        sha256 = "12aiqxsar86xlmsfzvilza10wf184nwhg218bv6bip7v51ikh37y";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/vertico.html";
         license = lib.licenses.free;
@@ -9656,7 +9195,6 @@
   vertico-posframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       posframe,
@@ -9671,7 +9209,6 @@
         sha256 = "0ahn0b5v9xw6f1zvgv27c82kxdh4rx7n9dbp17rkkkg3dvvkdzxy";
       };
       packageRequires = [
-        emacs
         posframe
         vertico
       ];
@@ -9684,7 +9221,6 @@
   vigenere = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9696,7 +9232,7 @@
         url = "https://elpa.gnu.org/packages/vigenere-1.0.tar";
         sha256 = "1zlni6amznzi9w96kj7lnhfrr049crva2l8kwl5jsvyaj5fc6nq5";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/vigenere.html";
         license = lib.licenses.free;
@@ -9706,19 +9242,18 @@
   visual-filename-abbrev = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "visual-filename-abbrev";
       ename = "visual-filename-abbrev";
-      version = "1.2";
+      version = "1.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/visual-filename-abbrev-1.2.tar";
-        sha256 = "0vy4ar10wbdykzl47xnrfcwszjxyq2f1vhdbynfcmkcyrr40v4wm";
+        url = "https://elpa.gnu.org/packages/visual-filename-abbrev-1.3.tar";
+        sha256 = "0aly8lkiykcxq3yyyd3lwyc7fmjpcxjdgny0iw0mzl8nhshrqrs0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/visual-filename-abbrev.html";
         license = lib.licenses.free;
@@ -9770,7 +9305,6 @@
   vundo = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9782,7 +9316,7 @@
         url = "https://elpa.gnu.org/packages/vundo-2.3.0.tar";
         sha256 = "165y277fi0vp9301hy3pqgfnf160k29n8vri0zyq8a3vz3f8lqrl";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/vundo.html";
         license = lib.licenses.free;
@@ -9813,7 +9347,6 @@
   wconf = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9825,7 +9358,7 @@
         url = "https://elpa.gnu.org/packages/wconf-0.2.1.tar";
         sha256 = "1ci5ysn2w9hjzcsv698b6mh14qbrmvlzn4spaq4wzwl9p8672n08";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/wconf.html";
         license = lib.licenses.free;
@@ -9835,7 +9368,6 @@
   web-server = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9847,7 +9379,7 @@
         url = "https://elpa.gnu.org/packages/web-server-0.1.2.tar";
         sha256 = "0wikajm4pbffcy8clwwb5bnz67isqmcsbf9kca8rzx4svzi5j2gc";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/web-server.html";
         license = lib.licenses.free;
@@ -9857,7 +9389,6 @@
   webfeeder = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9869,7 +9400,7 @@
         url = "https://elpa.gnu.org/packages/webfeeder-1.1.2.tar";
         sha256 = "0418fpw2ra12n77560gh9j9ymv28d895bdhpr7x9xakvijjh705m";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/webfeeder.html";
         license = lib.licenses.free;
@@ -9901,19 +9432,18 @@
   which-key = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "which-key";
       ename = "which-key";
-      version = "3.6.0";
+      version = "3.6.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/which-key-3.6.0.tar";
-        sha256 = "1lf8q6sq0hnrspj6qy49i48az3js24ab4y0gksw4giiifiqlc5ba";
+        url = "https://elpa.gnu.org/packages/which-key-3.6.1.tar";
+        sha256 = "0p1vl7dnd7nsvzgsff19px9yzcw4w07qb5sb8g9r8a8slgvf3vqh";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/which-key.html";
         license = lib.licenses.free;
@@ -9923,7 +9453,6 @@
   window-commander = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9935,7 +9464,7 @@
         url = "https://elpa.gnu.org/packages/window-commander-3.0.2.tar";
         sha256 = "15345sgdmgz0vv9bk2cmffjp66i0msqj0xn2cxl7wny3bkfx8amv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/window-commander.html";
         license = lib.licenses.free;
@@ -9946,7 +9475,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9958,10 +9486,7 @@
         url = "https://elpa.gnu.org/packages/window-tool-bar-0.2.1.tar";
         sha256 = "06wf3kwc4sjd14ihagmahxjvk35skb28rh9yclpzbrvjqk0ss35v";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/window-tool-bar.html";
         license = lib.licenses.free;
@@ -9971,7 +9496,6 @@
   windower = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9983,7 +9507,7 @@
         url = "https://elpa.gnu.org/packages/windower-0.0.1.el";
         sha256 = "19xizbfbnzhhmhlqy20ir1a1y87bjwrq67bcawxy6nxpkwbizsv7";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/windower.html";
         license = lib.licenses.free;
@@ -10014,7 +9538,6 @@
   wisi = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -10027,10 +9550,7 @@
         url = "https://elpa.gnu.org/packages/wisi-4.3.2.tar";
         sha256 = "0qa6nig33igv4sqk3fxzrmx889pswq10smj9c9l3phz2acqx8q92";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/wisi.html";
         license = lib.licenses.free;
@@ -10040,7 +9560,6 @@
   wisitoken-grammar-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       mmm-mode,
@@ -10055,7 +9574,6 @@
         sha256 = "0i0vy751ycbfp8l8ynzj6iqgvc3scllwysdchpjv4lyj0m7m3s20";
       };
       packageRequires = [
-        emacs
         mmm-mode
         wisi
       ];
@@ -10095,10 +9613,10 @@
     elpaBuild {
       pname = "wrap-search";
       ename = "wrap-search";
-      version = "4.16.13";
+      version = "4.16.19";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/wrap-search-4.16.13.tar";
-        sha256 = "0h5wlvmxq1rcmkhmaan3118w5480xx1gblg73lsfhxnj2xkmhrbi";
+        url = "https://elpa.gnu.org/packages/wrap-search-4.16.19.tar";
+        sha256 = "1qrvn5cxvd5sl18hyn979f9kany5vnypbflkhzmxas5q0n2miyfw";
       };
       packageRequires = [ ];
       meta = {
@@ -10131,7 +9649,6 @@
   xeft = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10143,7 +9660,7 @@
         url = "https://elpa.gnu.org/packages/xeft-3.3.tar";
         sha256 = "00zkhqajkkf979ccbnz076dpav2v52q44li2m4m4c6p3z0c3y255";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/xeft.html";
         license = lib.licenses.free;
@@ -10154,7 +9671,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10166,10 +9682,7 @@
         url = "https://elpa.gnu.org/packages/xelb-0.20.tar";
         sha256 = "12ikrnvik1n1fdc6ixx53d0z84v269wi463380k0i5zb6q8ncwpk";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/xelb.html";
         license = lib.licenses.free;
@@ -10205,19 +9718,18 @@
   xr = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "xr";
       ename = "xr";
-      version = "1.25";
+      version = "2.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/xr-1.25.tar";
-        sha256 = "0jmhcrz6mj3fwm9acwv1jj6nlnqikprjgvglr3cgxysinqh6y3xi";
+        url = "https://elpa.gnu.org/packages/xr-2.0.tar";
+        sha256 = "1y5pcrph6v8q06mipv3l49qhw55yvvb1nnq0817bzm25k0s3z70v";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/xr.html";
         license = lib.licenses.free;
@@ -10227,7 +9739,6 @@
   xref = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10239,7 +9750,7 @@
         url = "https://elpa.gnu.org/packages/xref-1.7.0.tar";
         sha256 = "0jy49zrkqiqg9131k24y6nyjnq2am4dwwdrqmginrrwzvi3y9d24";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/xref.html";
         license = lib.licenses.free;
@@ -10249,7 +9760,6 @@
   xref-union = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10261,7 +9771,7 @@
         url = "https://elpa.gnu.org/packages/xref-union-0.2.0.tar";
         sha256 = "0ghhasqs0xq2i576fp97qx6x3h940kgyp76a49gj5cdmig8kyfi8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/xref-union.html";
         license = lib.licenses.free;
@@ -10272,7 +9782,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10284,10 +9793,7 @@
         url = "https://elpa.gnu.org/packages/yasnippet-0.14.1.tar";
         sha256 = "0xsq0i9xv9hib5a52rv5vywq1v6gr44gjsyfmqxwffmw1a25x25g";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/yasnippet.html";
         license = lib.licenses.free;
@@ -10362,7 +9868,6 @@
   zuul = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -10375,10 +9880,7 @@
         url = "https://elpa.gnu.org/packages/zuul-0.4.0.tar";
         sha256 = "1mj54hm4cqidrmbxyqdjfsc3qcmjhbl0wii79bydx637dvpfvqgf";
       };
-      packageRequires = [
-        emacs
-        project
-      ];
+      packageRequires = [ project ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/zuul.html";
         license = lib.licenses.free;
