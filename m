From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] elpa-devel-packages: updated 2024-08-20 (from overlay)
Date: Tue, 20 Aug 2024 15:23:53 +0000
Message-ID: <336085.patch.d2e6659b0ebd@nixpkgs.nixlore.dev>
In-Reply-To: <336085@nixpkgs.nixlore.dev>
References: <336085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336085/commits/d2e6659b0ebddcfc49513b7d0d2bc37f8d8b7a41
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/elpa-devel-generated.nix   | 2612 +++++++----------
 1 file changed, 1020 insertions(+), 1592 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
index acfafcacbef8..f01f841edbe5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
@@ -17,7 +17,7 @@
       };
       packageRequires = [ avy ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ace-window.html";
+        homepage = "https://elpa.gnu.org/devel/ace-window.html";
         license = lib.licenses.free;
       };
     }
@@ -38,7 +38,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ack.html";
+        homepage = "https://elpa.gnu.org/devel/ack.html";
         license = lib.licenses.free;
       };
     }
@@ -46,7 +46,6 @@
   activities = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       persist,
@@ -54,17 +53,14 @@
     elpaBuild {
       pname = "activities";
       ename = "activities";
-      version = "0.8pre0.20240709.193836";
+      version = "0.8pre0.20240727.5721";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/activities-0.8pre0.20240709.193836.tar";
-        sha256 = "1spvk9z1gc522nq36mhyvn86cq9j64chd3mkizj21j93wkd5i3gy";
+        url = "https://elpa.gnu.org/devel/activities-0.8pre0.20240727.5721.tar";
+        sha256 = "0f4p39vgi7fv3bh97267ys6rfy0ak0b4c15p57xfbybc47f8iwi1";
       };
-      packageRequires = [
-        emacs
-        persist
-      ];
+      packageRequires = [ persist ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/activities.html";
+        homepage = "https://elpa.gnu.org/devel/activities.html";
         license = lib.licenses.free;
       };
     }
@@ -72,7 +68,6 @@
   ada-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       gnat-compiler,
       lib,
@@ -88,13 +83,12 @@
         sha256 = "07kd6dj1dbds68qmi4dh4w3fc8l18jyxrfbz4lxb5v9c59hk8c46";
       };
       packageRequires = [
-        emacs
         gnat-compiler
         uniquify-files
         wisi
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ada-mode.html";
+        homepage = "https://elpa.gnu.org/devel/ada-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -115,7 +109,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ada-ref-man.html";
+        homepage = "https://elpa.gnu.org/devel/ada-ref-man.html";
         license = lib.licenses.free;
       };
     }
@@ -123,7 +117,6 @@
   adaptive-wrap = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -135,9 +128,9 @@
         url = "https://elpa.gnu.org/devel/adaptive-wrap-0.8.0.20240113.95028.tar";
         sha256 = "0dj20mmipnik62480cm11rnvsvbc3js2ql5r321kj20g87rz9l2a";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/adaptive-wrap.html";
+        homepage = "https://elpa.gnu.org/devel/adaptive-wrap.html";
         license = lib.licenses.free;
       };
     }
@@ -145,7 +138,6 @@
   adjust-parens = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -157,9 +149,9 @@
         url = "https://elpa.gnu.org/devel/adjust-parens-3.2.0.20240113.95404.tar";
         sha256 = "0l7s63dfpar2ddiydl43m6ipzc7qghv9k5hfcnj56aj6hs7ibcd2";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/adjust-parens.html";
+        homepage = "https://elpa.gnu.org/devel/adjust-parens.html";
         license = lib.licenses.free;
       };
     }
@@ -167,7 +159,6 @@
   advice-patch = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -179,9 +170,9 @@
         url = "https://elpa.gnu.org/devel/advice-patch-0.1.0.20201220.233221.tar";
         sha256 = "1bca9s6cxpsyvyl0fxqa59x68rpdj44kxcaxmaa0lsy10vgib542";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/advice-patch.html";
+        homepage = "https://elpa.gnu.org/devel/advice-patch.html";
         license = lib.licenses.free;
       };
     }
@@ -189,7 +180,6 @@
   aggressive-completion = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -201,9 +191,9 @@
         url = "https://elpa.gnu.org/devel/aggressive-completion-1.7.0.20220417.71805.tar";
         sha256 = "1nmh9as4m0xjvda1f0hda8s1wk1z973wlfxcfci768y45ffnjn0g";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/aggressive-completion.html";
+        homepage = "https://elpa.gnu.org/devel/aggressive-completion.html";
         license = lib.licenses.free;
       };
     }
@@ -211,7 +201,6 @@
   aggressive-indent = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -223,9 +212,9 @@
         url = "https://elpa.gnu.org/devel/aggressive-indent-1.10.0.0.20230112.100030.tar";
         sha256 = "0vp49nz5n82pcds2hxqz0fy5zcmvcrpfd1zgsm1cwyph7vvx7djj";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/aggressive-indent.html";
+        homepage = "https://elpa.gnu.org/devel/aggressive-indent.html";
         license = lib.licenses.free;
       };
     }
@@ -233,7 +222,6 @@
   agitate = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -245,9 +233,9 @@
         url = "https://elpa.gnu.org/devel/agitate-0.0.20240117.23316.tar";
         sha256 = "0md795hvmz15bb3vsji4p12g9lm8j34mj9wqq338dhn6zw91n5hi";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/agitate.html";
+        homepage = "https://elpa.gnu.org/devel/agitate.html";
         license = lib.licenses.free;
       };
     }
@@ -255,7 +243,6 @@
   ahungry-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -267,9 +254,9 @@
         url = "https://elpa.gnu.org/devel/ahungry-theme-1.10.0.0.20211231.115425.tar";
         sha256 = "0iddqqkv9i3d9yajhysl54av91i0gdngxqyn7vvapf1nz3pxzrvz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ahungry-theme.html";
+        homepage = "https://elpa.gnu.org/devel/ahungry-theme.html";
         license = lib.licenses.free;
       };
     }
@@ -277,7 +264,6 @@
   aircon-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -289,9 +275,9 @@
         url = "https://elpa.gnu.org/devel/aircon-theme-0.0.6.0.20240613.140459.tar";
         sha256 = "1npppgbs1dfixqpmdc0nfxx4vvnsvpy101q8lcf7h9i8br63mlqy";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/aircon-theme.html";
+        homepage = "https://elpa.gnu.org/devel/aircon-theme.html";
         license = lib.licenses.free;
       };
     }
@@ -299,7 +285,6 @@
   all = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -311,9 +296,9 @@
         url = "https://elpa.gnu.org/devel/all-1.1.0.20240405.133638.tar";
         sha256 = "0cybsyr7ksgslwdfnrz8cpymk34f9gz75ahz368rhg926qlxy95j";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/all.html";
+        homepage = "https://elpa.gnu.org/devel/all.html";
         license = lib.licenses.free;
       };
     }
@@ -321,7 +306,6 @@
   altcaps = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -333,9 +317,9 @@
         url = "https://elpa.gnu.org/devel/altcaps-1.2.0.0.20240117.23410.tar";
         sha256 = "0ylsxw86h2d8b407rmai174yw4hq4jjcpviz7hq2aj0amvk7p5ml";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/altcaps.html";
+        homepage = "https://elpa.gnu.org/devel/altcaps.html";
         license = lib.licenses.free;
       };
     }
@@ -343,7 +327,6 @@
   ampc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -355,9 +338,9 @@
         url = "https://elpa.gnu.org/devel/ampc-0.2.0.20240220.181558.tar";
         sha256 = "139gqhijy92qnprk25av550zd7165ilsnnmdx4v0v0fnwgxnya7h";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ampc.html";
+        homepage = "https://elpa.gnu.org/devel/ampc.html";
         license = lib.licenses.free;
       };
     }
@@ -379,7 +362,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/arbitools.html";
+        homepage = "https://elpa.gnu.org/devel/arbitools.html";
         license = lib.licenses.free;
       };
     }
@@ -400,7 +383,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ascii-art-to-unicode.html";
+        homepage = "https://elpa.gnu.org/devel/ascii-art-to-unicode.html";
         license = lib.licenses.free;
       };
     }
@@ -408,7 +391,6 @@
   assess = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       m-buffer,
@@ -421,12 +403,9 @@
         url = "https://elpa.gnu.org/devel/assess-0.7.0.20240303.95456.tar";
         sha256 = "0yqiqlgnhqvqc4w9s05csk2h2iwyv1m32wb121v6famfqaicgl12";
       };
-      packageRequires = [
-        emacs
-        m-buffer
-      ];
+      packageRequires = [ m-buffer ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/assess.html";
+        homepage = "https://elpa.gnu.org/devel/assess.html";
         license = lib.licenses.free;
       };
     }
@@ -434,21 +413,20 @@
   async = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "async";
       ename = "async";
-      version = "1.9.8.0.20240712.45742";
+      version = "1.9.8.0.20240811.143437";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/async-1.9.8.0.20240712.45742.tar";
-        sha256 = "0a4zbpb58mdcmfq7vfwbsqhcfghxx8c3fkvwsrlg5a3gdcjv4ymv";
+        url = "https://elpa.gnu.org/devel/async-1.9.8.0.20240811.143437.tar";
+        sha256 = "0fybzmnw8gyz2c1zw1qbgk5j5sllgxnjjzj3jw5lqqa211ppy700";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/async.html";
+        homepage = "https://elpa.gnu.org/devel/async.html";
         license = lib.licenses.free;
       };
     }
@@ -456,21 +434,20 @@
   auctex = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "auctex";
       ename = "auctex";
-      version = "14.0.6.0.20240630.205810";
+      version = "14.0.6.0.20240819.102544";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/auctex-14.0.6.0.20240630.205810.tar";
-        sha256 = "0d1pkrqghyz2fqf7qs1yxnibjq0c7a0633j4kq7aqahcb9izpzj1";
+        url = "https://elpa.gnu.org/devel/auctex-14.0.6.0.20240819.102544.tar";
+        sha256 = "1ca4h7d3shaykzay0cv48sfwkykjwc717557f1syy42xgnq1ghhd";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/auctex.html";
+        homepage = "https://elpa.gnu.org/devel/auctex.html";
         license = lib.licenses.free;
       };
     }
@@ -479,7 +456,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -491,12 +467,9 @@
         url = "https://elpa.gnu.org/devel/auctex-cont-latexmk-0.2.0.20240625.221402.tar";
         sha256 = "1yxc34q68cnri7k9m2gdnhhwyqz0gs1ip2r956fbxv65s0s7nbab";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/auctex-cont-latexmk.html";
+        homepage = "https://elpa.gnu.org/devel/auctex-cont-latexmk.html";
         license = lib.licenses.free;
       };
     }
@@ -505,7 +478,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -517,12 +489,9 @@
         url = "https://elpa.gnu.org/devel/auctex-label-numbers-0.2.0.20240617.174703.tar";
         sha256 = "14zj8wgk1vs96z5sba4m3m0zhl02zr3mbapgpypf9ff4c28v8g1b";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/auctex-label-numbers.html";
+        homepage = "https://elpa.gnu.org/devel/auctex-label-numbers.html";
         license = lib.licenses.free;
       };
     }
@@ -543,7 +512,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/aumix-mode.html";
+        homepage = "https://elpa.gnu.org/devel/aumix-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -564,7 +533,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/auto-correct.html";
+        homepage = "https://elpa.gnu.org/devel/auto-correct.html";
         license = lib.licenses.free;
       };
     }
@@ -585,7 +554,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/auto-header.html";
+        homepage = "https://elpa.gnu.org/devel/auto-header.html";
         license = lib.licenses.free;
       };
     }
@@ -607,7 +576,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/auto-overlays.html";
+        homepage = "https://elpa.gnu.org/devel/auto-overlays.html";
         license = lib.licenses.free;
       };
     }
@@ -615,7 +584,6 @@
   autocrypt = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -627,9 +595,9 @@
         url = "https://elpa.gnu.org/devel/autocrypt-0.4.2.0.20240410.70023.tar";
         sha256 = "13g6422lcv8bjwcfrkxmw7fi5by1liz2ni6zxf10pr3qcpv6046n";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/autocrypt.html";
+        homepage = "https://elpa.gnu.org/devel/autocrypt.html";
         license = lib.licenses.free;
       };
     }
@@ -638,7 +606,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -650,12 +617,9 @@
         url = "https://elpa.gnu.org/devel/avy-0.5.0.0.20230424.65712.tar";
         sha256 = "1z7d59fif97j12jx9vmk2p91sr01d53gp57gjvqdcdr2lqvdsaz8";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/avy.html";
+        homepage = "https://elpa.gnu.org/devel/avy.html";
         license = lib.licenses.free;
       };
     }
@@ -664,7 +628,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -676,12 +639,9 @@
         url = "https://elpa.gnu.org/devel/bbdb-3.2.2.4.0.20231023.5901.tar";
         sha256 = "16m5irp1y9crv13l2qncafys4fscwq2d28ig8hnx4g5bag9bi7j4";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/bbdb.html";
+        homepage = "https://elpa.gnu.org/devel/bbdb.html";
         license = lib.licenses.free;
       };
     }
@@ -689,7 +649,6 @@
   beacon = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -701,9 +660,9 @@
         url = "https://elpa.gnu.org/devel/beacon-1.3.4.0.20220729.220057.tar";
         sha256 = "1dpd3j2aip3zi3ivbszsgrifw43bryx01df868hmrxm1s0vvjhh6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/beacon.html";
+        homepage = "https://elpa.gnu.org/devel/beacon.html";
         license = lib.licenses.free;
       };
     }
@@ -711,21 +670,20 @@
   beframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "beframe";
       ename = "beframe";
-      version = "1.1.1.0.20240522.34215";
+      version = "1.1.1.0.20240815.175555";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/beframe-1.1.1.0.20240522.34215.tar";
-        sha256 = "1ws11ynbcgi37sbh6p3nilq9ca26694qzqvd1h4dk0lb815b66l4";
+        url = "https://elpa.gnu.org/devel/beframe-1.1.1.0.20240815.175555.tar";
+        sha256 = "1rzc4r9dfp0wnjlc1j662avpip1m8s00amv9sdshpbkz142c7paq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/beframe.html";
+        homepage = "https://elpa.gnu.org/devel/beframe.html";
         license = lib.licenses.free;
       };
     }
@@ -746,7 +704,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/bicep-ts-mode.html";
+        homepage = "https://elpa.gnu.org/devel/bicep-ts-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -754,7 +712,6 @@
   bind-key = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -766,9 +723,9 @@
         url = "https://elpa.gnu.org/devel/bind-key-2.4.1.0.20240321.194020.tar";
         sha256 = "02v2pc830b9vp0rmdxwcxjj36y5x2p8sy381h3c8hsi61pwyqy93";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/bind-key.html";
+        homepage = "https://elpa.gnu.org/devel/bind-key.html";
         license = lib.licenses.free;
       };
     }
@@ -776,7 +733,6 @@
   blist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ilist,
       lib,
@@ -784,17 +740,14 @@
     elpaBuild {
       pname = "blist";
       ename = "blist";
-      version = "0.3.0.20231213.61103";
+      version = "0.4.0.20240807.40202";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/blist-0.3.0.20231213.61103.tar";
-        sha256 = "01pqf794syngh6v4bym3qzg2rh2gp3z9h6hvpw74nadimfg5pz61";
+        url = "https://elpa.gnu.org/devel/blist-0.4.0.20240807.40202.tar";
+        sha256 = "1y1sfyvxca5g2rsh579lly1drr9qs1czb1z692fysir7l48p3y3w";
       };
-      packageRequires = [
-        emacs
-        ilist
-      ];
+      packageRequires = [ ilist ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/blist.html";
+        homepage = "https://elpa.gnu.org/devel/blist.html";
         license = lib.licenses.free;
       };
     }
@@ -803,7 +756,6 @@
     {
       dash,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -815,12 +767,9 @@
         url = "https://elpa.gnu.org/devel/bluetooth-0.3.1.0.20230119.122638.tar";
         sha256 = "1s5vfprs06xf400p01qiwxbcy0y05pbgmp731c8z3zyk5ai4s88g";
       };
-      packageRequires = [
-        dash
-        emacs
-      ];
+      packageRequires = [ dash ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/bluetooth.html";
+        homepage = "https://elpa.gnu.org/devel/bluetooth.html";
         license = lib.licenses.free;
       };
     }
@@ -829,7 +778,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -841,12 +789,9 @@
         url = "https://elpa.gnu.org/devel/bnf-mode-0.4.5.0.20221205.150230.tar";
         sha256 = "0ljzk39ck12hyshm32vbwjx1a87dw7v9v3wmf01cyc7k2i5d8rip";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/bnf-mode.html";
+        homepage = "https://elpa.gnu.org/devel/bnf-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -854,7 +799,6 @@
   boxy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -866,9 +810,9 @@
         url = "https://elpa.gnu.org/devel/boxy-1.1.4.0.20240505.204058.tar";
         sha256 = "18sgxarymy65vjzb94jjd0npxfd7920xlw49py5lc2y8d508p3rf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/boxy.html";
+        homepage = "https://elpa.gnu.org/devel/boxy.html";
         license = lib.licenses.free;
       };
     }
@@ -877,7 +821,6 @@
     {
       boxy,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -892,11 +835,10 @@
       };
       packageRequires = [
         boxy
-        emacs
         org
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/boxy-headings.html";
+        homepage = "https://elpa.gnu.org/devel/boxy-headings.html";
         license = lib.licenses.free;
       };
     }
@@ -904,7 +846,6 @@
   breadcrumb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -917,12 +858,9 @@
         url = "https://elpa.gnu.org/devel/breadcrumb-1.0.1.0.20231126.221621.tar";
         sha256 = "11qx345ggpm78dcvlrnji50b50wh3cv3i0ihxwxsw55n86kv9x0k";
       };
-      packageRequires = [
-        emacs
-        project
-      ];
+      packageRequires = [ project ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/breadcrumb.html";
+        homepage = "https://elpa.gnu.org/devel/breadcrumb.html";
         license = lib.licenses.free;
       };
     }
@@ -948,7 +886,7 @@
         nadvice
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/brief.html";
+        homepage = "https://elpa.gnu.org/devel/brief.html";
         license = lib.licenses.free;
       };
     }
@@ -957,7 +895,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -969,12 +906,9 @@
         url = "https://elpa.gnu.org/devel/buffer-env-0.6.0.20240323.72724.tar";
         sha256 = "061cbq2pb5wg3jap3l9lbm1axb700aqar9s8vx2zys0hl65klw51";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/buffer-env.html";
+        homepage = "https://elpa.gnu.org/devel/buffer-env.html";
         license = lib.licenses.free;
       };
     }
@@ -983,7 +917,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -995,12 +928,9 @@
         url = "https://elpa.gnu.org/devel/buffer-expose-0.4.3.0.20190429.135558.tar";
         sha256 = "0f3a064i4a1ylb1ibqmz302h24kymir3zj1d225b7v6r89nam216";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/buffer-expose.html";
+        homepage = "https://elpa.gnu.org/devel/buffer-expose.html";
         license = lib.licenses.free;
       };
     }
@@ -1008,7 +938,6 @@
   bufferlo = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1020,9 +949,9 @@
         url = "https://elpa.gnu.org/devel/bufferlo-0.8.0.20240621.221659.tar";
         sha256 = "14nmd2c3d6vdbr5jj8mdyg0r1i4gvhjxq6y37xy3mj4lf96v1yjp";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/bufferlo.html";
+        homepage = "https://elpa.gnu.org/devel/bufferlo.html";
         license = lib.licenses.free;
       };
     }
@@ -1048,7 +977,7 @@
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/bug-hunter.html";
+        homepage = "https://elpa.gnu.org/devel/bug-hunter.html";
         license = lib.licenses.free;
       };
     }
@@ -1056,7 +985,6 @@
   buildbot = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1068,9 +996,9 @@
         url = "https://elpa.gnu.org/devel/buildbot-0.0.1.0.20230726.134747.tar";
         sha256 = "1z27pfx3h1fad9wiazrkqgfdc1h06g2rlb3cq1zk83hilg64nnjd";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/buildbot.html";
+        homepage = "https://elpa.gnu.org/devel/buildbot.html";
         license = lib.licenses.free;
       };
     }
@@ -1079,7 +1007,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1091,12 +1018,9 @@
         url = "https://elpa.gnu.org/devel/calibre-1.4.1.0.20240208.85735.tar";
         sha256 = "1rbmck8bc28c2rf321606w748nqc5klly6yrm3r8zyviggwd1v2c";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/calibre.html";
+        homepage = "https://elpa.gnu.org/devel/calibre.html";
         license = lib.licenses.free;
       };
     }
@@ -1105,24 +1029,20 @@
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
-      version = "1.5.0.20240710.192144";
+      version = "1.6.0.20240818.141447";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/cape-1.5.0.20240710.192144.tar";
-        sha256 = "0kg9qv8qkcs2v3x1dkyg3j1zxqql000bhbdh7awfk42dfq181lcj";
+        url = "https://elpa.gnu.org/devel/cape-1.6.0.20240818.141447.tar";
+        sha256 = "0gs6xqmv3qv6b1d373n42g6qhb5v4g5x0g6ra2z58bjggz1qz30h";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cape.html";
+        homepage = "https://elpa.gnu.org/devel/cape.html";
         license = lib.licenses.free;
       };
     }
@@ -1130,7 +1050,6 @@
   capf-autosuggest = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1142,9 +1061,9 @@
         url = "https://elpa.gnu.org/devel/capf-autosuggest-0.3.0.20211123.104430.tar";
         sha256 = "0f16csl2ky8kys3wcv41zqh1l9976gc009pjy21kp6ck0pm0m3kg";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/capf-autosuggest.html";
+        homepage = "https://elpa.gnu.org/devel/capf-autosuggest.html";
         license = lib.licenses.free;
       };
     }
@@ -1165,7 +1084,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/caps-lock.html";
+        homepage = "https://elpa.gnu.org/devel/caps-lock.html";
         license = lib.licenses.free;
       };
     }
@@ -1186,7 +1105,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/captain.html";
+        homepage = "https://elpa.gnu.org/devel/captain.html";
         license = lib.licenses.free;
       };
     }
@@ -1208,7 +1127,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/chess.html";
+        homepage = "https://elpa.gnu.org/devel/chess.html";
         license = lib.licenses.free;
       };
     }
@@ -1229,7 +1148,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cl-generic.html";
+        homepage = "https://elpa.gnu.org/devel/cl-generic.html";
         license = lib.licenses.free;
       };
     }
@@ -1250,7 +1169,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cl-lib.html";
+        homepage = "https://elpa.gnu.org/devel/cl-lib.html";
         license = lib.licenses.free;
       };
     }
@@ -1258,7 +1177,6 @@
   clipboard-collector = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1270,9 +1188,9 @@
         url = "https://elpa.gnu.org/devel/clipboard-collector-0.3.0.20190215.154741.tar";
         sha256 = "03y1wivagbsl4f2qgmxcy43pbpvpxhd1d57ihpdvsl2illb6bwlq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/clipboard-collector.html";
+        homepage = "https://elpa.gnu.org/devel/clipboard-collector.html";
         license = lib.licenses.free;
       };
     }
@@ -1294,7 +1212,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cobol-mode.html";
+        homepage = "https://elpa.gnu.org/devel/cobol-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -1302,21 +1220,20 @@
   code-cells = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "code-cells";
       ename = "code-cells";
-      version = "0.4.0.20231119.213845";
+      version = "0.4.0.20240809.93222";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/code-cells-0.4.0.20231119.213845.tar";
-        sha256 = "1i66d234fb9g4aqnpzjz9dn6hs37bq5l1vrk076hib1rb1vm36ir";
+        url = "https://elpa.gnu.org/devel/code-cells-0.4.0.20240809.93222.tar";
+        sha256 = "19mibw99y13fmbngbg1x1zv02j50pcbrifl62slrx4aj3v796839";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/code-cells.html";
+        homepage = "https://elpa.gnu.org/devel/code-cells.html";
         license = lib.licenses.free;
       };
     }
@@ -1325,7 +1242,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1337,12 +1253,9 @@
         url = "https://elpa.gnu.org/devel/colorful-mode-1.0.4.0.20240712.155246.tar";
         sha256 = "1n2b5av3k8kwx6f5x0ziq7virv7n2d9npw11s934qzq3qfk2m8i3";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/colorful-mode.html";
+        homepage = "https://elpa.gnu.org/devel/colorful-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -1350,21 +1263,20 @@
   comint-mime = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "comint-mime";
       ename = "comint-mime";
-      version = "0.4.0.20240426.193136";
+      version = "0.4.0.20240810.184048";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/comint-mime-0.4.0.20240426.193136.tar";
-        sha256 = "1znk6anr6yxb9jfh3z7702msl011k54z37vbixbdk2bvd7hihcx3";
+        url = "https://elpa.gnu.org/devel/comint-mime-0.4.0.20240810.184048.tar";
+        sha256 = "0gaz8f730d6z8y1f8yckklgimm85c7qm96ascdj8yw0mh483xcg6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/comint-mime.html";
+        homepage = "https://elpa.gnu.org/devel/comint-mime.html";
         license = lib.licenses.free;
       };
     }
@@ -1385,7 +1297,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/compact-docstrings.html";
+        homepage = "https://elpa.gnu.org/devel/compact-docstrings.html";
         license = lib.licenses.free;
       };
     }
@@ -1393,21 +1305,20 @@
   company = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "company";
       ename = "company";
-      version = "0.10.2.0.20240713.30311";
+      version = "0.10.2.0.20240729.84605";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/company-0.10.2.0.20240713.30311.tar";
-        sha256 = "166sgcwvwysvnlwm91bz2c4k85y846qflpg80ywyhnjklskldjh9";
+        url = "https://elpa.gnu.org/devel/company-0.10.2.0.20240729.84605.tar";
+        sha256 = "09r7jjz0hqks08syxg889d1qbwwla6kwp29n5h660np4ymx38gbq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/company.html";
+        homepage = "https://elpa.gnu.org/devel/company.html";
         license = lib.licenses.free;
       };
     }
@@ -1433,7 +1344,7 @@
         ebdb
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/company-ebdb.html";
+        homepage = "https://elpa.gnu.org/devel/company-ebdb.html";
         license = lib.licenses.free;
       };
     }
@@ -1459,7 +1370,7 @@
         math-symbol-lists
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/company-math.html";
+        homepage = "https://elpa.gnu.org/devel/company-math.html";
         license = lib.licenses.free;
       };
     }
@@ -1468,7 +1379,6 @@
     {
       company,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1480,12 +1390,9 @@
         url = "https://elpa.gnu.org/devel/company-statistics-0.2.3.0.20170210.193350.tar";
         sha256 = "0fwvaadfr5jlx3021kfjbij9692c2v3l600v2rwqijc563phdfg3";
       };
-      packageRequires = [
-        company
-        emacs
-      ];
+      packageRequires = [ company ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/company-statistics.html";
+        homepage = "https://elpa.gnu.org/devel/company-statistics.html";
         license = lib.licenses.free;
       };
     }
@@ -1493,7 +1400,6 @@
   compat = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -1501,17 +1407,14 @@
     elpaBuild {
       pname = "compat";
       ename = "compat";
-      version = "30.0.0.0.0.20240708.182228";
+      version = "30.0.0.0.0.20240803.181300";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/compat-30.0.0.0.0.20240708.182228.tar";
-        sha256 = "0qgr35606hqz5x6161lwq8zv15z08pm1xbfv32qgzpszmyj8855d";
+        url = "https://elpa.gnu.org/devel/compat-30.0.0.0.0.20240803.181300.tar";
+        sha256 = "15an93nh3l0njb9vl1bmg59r8z7mcp3zpjp27vwg0rmvldqg72r3";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/compat.html";
+        homepage = "https://elpa.gnu.org/devel/compat.html";
         license = lib.licenses.free;
       };
     }
@@ -1520,24 +1423,20 @@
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
-      version = "1.7.0.20240710.202854";
+      version = "1.8.0.20240818.112757";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/consult-1.7.0.20240710.202854.tar";
-        sha256 = "0l4w88530qh65m5wkh8i5z2sv3zfm1jylr3885s550ix0dq45503";
+        url = "https://elpa.gnu.org/devel/consult-1.8.0.20240818.112757.tar";
+        sha256 = "1f5likm0mv41by193dc714lvcjz9604k31pswr2nnfknia164x5k";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/consult.html";
+        homepage = "https://elpa.gnu.org/devel/consult.html";
         license = lib.licenses.free;
       };
     }
@@ -1547,7 +1446,6 @@
       consult,
       denote,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1562,10 +1460,9 @@
       packageRequires = [
         consult
         denote
-        emacs
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/consult-denote.html";
+        homepage = "https://elpa.gnu.org/devel/consult-denote.html";
         license = lib.licenses.free;
       };
     }
@@ -1573,7 +1470,6 @@
   consult-hoogle = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       haskell-mode,
       lib,
@@ -1586,12 +1482,9 @@
         url = "https://elpa.gnu.org/devel/consult-hoogle-0.2.1.0.20240427.131842.tar";
         sha256 = "05rx4kw9w51cbgx8nm1jbi2yv7p70w1yv9np8gmpj7z65gbw7v0m";
       };
-      packageRequires = [
-        emacs
-        haskell-mode
-      ];
+      packageRequires = [ haskell-mode ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/consult-hoogle.html";
+        homepage = "https://elpa.gnu.org/devel/consult-hoogle.html";
         license = lib.licenses.free;
       };
     }
@@ -1600,7 +1493,6 @@
     {
       consult,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1612,12 +1504,9 @@
         url = "https://elpa.gnu.org/devel/consult-recoll-0.8.1.0.20231211.122134.tar";
         sha256 = "1hpgcqbnvqcd6vzhxqi4axihjyp764hvbggk1skviys2apywk4s1";
       };
-      packageRequires = [
-        consult
-        emacs
-      ];
+      packageRequires = [ consult ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/consult-recoll.html";
+        homepage = "https://elpa.gnu.org/devel/consult-recoll.html";
         license = lib.licenses.free;
       };
     }
@@ -1625,7 +1514,6 @@
   context-coloring = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1637,9 +1525,9 @@
         url = "https://elpa.gnu.org/devel/context-coloring-8.1.0.0.20240331.133753.tar";
         sha256 = "1m8c7vccdb868n777rqi8mhjwfbm25q7hbx7x6y145mxmnqr1vgn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/context-coloring.html";
+        homepage = "https://elpa.gnu.org/devel/context-coloring.html";
         license = lib.licenses.free;
       };
     }
@@ -1648,24 +1536,20 @@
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
-      version = "1.4.0.20240711.184800";
+      version = "1.5.0.20240818.102943";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/corfu-1.4.0.20240711.184800.tar";
-        sha256 = "0fvpsblz8750vlnv4mbwh0zz90xn35svbii2hyz2ngzb0yjrygch";
+        url = "https://elpa.gnu.org/devel/corfu-1.5.0.20240818.102943.tar";
+        sha256 = "0arfkrnls7gj6z1k764p6vgfmb915fa61hwbflfgsnhms3x0vpmv";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/corfu.html";
+        homepage = "https://elpa.gnu.org/devel/corfu.html";
         license = lib.licenses.free;
       };
     }
@@ -1674,7 +1558,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1686,12 +1569,9 @@
         url = "https://elpa.gnu.org/devel/coterm-1.6.0.20221015.160420.tar";
         sha256 = "1633q3vrqhjfv4ipirirgkpmal5j1rfh6jxkq3sm3qwlg8lgak4s";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/coterm.html";
+        homepage = "https://elpa.gnu.org/devel/coterm.html";
         license = lib.licenses.free;
       };
     }
@@ -1699,7 +1579,6 @@
   counsel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -1714,12 +1593,11 @@
         sha256 = "1xpvkyljahcjf84f4b40ivax1i06vyyyhlj3v7x0g90qjl6ba2cr";
       };
       packageRequires = [
-        emacs
         ivy
         swiper
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/counsel.html";
+        homepage = "https://elpa.gnu.org/devel/counsel.html";
         license = lib.licenses.free;
       };
     }
@@ -1727,7 +1605,6 @@
   cpio-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1739,9 +1616,9 @@
         url = "https://elpa.gnu.org/devel/cpio-mode-0.17.0.20211211.193556.tar";
         sha256 = "0z9dkdz1s1b7gfd0fgfxjdvbjlwwqwa6q4jjf8kkvvkgwwvqv3yq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cpio-mode.html";
+        homepage = "https://elpa.gnu.org/devel/cpio-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -1762,7 +1639,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cpupower.html";
+        homepage = "https://elpa.gnu.org/devel/cpupower.html";
         license = lib.licenses.free;
       };
     }
@@ -1783,7 +1660,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/crdt.html";
+        homepage = "https://elpa.gnu.org/devel/crdt.html";
         license = lib.licenses.free;
       };
     }
@@ -1804,7 +1681,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/crisp.html";
+        homepage = "https://elpa.gnu.org/devel/crisp.html";
         license = lib.licenses.free;
       };
     }
@@ -1812,7 +1689,6 @@
   csharp-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1824,9 +1700,9 @@
         url = "https://elpa.gnu.org/devel/csharp-mode-2.0.0.0.20221205.181941.tar";
         sha256 = "1cmc6b7pwjalzipc2clis2si7d03r0glpgxj7qpvfdp26y1cjabv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/csharp-mode.html";
+        homepage = "https://elpa.gnu.org/devel/csharp-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -1835,24 +1711,41 @@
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
-      version = "1.25.0.20240529.65338";
+      version = "1.27.0.20240816.74202";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/csv-mode-1.25.0.20240529.65338.tar";
-        sha256 = "0rr4gz38y1gyzg8mwyl62macjq31rs6fvx3pngamyq1y3ghpivsb";
+        url = "https://elpa.gnu.org/devel/csv-mode-1.27.0.20240816.74202.tar";
+        sha256 = "1j6iqjp9k14i3d9n9dnk3m4wpixkflq8dlr6mapbgvd2kksmgigp";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/csv-mode.html";
+        homepage = "https://elpa.gnu.org/devel/csv-mode.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
+  cursor-undo = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "cursor-undo";
+      ename = "cursor-undo";
+      version = "1.1.5.0.20240818.152228";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/devel/cursor-undo-1.1.5.0.20240818.152228.tar";
+        sha256 = "0hz6na9izpzbf50sq0bsy0q265g66ic67kc9zzhw0hqsfpym6b7f";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/devel/cursor-undo.html";
         license = lib.licenses.free;
       };
     }
@@ -1860,7 +1753,6 @@
   cursory = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1872,9 +1764,9 @@
         url = "https://elpa.gnu.org/devel/cursory-1.0.1.0.20240425.35714.tar";
         sha256 = "0bm381nbrnh4j0pq1a53whsbs0mjvznr9mp0ymhxw8w935cvbl72";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cursory.html";
+        homepage = "https://elpa.gnu.org/devel/cursory.html";
         license = lib.licenses.free;
       };
     }
@@ -1895,7 +1787,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/cycle-quotes.html";
+        homepage = "https://elpa.gnu.org/devel/cycle-quotes.html";
         license = lib.licenses.free;
       };
     }
@@ -1903,7 +1795,6 @@
   dape = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       jsonrpc,
       lib,
@@ -1911,17 +1802,14 @@
     elpaBuild {
       pname = "dape";
       ename = "dape";
-      version = "0.13.0.0.20240711.211516";
+      version = "0.14.0.0.20240818.195258";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/dape-0.13.0.0.20240711.211516.tar";
-        sha256 = "13wzg3z8pfd0gydld2np2bih7bpmpvm98m6z5cwmc2bfh20p8xpa";
+        url = "https://elpa.gnu.org/devel/dape-0.14.0.0.20240818.195258.tar";
+        sha256 = "0bl8a05vrf7z7pc5gj947cir7cg3rzzljn2ck11l5801w5zq5yr5";
       };
-      packageRequires = [
-        emacs
-        jsonrpc
-      ];
+      packageRequires = [ jsonrpc ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dape.html";
+        homepage = "https://elpa.gnu.org/devel/dape.html";
         license = lib.licenses.free;
       };
     }
@@ -1943,7 +1831,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/darkroom.html";
+        homepage = "https://elpa.gnu.org/devel/darkroom.html";
         license = lib.licenses.free;
       };
     }
@@ -1951,7 +1839,6 @@
   dash = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -1963,9 +1850,9 @@
         url = "https://elpa.gnu.org/devel/dash-2.19.1.0.20240510.132708.tar";
         sha256 = "1m16w781gzsjim087jj8n42kn1lrvkplsigbsx0l7fd6hqagyl2k";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dash.html";
+        homepage = "https://elpa.gnu.org/devel/dash.html";
         license = lib.licenses.free;
       };
     }
@@ -1987,7 +1874,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dbus-codegen.html";
+        homepage = "https://elpa.gnu.org/devel/dbus-codegen.html";
         license = lib.licenses.free;
       };
     }
@@ -1995,7 +1882,6 @@
   debbugs = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       soap-client,
@@ -2003,17 +1889,14 @@
     elpaBuild {
       pname = "debbugs";
       ename = "debbugs";
-      version = "0.40.0.20240318.175047";
+      version = "0.40.0.20240812.95045";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/debbugs-0.40.0.20240318.175047.tar";
-        sha256 = "02kb6klsixyxn4a65mgr9m8n1cx68n7zqyym8m14381k0mi8pq0h";
+        url = "https://elpa.gnu.org/devel/debbugs-0.40.0.20240812.95045.tar";
+        sha256 = "0lylhjg1a6iwb7w08xnblv9890c3din8w7hgja8bf4qq8j6w8xwq";
       };
-      packageRequires = [
-        emacs
-        soap-client
-      ];
+      packageRequires = [ soap-client ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/debbugs.html";
+        homepage = "https://elpa.gnu.org/devel/debbugs.html";
         license = lib.licenses.free;
       };
     }
@@ -2039,7 +1922,7 @@
         nadvice
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/delight.html";
+        homepage = "https://elpa.gnu.org/devel/delight.html";
         license = lib.licenses.free;
       };
     }
@@ -2047,21 +1930,20 @@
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
-      version = "3.0.6.0.20240712.154245";
+      version = "3.0.8.0.20240804.85702";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-3.0.6.0.20240712.154245.tar";
-        sha256 = "134s5mgkrsi65skvhqic89ch9806ln6s9glhh8dz552yb46pwbdd";
+        url = "https://elpa.gnu.org/devel/denote-3.0.8.0.20240804.85702.tar";
+        sha256 = "01kvkcdl60xdfrdxj02llbdxnp5dbkkmyabw9188hd58kvvxkwdn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/denote.html";
+        homepage = "https://elpa.gnu.org/devel/denote.html";
         license = lib.licenses.free;
       };
     }
@@ -2070,24 +1952,20 @@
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
-      version = "1.2.0.0.20240712.110155";
+      version = "1.3.0.0.20240813.204446";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-menu-1.2.0.0.20240712.110155.tar";
-        sha256 = "182dbr5hay13nca52qyymmrsmfcwd62ncayjh76ii0jn3khbcqzf";
+        url = "https://elpa.gnu.org/devel/denote-menu-1.3.0.0.20240813.204446.tar";
+        sha256 = "0ifs4f1x9cgz324cj57f86qifwx0pnzvq12ma0b55s3din0xsvcc";
       };
-      packageRequires = [
-        denote
-        emacs
-      ];
+      packageRequires = [ denote ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/denote-menu.html";
+        homepage = "https://elpa.gnu.org/devel/denote-menu.html";
         license = lib.licenses.free;
       };
     }
@@ -2095,7 +1973,6 @@
   detached = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2107,9 +1984,9 @@
         url = "https://elpa.gnu.org/devel/detached-0.10.1.0.20221129.143049.tar";
         sha256 = "0fidhqf1m599v939hv3xsqbkckgk2fm550i7lkh0p961a3v542i8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/detached.html";
+        homepage = "https://elpa.gnu.org/devel/detached.html";
         license = lib.licenses.free;
       };
     }
@@ -2117,7 +1994,6 @@
   devdocs = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2129,9 +2005,9 @@
         url = "https://elpa.gnu.org/devel/devdocs-0.6.1.0.20240428.71147.tar";
         sha256 = "0pvv4rvr14rc51gxb20zbyh42ijpq37dsmlzdsk8ypbfbgz3jw1s";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/devdocs.html";
+        homepage = "https://elpa.gnu.org/devel/devdocs.html";
         license = lib.licenses.free;
       };
     }
@@ -2139,7 +2015,6 @@
   devicetree-ts-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2151,9 +2026,9 @@
         url = "https://elpa.gnu.org/devel/devicetree-ts-mode-0.3.0.20240117.132538.tar";
         sha256 = "12jfiv7j0k5sqjbz28nd5x34hpxp76lyl41fl7bvsgiyb06i0gnf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/devicetree-ts-mode.html";
+        homepage = "https://elpa.gnu.org/devel/devicetree-ts-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -2161,7 +2036,6 @@
   dict-tree = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       heap,
       lib,
@@ -2177,13 +2051,12 @@
         sha256 = "0nij9pkscr6mdjmrq9dlqnks91sd21pn01bsgn4zk918zygnkggj";
       };
       packageRequires = [
-        emacs
         heap
         tNFA
         trie
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dict-tree.html";
+        homepage = "https://elpa.gnu.org/devel/dict-tree.html";
         license = lib.licenses.free;
       };
     }
@@ -2192,24 +2065,20 @@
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
-      version = "1.9.2.0.20240702.202011";
+      version = "1.10.0.0.20240802.231611";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/diff-hl-1.9.2.0.20240702.202011.tar";
-        sha256 = "12i8vl4jiv3v952h7amlmzkvvdpdfmfj77xz3hyjyrr6zvdhygls";
+        url = "https://elpa.gnu.org/devel/diff-hl-1.10.0.0.20240802.231611.tar";
+        sha256 = "11zp0h0n1myj1d9x5bi8b0kdrgs4wf0nc3zc2zkz8zh7fz5rhc9p";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/diff-hl.html";
+        homepage = "https://elpa.gnu.org/devel/diff-hl.html";
         license = lib.licenses.free;
       };
     }
@@ -2230,7 +2099,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/diffview.html";
+        homepage = "https://elpa.gnu.org/devel/diffview.html";
         license = lib.licenses.free;
       };
     }
@@ -2238,7 +2107,6 @@
   diminish = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2250,9 +2118,9 @@
         url = "https://elpa.gnu.org/devel/diminish-0.46.0.20220909.84745.tar";
         sha256 = "1d31bk42p1qjhpbr6lin87y18nya1qk9dm37vhhiq5sxajfr5ab9";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/diminish.html";
+        homepage = "https://elpa.gnu.org/devel/diminish.html";
         license = lib.licenses.free;
       };
     }
@@ -2261,7 +2129,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2273,12 +2140,9 @@
         url = "https://elpa.gnu.org/devel/dired-du-0.5.2.0.20221221.75108.tar";
         sha256 = "0h31k45sx47vmk20sn77fzz86gbwiqxrryr091p5s05smrlsfxc2";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dired-du.html";
+        homepage = "https://elpa.gnu.org/devel/dired-du.html";
         license = lib.licenses.free;
       };
     }
@@ -2286,7 +2150,6 @@
   dired-duplicates = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2298,9 +2161,9 @@
         url = "https://elpa.gnu.org/devel/dired-duplicates-0.4.0.20240328.201645.tar";
         sha256 = "0122wxl2sql31s4h7rf7mxz6kv15m77q9bqmixxsgzhfghbia7k7";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dired-duplicates.html";
+        homepage = "https://elpa.gnu.org/devel/dired-duplicates.html";
         license = lib.licenses.free;
       };
     }
@@ -2308,7 +2171,6 @@
   dired-git-info = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2320,9 +2182,9 @@
         url = "https://elpa.gnu.org/devel/dired-git-info-0.3.1.0.20191229.192948.tar";
         sha256 = "0zq74nynra4cbyb81l3v9w0qrzz057z9abg6c6zjshlrq8kxv5kx";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dired-git-info.html";
+        homepage = "https://elpa.gnu.org/devel/dired-git-info.html";
         license = lib.licenses.free;
       };
     }
@@ -2330,21 +2192,20 @@
   dired-preview = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "dired-preview";
       ename = "dired-preview";
-      version = "0.2.0.0.20240507.55800";
+      version = "0.2.0.0.20240805.90710";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/dired-preview-0.2.0.0.20240507.55800.tar";
-        sha256 = "1m7zgmjhw86yrhj5chci73rbgky3ybzni5j6xvwpxqxl6g41ph04";
+        url = "https://elpa.gnu.org/devel/dired-preview-0.2.0.0.20240805.90710.tar";
+        sha256 = "0n606w117y7swf95hxycxdf7nrzyxz8lsa6723p7bbrjnbal5863";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dired-preview.html";
+        homepage = "https://elpa.gnu.org/devel/dired-preview.html";
         license = lib.licenses.free;
       };
     }
@@ -2352,7 +2213,6 @@
   disk-usage = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2364,9 +2224,9 @@
         url = "https://elpa.gnu.org/devel/disk-usage-1.3.3.0.20230920.164444.tar";
         sha256 = "06vd56yaaz9a6b46g4r6ccasc74pyqls9krj3bcrdayhj34w3mxy";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/disk-usage.html";
+        homepage = "https://elpa.gnu.org/devel/disk-usage.html";
         license = lib.licenses.free;
       };
     }
@@ -2375,7 +2235,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2387,12 +2246,9 @@
         url = "https://elpa.gnu.org/devel/dismal-1.5.2.0.20221221.75154.tar";
         sha256 = "0nyy9dkafkzxvx60d1bzrn2a1m3n53al3x17r3kf7d2b24gcljbd";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dismal.html";
+        homepage = "https://elpa.gnu.org/devel/dismal.html";
         license = lib.licenses.free;
       };
     }
@@ -2413,7 +2269,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/djvu.html";
+        homepage = "https://elpa.gnu.org/devel/djvu.html";
         license = lib.licenses.free;
       };
     }
@@ -2421,7 +2277,6 @@
   do-at-point = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2433,9 +2288,9 @@
         url = "https://elpa.gnu.org/devel/do-at-point-0.1.2.0.20240625.155102.tar";
         sha256 = "035f0gqywlrr8cwwk9b04nczcv8slf76f2ixvam949fphhc0zkrb";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/do-at-point.html";
+        homepage = "https://elpa.gnu.org/devel/do-at-point.html";
         license = lib.licenses.free;
       };
     }
@@ -2443,7 +2298,6 @@
   doc-toc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2455,9 +2309,9 @@
         url = "https://elpa.gnu.org/devel/doc-toc-1.2.0.20230409.212954.tar";
         sha256 = "1gcdkcb1ydgl24jmrnkg1a7kndl7kkvckwf12y5pj2l2idf9ifx8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/doc-toc.html";
+        homepage = "https://elpa.gnu.org/devel/doc-toc.html";
         license = lib.licenses.free;
       };
     }
@@ -2478,7 +2332,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/docbook.html";
+        homepage = "https://elpa.gnu.org/devel/docbook.html";
         license = lib.licenses.free;
       };
     }
@@ -2487,24 +2341,20 @@
     {
       comint-mime,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "drepl";
       ename = "drepl";
-      version = "0.3.0.20240603.71909";
+      version = "0.3.0.20240810.74103";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/drepl-0.3.0.20240603.71909.tar";
-        sha256 = "0fjs0k36xm2sy3p0yi2km7pcrjv3f0gsc6qbrh47qimn7x5b9bkh";
+        url = "https://elpa.gnu.org/devel/drepl-0.3.0.20240810.74103.tar";
+        sha256 = "0l1xgw6wh1j6xmiqhf7h5h9wg010dhclpxn6xxb372mqxlnylvld";
       };
-      packageRequires = [
-        comint-mime
-        emacs
-      ];
+      packageRequires = [ comint-mime ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/drepl.html";
+        homepage = "https://elpa.gnu.org/devel/drepl.html";
         license = lib.licenses.free;
       };
     }
@@ -2512,7 +2362,6 @@
   dts-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2524,9 +2373,9 @@
         url = "https://elpa.gnu.org/devel/dts-mode-1.0.0.20221221.75311.tar";
         sha256 = "1bpd6npx70rzh3mb5235g1ydh839bnjag70qp17r0wd2wkj6w0gj";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/dts-mode.html";
+        homepage = "https://elpa.gnu.org/devel/dts-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -2547,7 +2396,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/easy-escape.html";
+        homepage = "https://elpa.gnu.org/devel/easy-escape.html";
         license = lib.licenses.free;
       };
     }
@@ -2556,7 +2405,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2568,12 +2416,9 @@
         url = "https://elpa.gnu.org/devel/easy-kill-0.9.5.0.20220511.55730.tar";
         sha256 = "0il8lhi2j80sz63lnjkayryikcya03zn3z40bnfjbsydpyqj4kzd";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/easy-kill.html";
+        homepage = "https://elpa.gnu.org/devel/easy-kill.html";
         license = lib.licenses.free;
       };
     }
@@ -2581,7 +2426,6 @@
   ebdb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -2594,12 +2438,9 @@
         url = "https://elpa.gnu.org/devel/ebdb-0.8.22.0.20240305.123820.tar";
         sha256 = "0j6wflmslapq3wr5bg6ql7qamh9k9zzp1xzadkxq3i3124syanfs";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ebdb.html";
+        homepage = "https://elpa.gnu.org/devel/ebdb.html";
         license = lib.licenses.free;
       };
     }
@@ -2625,7 +2466,7 @@
         gnorb
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ebdb-gnorb.html";
+        homepage = "https://elpa.gnu.org/devel/ebdb-gnorb.html";
         license = lib.licenses.free;
       };
     }
@@ -2651,7 +2492,7 @@
         pyim
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ebdb-i18n-chn.html";
+        homepage = "https://elpa.gnu.org/devel/ebdb-i18n-chn.html";
         license = lib.licenses.free;
       };
     }
@@ -2672,7 +2513,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ediprolog.html";
+        homepage = "https://elpa.gnu.org/devel/ediprolog.html";
         license = lib.licenses.free;
       };
     }
@@ -2680,21 +2521,20 @@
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
-      version = "20240710.0.20240710.214351";
+      version = "20240811.0.20240811.220128";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/eev-20240710.0.20240710.214351.tar";
-        sha256 = "120yka4xv6zqcd7gi6c4qlgydyqv86s15p444jsjiz57zvc5p991";
+        url = "https://elpa.gnu.org/devel/eev-20240811.0.20240811.220128.tar";
+        sha256 = "0smywkzygmbmzv4zj95y6cjj9gjj5ggh4cknscgsrbva2nffrp7v";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/eev.html";
+        homepage = "https://elpa.gnu.org/devel/eev.html";
         license = lib.licenses.free;
       };
     }
@@ -2702,21 +2542,20 @@
   ef-themes = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "ef-themes";
       ename = "ef-themes";
-      version = "1.7.0.0.20240605.183445";
+      version = "1.7.0.0.20240819.163406";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ef-themes-1.7.0.0.20240605.183445.tar";
-        sha256 = "09zmi2rsykdjkmj7hdylsqhqfd87i1g2g4v6sizm94s0hmvxa148";
+        url = "https://elpa.gnu.org/devel/ef-themes-1.7.0.0.20240819.163406.tar";
+        sha256 = "1shapc9zjw3ca1x4gxwy7pz7ajm0h07nk8xrf4bypc629gzsg107";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ef-themes.html";
+        homepage = "https://elpa.gnu.org/devel/ef-themes.html";
         license = lib.licenses.free;
       };
     }
@@ -2726,7 +2565,6 @@
       compat,
       eldoc,
       elpaBuild,
-      emacs,
       external-completion,
       fetchurl,
       flymake ? null,
@@ -2740,15 +2578,14 @@
     elpaBuild {
       pname = "eglot";
       ename = "eglot";
-      version = "1.17.0.20240707.154630";
+      version = "1.17.0.20240817.135350";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/eglot-1.17.0.20240707.154630.tar";
-        sha256 = "0f7lbbsh5y4945j8115ph5i2k9c3r0ipcxhmig9kvba6knrshgin";
+        url = "https://elpa.gnu.org/devel/eglot-1.17.0.20240817.135350.tar";
+        sha256 = "1sk1xgliar7c5glhx8k9r6di7f5xpxx6m0myh8kdsmrsh67198gh";
       };
       packageRequires = [
         compat
         eldoc
-        emacs
         external-completion
         flymake
         jsonrpc
@@ -2758,7 +2595,7 @@
         xref
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/eglot.html";
+        homepage = "https://elpa.gnu.org/devel/eglot.html";
         license = lib.licenses.free;
       };
     }
@@ -2767,7 +2604,6 @@
     {
       cl-print ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       stream,
@@ -2782,11 +2618,10 @@
       };
       packageRequires = [
         cl-print
-        emacs
         stream
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/el-search.html";
+        homepage = "https://elpa.gnu.org/devel/el-search.html";
         license = lib.licenses.free;
       };
     }
@@ -2794,7 +2629,6 @@
   eldoc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2806,9 +2640,9 @@
         url = "https://elpa.gnu.org/devel/eldoc-1.15.0.0.20240708.123037.tar";
         sha256 = "1ngi7zfg0l261myhnyifbvywak2clagiqmjdqbnwwnvs8gmj02in";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/eldoc.html";
+        homepage = "https://elpa.gnu.org/devel/eldoc.html";
         license = lib.licenses.free;
       };
     }
@@ -2829,7 +2663,37 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/electric-spacing.html";
+        homepage = "https://elpa.gnu.org/devel/electric-spacing.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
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
+      version = "1.0.4.0.20240721.124701";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/devel/elisa-1.0.4.0.20240721.124701.tar";
+        sha256 = "0p903ljagaza0n2kw2hicvara903mwwjia4587wqwvydrfvhal7a";
+      };
+      packageRequires = [
+        async
+        ellama
+        llm
+        plz
+      ];
+      meta = {
+        homepage = "https://elpa.gnu.org/devel/elisa.html";
         license = lib.licenses.free;
       };
     }
@@ -2850,7 +2714,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/elisp-benchmarks.html";
+        homepage = "https://elpa.gnu.org/devel/elisp-benchmarks.html";
         license = lib.licenses.free;
       };
     }
@@ -2859,7 +2723,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       llm,
@@ -2868,19 +2731,18 @@
     elpaBuild {
       pname = "ellama";
       ename = "ellama";
-      version = "0.11.9.0.20240710.202758";
+      version = "0.11.13.0.20240721.113845";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ellama-0.11.9.0.20240710.202758.tar";
-        sha256 = "01qfp01lgs84xzzkkky4539bvmakf3xbgr1h57asfsy3j50nsblf";
+        url = "https://elpa.gnu.org/devel/ellama-0.11.13.0.20240721.113845.tar";
+        sha256 = "123gzcxmszx25464d7as8w9c2pv94kpr1br2njf03474vj7fa91m";
       };
       packageRequires = [
         compat
-        emacs
         llm
         spinner
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ellama.html";
+        homepage = "https://elpa.gnu.org/devel/ellama.html";
         license = lib.licenses.free;
       };
     }
@@ -2888,7 +2750,6 @@
   emacs-gc-stats = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -2900,9 +2761,9 @@
         url = "https://elpa.gnu.org/devel/emacs-gc-stats-1.4.2.0.20231206.152254.tar";
         sha256 = "08ivfm6m9y4i1w0xmjkbs6b2h7i5q1v2991rjs2w5s9d864yqg2l";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/emacs-gc-stats.html";
+        homepage = "https://elpa.gnu.org/devel/emacs-gc-stats.html";
         license = lib.licenses.free;
       };
     }
@@ -2911,24 +2772,20 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "embark";
       ename = "embark";
-      version = "1.1.0.20240607.161338";
+      version = "1.1.0.20240724.120153";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/embark-1.1.0.20240607.161338.tar";
-        sha256 = "14ar8sfjrk1q6f2dis2w8qa8nsqla8cz91l4nsssr1mfgs7x517b";
+        url = "https://elpa.gnu.org/devel/embark-1.1.0.20240724.120153.tar";
+        sha256 = "15qbmcx86yb8qk1k89gdrdj09bdaganzd82w23710z5qblmkpn44";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/embark.html";
+        homepage = "https://elpa.gnu.org/devel/embark.html";
         license = lib.licenses.free;
       };
     }
@@ -2938,7 +2795,6 @@
       compat,
       consult,
       elpaBuild,
-      emacs,
       embark,
       fetchurl,
       lib,
@@ -2946,19 +2802,18 @@
     elpaBuild {
       pname = "embark-consult";
       ename = "embark-consult";
-      version = "1.1.0.20240607.161338";
+      version = "1.1.0.20240724.120153";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/embark-consult-1.1.0.20240607.161338.tar";
-        sha256 = "1m48pddbyxpi7ji9cl0pd4npkl6xj7fdak4raacglbgayg4z9qdb";
+        url = "https://elpa.gnu.org/devel/embark-consult-1.1.0.20240724.120153.tar";
+        sha256 = "1i17xwlnmimnqzgnm2chghv1jnd026iiz6n94nfgwvw0avs7h5g2";
       };
       packageRequires = [
         compat
         consult
-        emacs
         embark
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/embark-consult.html";
+        homepage = "https://elpa.gnu.org/devel/embark-consult.html";
         license = lib.licenses.free;
       };
     }
@@ -2966,7 +2821,6 @@
   ement = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       map,
@@ -2986,7 +2840,6 @@
         sha256 = "0ac02r7rbw2p8wcw9dqm1aykj0ng3vmk4np6fdzzhyn78d1jkps2";
       };
       packageRequires = [
-        emacs
         map
         persist
         plz
@@ -2996,7 +2849,7 @@
         transient
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ement.html";
+        homepage = "https://elpa.gnu.org/devel/ement.html";
         license = lib.licenses.free;
       };
     }
@@ -3024,7 +2877,7 @@
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/emms.html";
+        homepage = "https://elpa.gnu.org/devel/emms.html";
         license = lib.licenses.free;
       };
     }
@@ -3032,7 +2885,6 @@
   engrave-faces = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3044,9 +2896,9 @@
         url = "https://elpa.gnu.org/devel/engrave-faces-0.3.1.0.20240421.82802.tar";
         sha256 = "0dxj9m9jyvrqhv67m2kkh0akjc7l6h40fvsy20k721zq9xvc6zkl";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/engrave-faces.html";
+        homepage = "https://elpa.gnu.org/devel/engrave-faces.html";
         license = lib.licenses.free;
       };
     }
@@ -3054,7 +2906,6 @@
   enwc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3066,9 +2917,9 @@
         url = "https://elpa.gnu.org/devel/enwc-2.0.0.20171007.121321.tar";
         sha256 = "0c308kd1pinhb1lh2vi40bcnmvzydf1j7sqka9kajhxr0l4kjazb";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/enwc.html";
+        homepage = "https://elpa.gnu.org/devel/enwc.html";
         license = lib.licenses.free;
       };
     }
@@ -3089,7 +2940,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/epoch-view.html";
+        homepage = "https://elpa.gnu.org/devel/epoch-view.html";
         license = lib.licenses.free;
       };
     }
@@ -3098,24 +2949,20 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "erc";
       ename = "erc";
-      version = "5.6.1snapshot0.20240709.13309";
+      version = "5.6.1snapshot0.20240813.11230";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/erc-5.6.1snapshot0.20240709.13309.tar";
-        sha256 = "1ijn2rwl2lpqckps4xxqxsn6385y84xmid83a2cj4fkkgjks7jnv";
+        url = "https://elpa.gnu.org/devel/erc-5.6.1snapshot0.20240813.11230.tar";
+        sha256 = "1r2a3n4lfsjmlg7vg816hmxvdzmapp89vym2jh4vwkng1v5bfzq1";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/erc.html";
+        homepage = "https://elpa.gnu.org/devel/erc.html";
         license = lib.licenses.free;
       };
     }
@@ -3124,7 +2971,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       nadvice,
@@ -3132,18 +2978,17 @@
     elpaBuild {
       pname = "ergoemacs-mode";
       ename = "ergoemacs-mode";
-      version = "5.16.10.12.0.20240129.80712";
+      version = "5.16.10.12.0.20240809.174605";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ergoemacs-mode-5.16.10.12.0.20240129.80712.tar";
-        sha256 = "0jsl7yyhbcg1y20lp50r3i3rcxmxq035mks1kwbsnyqmdikby9s3";
+        url = "https://elpa.gnu.org/devel/ergoemacs-mode-5.16.10.12.0.20240809.174605.tar";
+        sha256 = "1pq78fyr26rmg1vg4xhl095yhaxi8pdnhx0hjcwv5gvxxd462ggq";
       };
       packageRequires = [
         cl-lib
-        emacs
         nadvice
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ergoemacs-mode.html";
+        homepage = "https://elpa.gnu.org/devel/ergoemacs-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -3151,21 +2996,20 @@
   ess = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "ess";
       ename = "ess";
-      version = "24.1.1.0.20240516.81354";
+      version = "24.1.1.0.20240819.131103";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ess-24.1.1.0.20240516.81354.tar";
-        sha256 = "0r4kk65sd8kzdm11c7dz1m4qicjv6zg36r7gdg2mzpl0ym33g8aj";
+        url = "https://elpa.gnu.org/devel/ess-24.1.1.0.20240819.131103.tar";
+        sha256 = "0kh6xbnw3w21dxz7d32cfckfrii104bjh05gi94agqqb2npkhgkm";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ess.html";
+        homepage = "https://elpa.gnu.org/devel/ess.html";
         license = lib.licenses.free;
       };
     }
@@ -3174,7 +3018,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       fsm,
       lib,
@@ -3193,7 +3036,6 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         fsm
         nadvice
         soap-client
@@ -3201,7 +3043,7 @@
         url-http-oauth
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/excorporate.html";
+        homepage = "https://elpa.gnu.org/devel/excorporate.html";
         license = lib.licenses.free;
       };
     }
@@ -3209,7 +3051,6 @@
   expand-region = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3221,9 +3062,9 @@
         url = "https://elpa.gnu.org/devel/expand-region-1.0.0.0.20240119.103925.tar";
         sha256 = "16npbi0nryvnrz61ycpdp4s4nb067brkv83ih7fymc0dlmvp1x50";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/expand-region.html";
+        homepage = "https://elpa.gnu.org/devel/expand-region.html";
         license = lib.licenses.free;
       };
     }
@@ -3231,7 +3072,6 @@
   expreg = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3243,9 +3083,9 @@
         url = "https://elpa.gnu.org/devel/expreg-1.3.1.0.20230915.150818.tar";
         sha256 = "11r4vwavax904dxmcpbr2nbycr7096aalblh6pfvjbhb23a0vx7m";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/expreg.html";
+        homepage = "https://elpa.gnu.org/devel/expreg.html";
         license = lib.licenses.free;
       };
     }
@@ -3259,14 +3099,14 @@
     elpaBuild {
       pname = "external-completion";
       ename = "external-completion";
-      version = "0.1.0.20240616.203826";
+      version = "0.1.0.20240725.13518";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/external-completion-0.1.0.20240616.203826.tar";
-        sha256 = "1zg7v08wbk8ma5k2zj0jrchf2wz483bklgi0rshjividniy99877";
+        url = "https://elpa.gnu.org/devel/external-completion-0.1.0.20240725.13518.tar";
+        sha256 = "0xhpmayv23iiysi5smk0sq9r8rp3vr5sq12p6584128pss75viqh";
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/external-completion.html";
+        homepage = "https://elpa.gnu.org/devel/external-completion.html";
         license = lib.licenses.free;
       };
     }
@@ -3275,7 +3115,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xelb,
@@ -3283,18 +3122,17 @@
     elpaBuild {
       pname = "exwm";
       ename = "exwm";
-      version = "0.31.0.20240708.212458";
+      version = "0.31.0.20240818.191337";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/exwm-0.31.0.20240708.212458.tar";
-        sha256 = "0cb9y753d7gj40wfwg4my339kiffdydch1bmhdqw1haf3a21srar";
+        url = "https://elpa.gnu.org/devel/exwm-0.31.0.20240818.191337.tar";
+        sha256 = "1mx4a3pvymja31g0b97h90qgqj11w5gddldyk4xragxq71avnf18";
       };
       packageRequires = [
         compat
-        emacs
         xelb
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/exwm.html";
+        homepage = "https://elpa.gnu.org/devel/exwm.html";
         license = lib.licenses.free;
       };
     }
@@ -3316,7 +3154,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/f90-interface-browser.html";
+        homepage = "https://elpa.gnu.org/devel/f90-interface-browser.html";
         license = lib.licenses.free;
       };
     }
@@ -3324,7 +3162,6 @@
   face-shift = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3336,9 +3173,9 @@
         url = "https://elpa.gnu.org/devel/face-shift-0.2.1.0.20230426.73945.tar";
         sha256 = "0gl9k7g3wsc045dx9mp9ypk084r4j3mhf2a4xn08lzz8z8i9k2rz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/face-shift.html";
+        homepage = "https://elpa.gnu.org/devel/face-shift.html";
         license = lib.licenses.free;
       };
     }
@@ -3347,7 +3184,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3359,12 +3195,9 @@
         url = "https://elpa.gnu.org/devel/filechooser-0.2.1.0.20240707.120050.tar";
         sha256 = "0ri460zys97h9q4bqg43vlfdpjrizvv412y3f4hj4cazsvwlr9k1";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/filechooser.html";
+        homepage = "https://elpa.gnu.org/devel/filechooser.html";
         license = lib.licenses.free;
       };
     }
@@ -3372,7 +3205,6 @@
   filladapt = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3384,9 +3216,9 @@
         url = "https://elpa.gnu.org/devel/filladapt-2.12.2.0.20221221.75607.tar";
         sha256 = "11s9n8d4psjs4dbsx2w8hyir5hapz952da5nz3xihli8a0q93mhv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/filladapt.html";
+        homepage = "https://elpa.gnu.org/devel/filladapt.html";
         license = lib.licenses.free;
       };
     }
@@ -3394,7 +3226,6 @@
   firefox-javascript-repl = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3406,9 +3237,9 @@
         url = "https://elpa.gnu.org/devel/firefox-javascript-repl-0.9.5.0.20230605.161924.tar";
         sha256 = "1nfkzx07j3hddai213lia9pixfrrdajrvg7fvlx5js8zxfpvcjx6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/firefox-javascript-repl.html";
+        homepage = "https://elpa.gnu.org/devel/firefox-javascript-repl.html";
         license = lib.licenses.free;
       };
     }
@@ -3417,7 +3248,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3429,12 +3259,9 @@
         url = "https://elpa.gnu.org/devel/flylisp-0.2.0.20221221.75619.tar";
         sha256 = "110hfk979c664y27qf5af54phm8i4iq5qqk5vygjwd7252nd7i4a";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/flylisp.html";
+        homepage = "https://elpa.gnu.org/devel/flylisp.html";
         license = lib.licenses.free;
       };
     }
@@ -3443,7 +3270,6 @@
     {
       eldoc,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -3458,11 +3284,10 @@
       };
       packageRequires = [
         eldoc
-        emacs
         project
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/flymake.html";
+        homepage = "https://elpa.gnu.org/devel/flymake.html";
         license = lib.licenses.free;
       };
     }
@@ -3471,7 +3296,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3483,12 +3307,9 @@
         url = "https://elpa.gnu.org/devel/flymake-codespell-0.1.0.20231030.222337.tar";
         sha256 = "1v3a2gg4myav4cs1vj4d5isxhbw9qvryk5r2dx3x19qqmmmm6djz";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/flymake-codespell.html";
+        homepage = "https://elpa.gnu.org/devel/flymake-codespell.html";
         license = lib.licenses.free;
       };
     }
@@ -3496,7 +3317,6 @@
   flymake-proselint = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3508,9 +3328,9 @@
         url = "https://elpa.gnu.org/devel/flymake-proselint-0.3.0.0.20230325.160756.tar";
         sha256 = "1p3jpsv6w4hask7bk07dmafwgymbw3xl6i0vx0sjd0i5aa0xs9vz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/flymake-proselint.html";
+        homepage = "https://elpa.gnu.org/devel/flymake-proselint.html";
         license = lib.licenses.free;
       };
     }
@@ -3518,21 +3338,20 @@
   fontaine = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "fontaine";
       ename = "fontaine";
-      version = "2.0.0.0.20240426.105847";
+      version = "2.0.0.0.20240819.122228";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/fontaine-2.0.0.0.20240426.105847.tar";
-        sha256 = "0h7l5agnzpq8k14c3lr6dkpsh2id9akiqa9z3x88xn440rjbld51";
+        url = "https://elpa.gnu.org/devel/fontaine-2.0.0.0.20240819.122228.tar";
+        sha256 = "17l62k153g6qd79kmpy4rw2y05dd442vm6cyslxw3n8bkgfma6xi";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/fontaine.html";
+        homepage = "https://elpa.gnu.org/devel/fontaine.html";
         license = lib.licenses.free;
       };
     }
@@ -3553,7 +3372,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/frame-tabs.html";
+        homepage = "https://elpa.gnu.org/devel/frame-tabs.html";
         license = lib.licenses.free;
       };
     }
@@ -3562,7 +3381,6 @@
     {
       avy,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       posframe,
@@ -3577,11 +3395,10 @@
       };
       packageRequires = [
         avy
-        emacs
         posframe
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/frog-menu.html";
+        homepage = "https://elpa.gnu.org/devel/frog-menu.html";
         license = lib.licenses.free;
       };
     }
@@ -3590,7 +3407,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3602,12 +3418,9 @@
         url = "https://elpa.gnu.org/devel/fsm-0.2.1.0.20221212.223608.tar";
         sha256 = "1zwl1b9sn4imxynada0vf8nxwm49lh8fahxfc35czlbn0w0jqm1k";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/fsm.html";
+        homepage = "https://elpa.gnu.org/devel/fsm.html";
         license = lib.licenses.free;
       };
     }
@@ -3615,7 +3428,6 @@
   ftable = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3627,9 +3439,9 @@
         url = "https://elpa.gnu.org/devel/ftable-1.1.0.20230102.145125.tar";
         sha256 = "0231qjah5s76g8dmnc5zpn6i6lysypf6jvvzmnyyv92lr8arzmfz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ftable.html";
+        homepage = "https://elpa.gnu.org/devel/ftable.html";
         license = lib.licenses.free;
       };
     }
@@ -3637,7 +3449,6 @@
   gcmh = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3649,9 +3460,9 @@
         url = "https://elpa.gnu.org/devel/gcmh-0.2.1.0.20201116.225142.tar";
         sha256 = "0yb47avdy5f3a2g9cg2028h5agsqpddsbfsc6ncavnxnnyiccj8h";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gcmh.html";
+        homepage = "https://elpa.gnu.org/devel/gcmh.html";
         license = lib.licenses.free;
       };
     }
@@ -3659,7 +3470,6 @@
   ggtags = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3671,9 +3481,9 @@
         url = "https://elpa.gnu.org/devel/ggtags-0.9.0.0.20230602.13355.tar";
         sha256 = "1krykf1hknczhdhh8rfj4vzcba87q5sjbv0p2y41mcvmmfnhharw";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ggtags.html";
+        homepage = "https://elpa.gnu.org/devel/ggtags.html";
         license = lib.licenses.free;
       };
     }
@@ -3682,7 +3492,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3694,12 +3503,9 @@
         url = "https://elpa.gnu.org/devel/gited-0.6.0.0.20221221.75709.tar";
         sha256 = "095679pq1lam42zran5qjk3zd4gf908vd5fkq9jppqlilcsqf7zb";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gited.html";
+        homepage = "https://elpa.gnu.org/devel/gited.html";
         license = lib.licenses.free;
       };
     }
@@ -3721,7 +3527,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gle-mode.html";
+        homepage = "https://elpa.gnu.org/devel/gle-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -3729,7 +3535,6 @@
   gnat-compiler = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       wisi,
@@ -3742,12 +3547,9 @@
         url = "https://elpa.gnu.org/devel/gnat-compiler-1.0.3.0.20230915.165808.tar";
         sha256 = "0rm0s33nl9dzghlfsprycr2na412z4vnfc69q2pc6nlazsliz6w0";
       };
-      packageRequires = [
-        emacs
-        wisi
-      ];
+      packageRequires = [ wisi ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gnat-compiler.html";
+        homepage = "https://elpa.gnu.org/devel/gnat-compiler.html";
         license = lib.licenses.free;
       };
     }
@@ -3768,7 +3570,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gnome-c-style.html";
+        homepage = "https://elpa.gnu.org/devel/gnome-c-style.html";
         license = lib.licenses.free;
       };
     }
@@ -3790,7 +3592,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gnorb.html";
+        homepage = "https://elpa.gnu.org/devel/gnorb.html";
         license = lib.licenses.free;
       };
     }
@@ -3798,7 +3600,6 @@
   gnu-elpa = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3810,9 +3611,9 @@
         url = "https://elpa.gnu.org/devel/gnu-elpa-1.1.0.20221212.224322.tar";
         sha256 = "0hk9ha7f0721wnsnjazpr970lfa4q03dhpxxffw9qcn1mlvh8qb8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gnu-elpa.html";
+        homepage = "https://elpa.gnu.org/devel/gnu-elpa.html";
         license = lib.licenses.free;
       };
     }
@@ -3833,7 +3634,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gnu-elpa-keyring-update.html";
+        homepage = "https://elpa.gnu.org/devel/gnu-elpa-keyring-update.html";
         license = lib.licenses.free;
       };
     }
@@ -3861,7 +3662,7 @@
         xpm
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gnugo.html";
+        homepage = "https://elpa.gnu.org/devel/gnugo.html";
         license = lib.licenses.free;
       };
     }
@@ -3882,7 +3683,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gnus-mock.html";
+        homepage = "https://elpa.gnu.org/devel/gnus-mock.html";
         license = lib.licenses.free;
       };
     }
@@ -3890,7 +3691,6 @@
   gpastel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3902,9 +3702,9 @@
         url = "https://elpa.gnu.org/devel/gpastel-0.5.0.0.20231030.71342.tar";
         sha256 = "1d5pj1rk0xv2fww827yplpcll5hy8w9fkcm9c8wf4yi3l6igkmgz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gpastel.html";
+        homepage = "https://elpa.gnu.org/devel/gpastel.html";
         license = lib.licenses.free;
       };
     }
@@ -3912,7 +3712,6 @@
   gpr-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       gnat-compiler,
       lib,
@@ -3927,12 +3726,11 @@
         sha256 = "1m768s196027zl402vmfvdzvdl3whbjg5lyfiwjx25d9gfx32351";
       };
       packageRequires = [
-        emacs
         gnat-compiler
         wisi
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gpr-mode.html";
+        homepage = "https://elpa.gnu.org/devel/gpr-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -3940,7 +3738,6 @@
   gpr-query = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       gnat-compiler,
       lib,
@@ -3955,12 +3752,11 @@
         sha256 = "0j0p685v1v0byma8x5lpihvfj6hyg30dx8jqa6q0xmm2c6i8cqai";
       };
       packageRequires = [
-        emacs
         gnat-compiler
         wisi
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gpr-query.html";
+        homepage = "https://elpa.gnu.org/devel/gpr-query.html";
         license = lib.licenses.free;
       };
     }
@@ -3968,7 +3764,6 @@
   graphql = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -3980,9 +3775,9 @@
         url = "https://elpa.gnu.org/devel/graphql-0.1.2.0.20221202.2453.tar";
         sha256 = "0wh1lnn85nj026iln02b7p5hgrwd3dmqjkv48gc33ypyd4afh31z";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/graphql.html";
+        homepage = "https://elpa.gnu.org/devel/graphql.html";
         license = lib.licenses.free;
       };
     }
@@ -3991,7 +3786,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -3999,18 +3793,17 @@
     elpaBuild {
       pname = "greader";
       ename = "greader";
-      version = "0.11.13.0.20240712.232251";
+      version = "0.11.15.0.20240806.162404";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/greader-0.11.13.0.20240712.232251.tar";
-        sha256 = "08gajcssq4h84r61sh1hpg86dklrh86slvd3q5b65nlwps5mslh6";
+        url = "https://elpa.gnu.org/devel/greader-0.11.15.0.20240806.162404.tar";
+        sha256 = "11mh3cii9713bdl00kcxf2jhk04k9yi4x2bpazymz1iwfg4pk1hq";
       };
       packageRequires = [
         compat
-        emacs
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/greader.html";
+        homepage = "https://elpa.gnu.org/devel/greader.html";
         license = lib.licenses.free;
       };
     }
@@ -4031,7 +3824,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/greenbar.html";
+        homepage = "https://elpa.gnu.org/devel/greenbar.html";
         license = lib.licenses.free;
       };
     }
@@ -4039,21 +3832,20 @@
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
-      version = "1.8.0.20240712.131914";
+      version = "1.8.1.0.20240808.153728";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/gtags-mode-1.8.0.20240712.131914.tar";
-        sha256 = "1rzmgzirxxrhm8f3vbwf76nrrzd1svf4ddy20h0khp7ycldhd3hp";
+        url = "https://elpa.gnu.org/devel/gtags-mode-1.8.1.0.20240808.153728.tar";
+        sha256 = "1bfblsay8qsglhh4iqhv9wl8s445piwykyx4lz7cbn74wpn2prin";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/gtags-mode.html";
+        homepage = "https://elpa.gnu.org/devel/gtags-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -4062,7 +3854,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       nadvice,
@@ -4077,11 +3868,10 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         nadvice
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/guess-language.html";
+        homepage = "https://elpa.gnu.org/devel/guess-language.html";
         license = lib.licenses.free;
       };
     }
@@ -4089,7 +3879,6 @@
   hcel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4101,9 +3890,9 @@
         url = "https://elpa.gnu.org/devel/hcel-1.0.0.0.20221012.11633.tar";
         sha256 = "03k08w10bvl6fz7nkmv2d7kksphxigw6cwfhfq0kkgxn4l8h37an";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/hcel.html";
+        homepage = "https://elpa.gnu.org/devel/hcel.html";
         license = lib.licenses.free;
       };
     }
@@ -4124,7 +3913,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/heap.html";
+        homepage = "https://elpa.gnu.org/devel/heap.html";
         license = lib.licenses.free;
       };
     }
@@ -4132,7 +3921,6 @@
   hiddenquote = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4144,9 +3932,9 @@
         url = "https://elpa.gnu.org/devel/hiddenquote-1.2.0.20231107.184113.tar";
         sha256 = "0iy7mxqhph4kmp4a96r141f4dpk5vwiydx9i9gx5c13zzwvy2y7r";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/hiddenquote.html";
+        homepage = "https://elpa.gnu.org/devel/hiddenquote.html";
         license = lib.licenses.free;
       };
     }
@@ -4167,7 +3955,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/highlight-escape-sequences.html";
+        homepage = "https://elpa.gnu.org/devel/highlight-escape-sequences.html";
         license = lib.licenses.free;
       };
     }
@@ -4175,7 +3963,6 @@
   hook-helpers = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4187,9 +3974,9 @@
         url = "https://elpa.gnu.org/devel/hook-helpers-1.1.1.0.20201201.93957.tar";
         sha256 = "0x3358k5lglnb4yf27c2ybzlsw9jp4n4jh5sizczl9n8g1vxbgkb";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/hook-helpers.html";
+        homepage = "https://elpa.gnu.org/devel/hook-helpers.html";
         license = lib.licenses.free;
       };
     }
@@ -4210,7 +3997,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/html5-schema.html";
+        homepage = "https://elpa.gnu.org/devel/html5-schema.html";
         license = lib.licenses.free;
       };
     }
@@ -4218,7 +4005,6 @@
   hydra = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       lv,
@@ -4231,12 +4017,9 @@
         url = "https://elpa.gnu.org/devel/hydra-0.15.0.0.20221030.224757.tar";
         sha256 = "1d8xdxv9j3vb0jkq6bx3f6kbjc990lbmdr78yqchai861hhllmdn";
       };
-      packageRequires = [
-        emacs
-        lv
-      ];
+      packageRequires = [ lv ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/hydra.html";
+        homepage = "https://elpa.gnu.org/devel/hydra.html";
         license = lib.licenses.free;
       };
     }
@@ -4244,21 +4027,20 @@
   hyperbole = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "hyperbole";
       ename = "hyperbole";
-      version = "9.0.2pre0.20240707.235928";
+      version = "9.0.2pre0.20240819.10443";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/hyperbole-9.0.2pre0.20240707.235928.tar";
-        sha256 = "1rrj0zmc5wfrdzzwpihpxrw6xawswnkszb1753p5sg3sxmj5h2kw";
+        url = "https://elpa.gnu.org/devel/hyperbole-9.0.2pre0.20240819.10443.tar";
+        sha256 = "0j3rz9hpqbv8757y3cbg5yx1kf56f5wkdvncch5pmg774v4lk5cl";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/hyperbole.html";
+        homepage = "https://elpa.gnu.org/devel/hyperbole.html";
         license = lib.licenses.free;
       };
     }
@@ -4279,7 +4061,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/idlwave.html";
+        homepage = "https://elpa.gnu.org/devel/idlwave.html";
         license = lib.licenses.free;
       };
     }
@@ -4293,14 +4075,14 @@
     elpaBuild {
       pname = "ilist";
       ename = "ilist";
-      version = "0.3.0.20240219.40214";
+      version = "0.4.0.20240807.41050";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ilist-0.3.0.20240219.40214.tar";
-        sha256 = "0nxwvnpnyccx384f8ik0z8a74fksvwrmpdzk4wia1x6wdwwvblvs";
+        url = "https://elpa.gnu.org/devel/ilist-0.4.0.20240807.41050.tar";
+        sha256 = "1j9ihvkbribvach3z23qw1fcf03gm9ijhmh6mrcvagcy7gllz02n";
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ilist.html";
+        homepage = "https://elpa.gnu.org/devel/ilist.html";
         license = lib.licenses.free;
       };
     }
@@ -4308,21 +4090,20 @@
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
-      version = "0.36.0.20230925.194622";
+      version = "0.37.0.20240731.203714";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/inspector-0.36.0.20230925.194622.tar";
-        sha256 = "1g989zgbhila0f4yca70iwgnqr0zcainji9mps0ywrmlmn270gdv";
+        url = "https://elpa.gnu.org/devel/inspector-0.37.0.20240731.203714.tar";
+        sha256 = "0w6hqi2hv7vps8l5mgzvgxn53wxnyc24fhrmvxldajw8q8isi122";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/inspector.html";
+        homepage = "https://elpa.gnu.org/devel/inspector.html";
         license = lib.licenses.free;
       };
     }
@@ -4331,7 +4112,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4343,12 +4123,9 @@
         url = "https://elpa.gnu.org/devel/ioccur-2.6.0.20211231.163129.tar";
         sha256 = "0v048d1p95km3jwgs6x805fjg6qfv5pjwdwia1wzl9liqai21v1c";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ioccur.html";
+        homepage = "https://elpa.gnu.org/devel/ioccur.html";
         license = lib.licenses.free;
       };
     }
@@ -4356,7 +4133,6 @@
   isearch-mb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4368,9 +4144,9 @@
         url = "https://elpa.gnu.org/devel/isearch-mb-0.8.0.20240310.84654.tar";
         sha256 = "1rb97ir8nbv7ici8isjcm4bfaxakd6a05yxv9as2wv9xl8fzfhwq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/isearch-mb.html";
+        homepage = "https://elpa.gnu.org/devel/isearch-mb.html";
         license = lib.licenses.free;
       };
     }
@@ -4378,7 +4154,6 @@
   iterators = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4390,9 +4165,9 @@
         url = "https://elpa.gnu.org/devel/iterators-0.1.1.0.20221221.80300.tar";
         sha256 = "10cx933rk7f92jk8q87b69ls3w823fwxnr7i6j0bxpzjx66q15yk";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/iterators.html";
+        homepage = "https://elpa.gnu.org/devel/iterators.html";
         license = lib.licenses.free;
       };
     }
@@ -4400,7 +4175,6 @@
   ivy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4412,9 +4186,9 @@
         url = "https://elpa.gnu.org/devel/ivy-0.14.2.0.20240524.114155.tar";
         sha256 = "0k6nyyc1pmwdsqbvrz1w2bchm426cbgffgqq37sm2n4wjzcvmfz9";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ivy.html";
+        homepage = "https://elpa.gnu.org/devel/ivy.html";
         license = lib.licenses.free;
       };
     }
@@ -4423,7 +4197,6 @@
     {
       avy,
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -4438,11 +4211,10 @@
       };
       packageRequires = [
         avy
-        emacs
         ivy
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ivy-avy.html";
+        homepage = "https://elpa.gnu.org/devel/ivy-avy.html";
         license = lib.licenses.free;
       };
     }
@@ -4450,7 +4222,6 @@
   ivy-explorer = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -4463,12 +4234,9 @@
         url = "https://elpa.gnu.org/devel/ivy-explorer-0.3.2.0.20190909.192125.tar";
         sha256 = "1jvahaswknvaia62cq8bz5lx55fb1c07zr63n7awcp0sajk3ph3z";
       };
-      packageRequires = [
-        emacs
-        ivy
-      ];
+      packageRequires = [ ivy ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ivy-explorer.html";
+        homepage = "https://elpa.gnu.org/devel/ivy-explorer.html";
         license = lib.licenses.free;
       };
     }
@@ -4476,7 +4244,6 @@
   ivy-hydra = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       hydra,
       ivy,
@@ -4491,12 +4258,11 @@
         sha256 = "1paqprwizhavr1kfijfbr0my3ncmw94821d3c9qj1fnjkp3nfj4x";
       };
       packageRequires = [
-        emacs
         hydra
         ivy
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ivy-hydra.html";
+        homepage = "https://elpa.gnu.org/devel/ivy-hydra.html";
         license = lib.licenses.free;
       };
     }
@@ -4504,7 +4270,6 @@
   ivy-posframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -4519,12 +4284,11 @@
         sha256 = "03v4k7hx2bdxhjghanpmy9r50q9ksmz2xcwypxxhyywlglfk0d69";
       };
       packageRequires = [
-        emacs
         ivy
         posframe
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ivy-posframe.html";
+        homepage = "https://elpa.gnu.org/devel/ivy-posframe.html";
         license = lib.licenses.free;
       };
     }
@@ -4532,7 +4296,6 @@
   jami-bot = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4544,9 +4307,9 @@
         url = "https://elpa.gnu.org/devel/jami-bot-0.0.4.0.20240204.184721.tar";
         sha256 = "04zdnrah3jypkyx8dl0ns7cjcws5yv4d56ixaa94vjjjvyw9d8mv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/jami-bot.html";
+        homepage = "https://elpa.gnu.org/devel/jami-bot.html";
         license = lib.licenses.free;
       };
     }
@@ -4554,7 +4317,6 @@
   jarchive = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4566,9 +4328,9 @@
         url = "https://elpa.gnu.org/devel/jarchive-0.11.0.0.20231010.221311.tar";
         sha256 = "122qffkbl5in1y1zpphn38kmg49xpvddxzf8im9hcvigf7dik6f5";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/jarchive.html";
+        homepage = "https://elpa.gnu.org/devel/jarchive.html";
         license = lib.licenses.free;
       };
     }
@@ -4589,7 +4351,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/javaimp.html";
+        homepage = "https://elpa.gnu.org/devel/javaimp.html";
         license = lib.licenses.free;
       };
     }
@@ -4611,7 +4373,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/jgraph-mode.html";
+        homepage = "https://elpa.gnu.org/devel/jgraph-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -4620,24 +4382,20 @@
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
-      version = "1.9.0.20240708.212221";
+      version = "1.10.0.20240724.91709";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/jinx-1.9.0.20240708.212221.tar";
-        sha256 = "10lp9pnlxaxr1rblkg3996m6bvhdkqhc4my8gxbswxsv9djaw621";
+        url = "https://elpa.gnu.org/devel/jinx-1.10.0.20240724.91709.tar";
+        sha256 = "1pfx68hcd0gfs78kq2xwr34cq6p1fm6ab4kmmhalld87jkq11ss1";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/jinx.html";
+        homepage = "https://elpa.gnu.org/devel/jinx.html";
         license = lib.licenses.free;
       };
     }
@@ -4646,24 +4404,20 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "jit-spell";
       ename = "jit-spell";
-      version = "0.4.0.20240604.141707";
+      version = "0.4.0.20240810.110215";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/jit-spell-0.4.0.20240604.141707.tar";
-        sha256 = "0qz81zrqhdymir9kbmkyavb591abv2j5iz1in2y0v96hpilxfdw6";
+        url = "https://elpa.gnu.org/devel/jit-spell-0.4.0.20240810.110215.tar";
+        sha256 = "0k4icsk8wdshdza9mgdlfyg5ybnhkzdwjjkjq4s2g6d5h0ai1xzl";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/jit-spell.html";
+        homepage = "https://elpa.gnu.org/devel/jit-spell.html";
         license = lib.licenses.free;
       };
     }
@@ -4672,7 +4426,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4684,12 +4437,9 @@
         url = "https://elpa.gnu.org/devel/js2-mode-20231224.0.20240418.608.tar";
         sha256 = "0l0pcq8v2mnig6jb2qamnm3ih37bl0vlknzqkp3vsznlasjm5srj";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/js2-mode.html";
+        homepage = "https://elpa.gnu.org/devel/js2-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -4697,7 +4447,6 @@
   json-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4709,9 +4458,9 @@
         url = "https://elpa.gnu.org/devel/json-mode-0.2.0.20221221.80401.tar";
         sha256 = "0hr0dqnz3c9bc78k3nnwrhwqhgyjq1qpnjfa7wd9bsla3gfp88hk";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/json-mode.html";
+        homepage = "https://elpa.gnu.org/devel/json-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -4719,21 +4468,20 @@
   jsonrpc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "jsonrpc";
       ename = "jsonrpc";
-      version = "1.0.25.0.20240616.203826";
+      version = "1.0.25.0.20240720.4208";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/jsonrpc-1.0.25.0.20240616.203826.tar";
-        sha256 = "0jkhhds21vw4i03ya8lflkkh0yaqxqhj49zdzb1l7wgsb499hhya";
+        url = "https://elpa.gnu.org/devel/jsonrpc-1.0.25.0.20240720.4208.tar";
+        sha256 = "0r5aw8w5qxf2kqxh4x4q1lyhci2cbcxf31shshagf16zpcm71qz3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/jsonrpc.html";
+        homepage = "https://elpa.gnu.org/devel/jsonrpc.html";
         license = lib.licenses.free;
       };
     }
@@ -4754,7 +4502,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/jumpc.html";
+        homepage = "https://elpa.gnu.org/devel/jumpc.html";
         license = lib.licenses.free;
       };
     }
@@ -4762,7 +4510,6 @@
   kind-icon = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       svg-lib,
@@ -4770,17 +4517,14 @@
     elpaBuild {
       pname = "kind-icon";
       ename = "kind-icon";
-      version = "0.2.2.0.20240321.120430";
+      version = "0.2.2.0.20240717.130344";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/kind-icon-0.2.2.0.20240321.120430.tar";
-        sha256 = "1cwp2cc2qy36s4zz6arfr760a9x77h0cj42q6a0s32l56sddh7ws";
+        url = "https://elpa.gnu.org/devel/kind-icon-0.2.2.0.20240717.130344.tar";
+        sha256 = "1rp4fx1ygwaz4sd26xkp3iz008dwg430dx7xzdba0prycdc9kh7f";
       };
-      packageRequires = [
-        emacs
-        svg-lib
-      ];
+      packageRequires = [ svg-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/kind-icon.html";
+        homepage = "https://elpa.gnu.org/devel/kind-icon.html";
         license = lib.licenses.free;
       };
     }
@@ -4788,7 +4532,6 @@
   kiwix = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       request,
@@ -4801,12 +4544,9 @@
         url = "https://elpa.gnu.org/devel/kiwix-1.1.5.0.20220316.84759.tar";
         sha256 = "0pi543y1gzkhi9chzwfmp9is8jnp31wx69m9355afrvxdncq6gna";
       };
-      packageRequires = [
-        emacs
-        request
-      ];
+      packageRequires = [ request ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/kiwix.html";
+        homepage = "https://elpa.gnu.org/devel/kiwix.html";
         license = lib.licenses.free;
       };
     }
@@ -4814,7 +4554,6 @@
   kmb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4826,9 +4565,30 @@
         url = "https://elpa.gnu.org/devel/kmb-0.1.0.20221221.80420.tar";
         sha256 = "00zqrfh1nqn01azmkd2gy3il48h1sddp6addj9yfq4kwd7ylhym5";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/devel/kmb.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
+  kubed = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "kubed";
+      ename = "kubed";
+      version = "0.3.2.0.20240815.172320";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/devel/kubed-0.3.2.0.20240815.172320.tar";
+        sha256 = "0rzf1vyzmxm36w1ljxc09adqrp2w8bn0bn5gk5k0z4vy3r5yysj6";
+      };
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/kmb.html";
+        homepage = "https://elpa.gnu.org/devel/kubed.html";
         license = lib.licenses.free;
       };
     }
@@ -4849,7 +4609,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/landmark.html";
+        homepage = "https://elpa.gnu.org/devel/landmark.html";
         license = lib.licenses.free;
       };
     }
@@ -4858,7 +4618,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       transient,
@@ -4873,11 +4632,10 @@
       };
       packageRequires = [
         auctex
-        emacs
         transient
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/latex-table-wizard.html";
+        homepage = "https://elpa.gnu.org/devel/latex-table-wizard.html";
         license = lib.licenses.free;
       };
     }
@@ -4885,7 +4643,6 @@
   leaf = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4897,9 +4654,9 @@
         url = "https://elpa.gnu.org/devel/leaf-4.5.5.0.20230803.74443.tar";
         sha256 = "1xkqwkkk3k5k3lg10amh2lvric2xcqd35ad30c0jyvzn9fsxkbn0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/leaf.html";
+        homepage = "https://elpa.gnu.org/devel/leaf.html";
         license = lib.licenses.free;
       };
     }
@@ -4908,7 +4665,6 @@
     {
       dash,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       m-buffer,
@@ -4923,11 +4679,10 @@
       };
       packageRequires = [
         dash
-        emacs
         m-buffer
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/lentic.html";
+        homepage = "https://elpa.gnu.org/devel/lentic.html";
         license = lib.licenses.free;
       };
     }
@@ -4953,7 +4708,7 @@
         web-server
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/lentic-server.html";
+        homepage = "https://elpa.gnu.org/devel/lentic-server.html";
         license = lib.licenses.free;
       };
     }
@@ -4961,7 +4716,6 @@
   let-alist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -4973,9 +4727,9 @@
         url = "https://elpa.gnu.org/devel/let-alist-1.0.6.0.20240102.14710.tar";
         sha256 = "1iyw8kaqgd5kmfzyzcmrnaa40bn6azvhlmsppnvfnwxgslcjgp1p";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/let-alist.html";
+        homepage = "https://elpa.gnu.org/devel/let-alist.html";
         license = lib.licenses.free;
       };
     }
@@ -4996,7 +4750,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/lex.html";
+        homepage = "https://elpa.gnu.org/devel/lex.html";
         license = lib.licenses.free;
       };
     }
@@ -5004,21 +4758,20 @@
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
-      version = "1.0.0.0.20240117.24849";
+      version = "1.1.0.0.20240805.61912";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/lin-1.0.0.0.20240117.24849.tar";
-        sha256 = "1yjqq1zzv0a7ydhjjh7ycgwd8fzlkvza3m8dm9wa45lqljf5ysim";
+        url = "https://elpa.gnu.org/devel/lin-1.1.0.0.20240805.61912.tar";
+        sha256 = "1r7l28h60cv3ba361rq1r6ksf8401q147j4n76q6d51w4v0gvjfm";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/lin.html";
+        homepage = "https://elpa.gnu.org/devel/lin.html";
         license = lib.licenses.free;
       };
     }
@@ -5026,7 +4779,6 @@
   listen = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       persist,
@@ -5037,20 +4789,19 @@
     elpaBuild {
       pname = "listen";
       ename = "listen";
-      version = "0.10pre0.20240419.165028";
+      version = "0.10pre0.20240818.210429";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/listen-0.10pre0.20240419.165028.tar";
-        sha256 = "1bmjnigb4ly14i3n7wgd0jx4k0g06cf2n3dapfdwlv80bi57x20a";
+        url = "https://elpa.gnu.org/devel/listen-0.10pre0.20240818.210429.tar";
+        sha256 = "1cww04hcna6biv9928xrfwh6vxhp8n66z3ws1xckg08wj18apnwv";
       };
       packageRequires = [
-        emacs
         persist
         taxy
         taxy-magit-section
         transient
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/listen.html";
+        homepage = "https://elpa.gnu.org/devel/listen.html";
         license = lib.licenses.free;
       };
     }
@@ -5058,7 +4809,6 @@
   literate-scratch = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5070,9 +4820,9 @@
         url = "https://elpa.gnu.org/devel/literate-scratch-1.0.0.20240621.41043.tar";
         sha256 = "0k1vgb1pmrdhq0mlvrpgdsamqfbhvrjwm2jgixla82j7814zzckq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/literate-scratch.html";
+        homepage = "https://elpa.gnu.org/devel/literate-scratch.html";
         license = lib.licenses.free;
       };
     }
@@ -5080,7 +4830,6 @@
   llm = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       plz,
@@ -5088,17 +4837,14 @@
     elpaBuild {
       pname = "llm";
       ename = "llm";
-      version = "0.16.1.0.20240706.201250";
+      version = "0.17.1.0.20240817.163032";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/llm-0.16.1.0.20240706.201250.tar";
-        sha256 = "0kx90fqdsp762774f07jb4m9vr4lnimls45g4a16rq7xy783cd57";
+        url = "https://elpa.gnu.org/devel/llm-0.17.1.0.20240817.163032.tar";
+        sha256 = "13c6fr5xjiynya6dx39bp5zs9q0csq98a92nb8mg4bdx6lkldqaa";
       };
-      packageRequires = [
-        emacs
-        plz
-      ];
+      packageRequires = [ plz ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/llm.html";
+        homepage = "https://elpa.gnu.org/devel/llm.html";
         license = lib.licenses.free;
       };
     }
@@ -5107,7 +4853,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5119,12 +4864,9 @@
         url = "https://elpa.gnu.org/devel/lmc-1.4.0.20230105.113402.tar";
         sha256 = "0ldwr9gw0bkcj43w5x84qwq2gvv2nr53711wlh42zawh0dyhm8h7";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/lmc.html";
+        homepage = "https://elpa.gnu.org/devel/lmc.html";
         license = lib.licenses.free;
       };
     }
@@ -5146,7 +4888,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/load-dir.html";
+        homepage = "https://elpa.gnu.org/devel/load-dir.html";
         license = lib.licenses.free;
       };
     }
@@ -5167,7 +4909,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/load-relative.html";
+        homepage = "https://elpa.gnu.org/devel/load-relative.html";
         license = lib.licenses.free;
       };
     }
@@ -5188,7 +4930,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/loc-changes.html";
+        homepage = "https://elpa.gnu.org/devel/loc-changes.html";
         license = lib.licenses.free;
       };
     }
@@ -5196,7 +4938,6 @@
   loccur = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5208,9 +4949,9 @@
         url = "https://elpa.gnu.org/devel/loccur-1.2.5.0.20240610.183057.tar";
         sha256 = "1apir3ijix4pkrv8q30xxqbiwvj78vp3y68ffq18fcwiww0gkavf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/loccur.html";
+        homepage = "https://elpa.gnu.org/devel/loccur.html";
         license = lib.licenses.free;
       };
     }
@@ -5218,7 +4959,6 @@
   logos = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5230,9 +4970,9 @@
         url = "https://elpa.gnu.org/devel/logos-1.1.1.0.20240224.55443.tar";
         sha256 = "1zr2g2bj2xkjwj509vijqdqhx1dgmbr73i605677hjw01d2skch3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/logos.html";
+        homepage = "https://elpa.gnu.org/devel/logos.html";
         license = lib.licenses.free;
       };
     }
@@ -5240,7 +4980,6 @@
   luwak = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5252,9 +4991,9 @@
         url = "https://elpa.gnu.org/devel/luwak-1.0.0.0.20221125.50733.tar";
         sha256 = "0b4kxq5im8gvg1zg12b8ii62w0vsf3gacimwd603srfc5l1rbvcw";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/luwak.html";
+        homepage = "https://elpa.gnu.org/devel/luwak.html";
         license = lib.licenses.free;
       };
     }
@@ -5275,7 +5014,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/lv.html";
+        homepage = "https://elpa.gnu.org/devel/lv.html";
         license = lib.licenses.free;
       };
     }
@@ -5297,7 +5036,7 @@
       };
       packageRequires = [ seq ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/m-buffer.html";
+        homepage = "https://elpa.gnu.org/devel/m-buffer.html";
         license = lib.licenses.free;
       };
     }
@@ -5305,7 +5044,6 @@
   map = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5317,9 +5055,9 @@
         url = "https://elpa.gnu.org/devel/map-3.3.1.0.20240221.84915.tar";
         sha256 = "0cmxxgxi7nsgbx4a94pxhn4y6qddp14crfl2250nk6a1h17zvsnn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/map.html";
+        homepage = "https://elpa.gnu.org/devel/map.html";
         license = lib.licenses.free;
       };
     }
@@ -5328,24 +5066,20 @@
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
-      version = "1.6.0.20240710.95347";
+      version = "1.7.0.20240818.101722";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/marginalia-1.6.0.20240710.95347.tar";
-        sha256 = "1943srwzm6w4ixcb48d968pbf4hs3y3rwcmcnryh8az2q3j6sqgm";
+        url = "https://elpa.gnu.org/devel/marginalia-1.7.0.20240818.101722.tar";
+        sha256 = "1pvr1sr97hbibbpypvp82z85l0g4pmr3mm0qqynv5g5rfb51k53k";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/marginalia.html";
+        homepage = "https://elpa.gnu.org/devel/marginalia.html";
         license = lib.licenses.free;
       };
     }
@@ -5366,7 +5100,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/markchars.html";
+        homepage = "https://elpa.gnu.org/devel/markchars.html";
         license = lib.licenses.free;
       };
     }
@@ -5387,7 +5121,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/math-symbol-lists.html";
+        homepage = "https://elpa.gnu.org/devel/math-symbol-lists.html";
         license = lib.licenses.free;
       };
     }
@@ -5395,7 +5129,6 @@
   mct = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5407,9 +5140,9 @@
         url = "https://elpa.gnu.org/devel/mct-1.0.0.0.20240429.72524.tar";
         sha256 = "07nb0y0ld6x2j5g1a0sjm5ihck41xkk55p5hm5279ddjklcp8p6a";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/mct.html";
+        homepage = "https://elpa.gnu.org/devel/mct.html";
         license = lib.licenses.free;
       };
     }
@@ -5430,7 +5163,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/memory-usage.html";
+        homepage = "https://elpa.gnu.org/devel/memory-usage.html";
         license = lib.licenses.free;
       };
     }
@@ -5452,7 +5185,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/metar.html";
+        homepage = "https://elpa.gnu.org/devel/metar.html";
         license = lib.licenses.free;
       };
     }
@@ -5460,7 +5193,6 @@
   midi-kbd = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5472,9 +5204,9 @@
         url = "https://elpa.gnu.org/devel/midi-kbd-0.2.0.20221221.80736.tar";
         sha256 = "0fz9r0y3qdnaq9wi00151xzqh3ygwcfw6yl32cs1vaaxv2czkjai";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/midi-kbd.html";
+        homepage = "https://elpa.gnu.org/devel/midi-kbd.html";
         license = lib.licenses.free;
       };
     }
@@ -5483,7 +5215,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5495,12 +5226,9 @@
         url = "https://elpa.gnu.org/devel/mines-1.6.0.20201130.184335.tar";
         sha256 = "0vl93im89fg72wpcqdhg1x2l4iybznh6gjvpkr1i29y05fsx2aad";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/mines.html";
+        homepage = "https://elpa.gnu.org/devel/mines.html";
         license = lib.licenses.free;
       };
     }
@@ -5508,7 +5236,6 @@
   minibuffer-header = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5520,9 +5247,9 @@
         url = "https://elpa.gnu.org/devel/minibuffer-header-0.5.0.20220921.71345.tar";
         sha256 = "1s77h5s2abpm75k57zcp1s525qs74sdm6vpzlkvqjz8lpn8zkkp0";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/minibuffer-header.html";
+        homepage = "https://elpa.gnu.org/devel/minibuffer-header.html";
         license = lib.licenses.free;
       };
     }
@@ -5543,7 +5270,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/minibuffer-line.html";
+        homepage = "https://elpa.gnu.org/devel/minibuffer-line.html";
         license = lib.licenses.free;
       };
     }
@@ -5564,7 +5291,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/minimap.html";
+        homepage = "https://elpa.gnu.org/devel/minimap.html";
         license = lib.licenses.free;
       };
     }
@@ -5573,7 +5300,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5585,12 +5311,9 @@
         url = "https://elpa.gnu.org/devel/mmm-mode-0.5.11.0.20240222.42825.tar";
         sha256 = "037g19hdya14q7wivdcw8h7wyx8lb8pw5waya3ak435cyfmpg1a7";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/mmm-mode.html";
+        homepage = "https://elpa.gnu.org/devel/mmm-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -5598,21 +5321,20 @@
   modus-themes = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "modus-themes";
       ename = "modus-themes";
-      version = "4.4.0.0.20240709.63840";
+      version = "4.4.0.0.20240811.50238";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/modus-themes-4.4.0.0.20240709.63840.tar";
-        sha256 = "19yys9lkfsrcbib4rd0ph8d1a3698bih0ghihpb7i1mxy2x0dxwj";
+        url = "https://elpa.gnu.org/devel/modus-themes-4.4.0.0.20240811.50238.tar";
+        sha256 = "1bmjhjgj44h4g7fg1m937s5l3rf565kczi3jmm4yc7hhh50k1had";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/modus-themes.html";
+        homepage = "https://elpa.gnu.org/devel/modus-themes.html";
         license = lib.licenses.free;
       };
     }
@@ -5620,7 +5342,6 @@
   mpdired = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5632,9 +5353,9 @@
         url = "https://elpa.gnu.org/devel/mpdired-2.0.20240614.95804.tar";
         sha256 = "0xjfabyc3da6270gapx4cnqc71mxx518jnf7xmi2mz9hpq1202n3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/mpdired.html";
+        homepage = "https://elpa.gnu.org/devel/mpdired.html";
         license = lib.licenses.free;
       };
     }
@@ -5655,7 +5376,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/multi-mode.html";
+        homepage = "https://elpa.gnu.org/devel/multi-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -5677,7 +5398,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/multishell.html";
+        homepage = "https://elpa.gnu.org/devel/multishell.html";
         license = lib.licenses.free;
       };
     }
@@ -5698,7 +5419,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/muse.html";
+        homepage = "https://elpa.gnu.org/devel/muse.html";
         license = lib.licenses.free;
       };
     }
@@ -5706,7 +5427,6 @@
   myers = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5718,9 +5438,9 @@
         url = "https://elpa.gnu.org/devel/myers-0.1.0.20221221.80834.tar";
         sha256 = "11nwn1nysr09r1701cd3wvkzn01s19l6lla0f33vqm66ahj9yldh";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/myers.html";
+        homepage = "https://elpa.gnu.org/devel/myers.html";
         license = lib.licenses.free;
       };
     }
@@ -5741,7 +5461,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nadvice.html";
+        homepage = "https://elpa.gnu.org/devel/nadvice.html";
         license = lib.licenses.free;
       };
     }
@@ -5749,7 +5469,6 @@
   nameless = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5761,9 +5480,9 @@
         url = "https://elpa.gnu.org/devel/nameless-1.0.2.0.20230112.95905.tar";
         sha256 = "1b44w8jkqqsi995a2daw05ks64njlgpkab6m3iy3lx3v8fggjahp";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nameless.html";
+        homepage = "https://elpa.gnu.org/devel/nameless.html";
         license = lib.licenses.free;
       };
     }
@@ -5772,7 +5491,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       nadvice,
@@ -5787,11 +5505,10 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         nadvice
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/names.html";
+        homepage = "https://elpa.gnu.org/devel/names.html";
         license = lib.licenses.free;
       };
     }
@@ -5799,7 +5516,6 @@
   nano-agenda = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5811,9 +5527,9 @@
         url = "https://elpa.gnu.org/devel/nano-agenda-0.3.0.20230417.100538.tar";
         sha256 = "1fhpic6zimk81a7w6m9hl6iw0vniz3pl775sxyg167ysn5sqsl2y";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nano-agenda.html";
+        homepage = "https://elpa.gnu.org/devel/nano-agenda.html";
         license = lib.licenses.free;
       };
     }
@@ -5821,7 +5537,6 @@
   nano-modeline = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5833,9 +5548,9 @@
         url = "https://elpa.gnu.org/devel/nano-modeline-1.1.0.0.20240429.102433.tar";
         sha256 = "0jlaqkrqn2x4fhlz57c94586xjqi1sb89p6py4j5r00669djwhrf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nano-modeline.html";
+        homepage = "https://elpa.gnu.org/devel/nano-modeline.html";
         license = lib.licenses.free;
       };
     }
@@ -5843,7 +5558,6 @@
   nano-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5855,9 +5569,9 @@
         url = "https://elpa.gnu.org/devel/nano-theme-0.3.4.0.20240624.80231.tar";
         sha256 = "1h2sifcl26av1lzzmngb2svl23hchjnzd8aaszkxxwh34wg1cgnk";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nano-theme.html";
+        homepage = "https://elpa.gnu.org/devel/nano-theme.html";
         license = lib.licenses.free;
       };
     }
@@ -5865,7 +5579,6 @@
   nftables-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5877,9 +5590,9 @@
         url = "https://elpa.gnu.org/devel/nftables-mode-1.1.0.20221221.80909.tar";
         sha256 = "149qz88wlapln0b8d9mcmj630vyh2ha65hqb46yrf08fch992cpx";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nftables-mode.html";
+        homepage = "https://elpa.gnu.org/devel/nftables-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -5887,7 +5600,6 @@
   nhexl-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5899,9 +5611,9 @@
         url = "https://elpa.gnu.org/devel/nhexl-mode-1.5.0.20221215.152407.tar";
         sha256 = "0bdw6lycm1hclz3qzckcpnssrd4i52051dzbs87f9sv6f6v31373";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nhexl-mode.html";
+        homepage = "https://elpa.gnu.org/devel/nhexl-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -5922,7 +5634,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/nlinum.html";
+        homepage = "https://elpa.gnu.org/devel/nlinum.html";
         license = lib.licenses.free;
       };
     }
@@ -5943,7 +5655,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/notes-mode.html";
+        homepage = "https://elpa.gnu.org/devel/notes-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -5951,7 +5663,6 @@
   notmuch-indicator = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -5963,9 +5674,9 @@
         url = "https://elpa.gnu.org/devel/notmuch-indicator-1.2.0.0.20240511.94138.tar";
         sha256 = "0f1bq1mbjiy1akqml3fb85xz5923j3w2dz4p6yij3kfb5cks42d1";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/notmuch-indicator.html";
+        homepage = "https://elpa.gnu.org/devel/notmuch-indicator.html";
         license = lib.licenses.free;
       };
     }
@@ -5986,7 +5697,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ntlm.html";
+        homepage = "https://elpa.gnu.org/devel/ntlm.html";
         license = lib.licenses.free;
       };
     }
@@ -6007,7 +5718,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/num3-mode.html";
+        homepage = "https://elpa.gnu.org/devel/num3-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -6033,7 +5744,7 @@
         nadvice
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/oauth2.html";
+        homepage = "https://elpa.gnu.org/devel/oauth2.html";
         license = lib.licenses.free;
       };
     }
@@ -6054,7 +5765,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ob-asymptote.html";
+        homepage = "https://elpa.gnu.org/devel/ob-asymptote.html";
         license = lib.licenses.free;
       };
     }
@@ -6075,7 +5786,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ob-haxe.html";
+        homepage = "https://elpa.gnu.org/devel/ob-haxe.html";
         license = lib.licenses.free;
       };
     }
@@ -6084,7 +5795,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6096,12 +5806,9 @@
         url = "https://elpa.gnu.org/devel/objed-0.8.3.0.20201002.84752.tar";
         sha256 = "1fjcl2gm4675l430rdr2lihsj13n24pi9zwjfqvsm4bnqbx9ywiz";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/objed.html";
+        homepage = "https://elpa.gnu.org/devel/objed.html";
         license = lib.licenses.free;
       };
     }
@@ -6122,7 +5829,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/omn-mode.html";
+        homepage = "https://elpa.gnu.org/devel/omn-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -6144,7 +5851,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/on-screen.html";
+        homepage = "https://elpa.gnu.org/devel/on-screen.html";
         license = lib.licenses.free;
       };
     }
@@ -6152,43 +5859,42 @@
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
-      version = "1.0.1.0.20230325.141904";
+      version = "1.0.2.0.20240726.81226";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/openpgp-1.0.1.0.20230325.141904.tar";
-        sha256 = "012svyzmr4rwi2a1v99klyjnwrrfqz8jd053f9xjfm44payfafkg";
+        url = "https://elpa.gnu.org/devel/openpgp-1.0.2.0.20240726.81226.tar";
+        sha256 = "0yxvzc0jbkgx9hvd57cicmw38bm178w0ahqqa6fvxn55i4ssgmjs";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/openpgp.html";
+        homepage = "https://elpa.gnu.org/devel/openpgp.html";
         license = lib.licenses.free;
       };
     }
   ) { };
   orderless = callPackage (
     {
+      compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "orderless";
       ename = "orderless";
-      version = "1.1.0.20240711.200241";
+      version = "1.1.0.20240717.75820";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/orderless-1.1.0.20240711.200241.tar";
-        sha256 = "04ambf76p24z45b5zswbqprbvy31vdg48mk36dmd85apl0myvi95";
+        url = "https://elpa.gnu.org/devel/orderless-1.1.0.20240717.75820.tar";
+        sha256 = "0x54jhhxm1j8hbxhwpn5ws3dcg20bszpwm7qhqg3hk1jf3f9xp61";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/orderless.html";
+        homepage = "https://elpa.gnu.org/devel/orderless.html";
         license = lib.licenses.free;
       };
     }
@@ -6196,21 +5902,20 @@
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
-      version = "9.8pre0.20240712.111340";
+      version = "9.8pre0.20240818.102310";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/org-9.8pre0.20240712.111340.tar";
-        sha256 = "1nqx0kvmxf7prfip30l1br9gl2s7bmcacds5ifafawywnc720jl6";
+        url = "https://elpa.gnu.org/devel/org-9.8pre0.20240818.102310.tar";
+        sha256 = "0mcisziws7nx445csnz6q89gwm4q2fxy4ddz1d4dixqsj4r1pkdj";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org.html";
+        homepage = "https://elpa.gnu.org/devel/org.html";
         license = lib.licenses.free;
       };
     }
@@ -6218,7 +5923,6 @@
   org-contacts = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6226,17 +5930,14 @@
     elpaBuild {
       pname = "org-contacts";
       ename = "org-contacts";
-      version = "1.1.0.20240609.105801";
+      version = "1.1.0.20240807.73345";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/org-contacts-1.1.0.20240609.105801.tar";
-        sha256 = "1rx5lnn151wn42zpnrr64g1qn5lvk0syfqm2v4h58np7lsf10c2y";
+        url = "https://elpa.gnu.org/devel/org-contacts-1.1.0.20240807.73345.tar";
+        sha256 = "1j0qwzhxaj1499qk0bjfvvgywi34v7p9cmpc585kxcanb8g1lvg2";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-contacts.html";
+        homepage = "https://elpa.gnu.org/devel/org-contacts.html";
         license = lib.licenses.free;
       };
     }
@@ -6244,7 +5945,6 @@
   org-edna = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6259,12 +5959,11 @@
         sha256 = "043pb34ai8rj515zgbw5nq5x3mkiyqcnk25787qc3mbddi9n9hwq";
       };
       packageRequires = [
-        emacs
         org
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-edna.html";
+        homepage = "https://elpa.gnu.org/devel/org-edna.html";
         license = lib.licenses.free;
       };
     }
@@ -6272,7 +5971,6 @@
   org-jami-bot = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       jami-bot,
       lib,
@@ -6285,12 +5983,9 @@
         url = "https://elpa.gnu.org/devel/org-jami-bot-0.0.5.0.20240204.184749.tar";
         sha256 = "1zl9xblhppqwddizf7s7l9d4qzcr8d6vgvjwmiw4wvb4lpyba9r4";
       };
-      packageRequires = [
-        emacs
-        jami-bot
-      ];
+      packageRequires = [ jami-bot ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-jami-bot.html";
+        homepage = "https://elpa.gnu.org/devel/org-jami-bot.html";
         license = lib.licenses.free;
       };
     }
@@ -6299,24 +5994,20 @@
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
-      version = "1.3.0.20240708.215718";
+      version = "1.5.0.20240803.195206";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/org-modern-1.3.0.20240708.215718.tar";
-        sha256 = "1r3hk48781j375c307dp3mgb662nk223g6cqfbv72jhqbis7770g";
+        url = "https://elpa.gnu.org/devel/org-modern-1.5.0.20240803.195206.tar";
+        sha256 = "1nrry2zn7ldmbmsr0iznf4w01dhkc618ywbqbbz10ahhja509z2v";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-modern.html";
+        homepage = "https://elpa.gnu.org/devel/org-modern.html";
         license = lib.licenses.free;
       };
     }
@@ -6324,7 +6015,6 @@
   org-notify = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6336,9 +6026,9 @@
         url = "https://elpa.gnu.org/devel/org-notify-0.1.1.0.20231016.93952.tar";
         sha256 = "0pxm5pbmsf965daf3y7v5x6ca8ddi2a9d4lm04ky3113zz5ay95d";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-notify.html";
+        homepage = "https://elpa.gnu.org/devel/org-notify.html";
         license = lib.licenses.free;
       };
     }
@@ -6347,7 +6037,6 @@
     {
       boxy,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6362,11 +6051,10 @@
       };
       packageRequires = [
         boxy
-        emacs
         org
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-real.html";
+        homepage = "https://elpa.gnu.org/devel/org-real.html";
         license = lib.licenses.free;
       };
     }
@@ -6374,7 +6062,6 @@
   org-remark = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6387,12 +6074,9 @@
         url = "https://elpa.gnu.org/devel/org-remark-1.2.2.0.20240629.103632.tar";
         sha256 = "1jhqnrg8priqhs5g39jjgrnlh2bw2k0n39g3hk2m30vxbgyydqbm";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-remark.html";
+        homepage = "https://elpa.gnu.org/devel/org-remark.html";
         license = lib.licenses.free;
       };
     }
@@ -6400,7 +6084,6 @@
   org-transclusion = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6413,12 +6096,9 @@
         url = "https://elpa.gnu.org/devel/org-transclusion-1.4.0.0.20240520.170949.tar";
         sha256 = "15i8my50y1m44rhk06rfs6bwlc3mavb73bjysg3wp1j132m2dcrl";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-transclusion.html";
+        homepage = "https://elpa.gnu.org/devel/org-transclusion.html";
         license = lib.licenses.free;
       };
     }
@@ -6426,7 +6106,6 @@
   org-translate = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       org,
@@ -6439,12 +6118,9 @@
         url = "https://elpa.gnu.org/devel/org-translate-0.1.4.0.20220312.90634.tar";
         sha256 = "1fq0h0q5nh92dc9vgp7nmqyz2nl0byd2v6vl5k2lk3rlmbx7jnkz";
       };
-      packageRequires = [
-        emacs
-        org
-      ];
+      packageRequires = [ org ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/org-translate.html";
+        homepage = "https://elpa.gnu.org/devel/org-translate.html";
         license = lib.licenses.free;
       };
     }
@@ -6452,7 +6128,6 @@
   orgalist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6464,9 +6139,9 @@
         url = "https://elpa.gnu.org/devel/orgalist-1.16.0.20240618.91747.tar";
         sha256 = "0kw1iasyg5j1kghwb952rah040qhybhycsmgk8y0rfk382ra3a1i";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/orgalist.html";
+        homepage = "https://elpa.gnu.org/devel/orgalist.html";
         license = lib.licenses.free;
       };
     }
@@ -6487,7 +6162,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/osc.html";
+        homepage = "https://elpa.gnu.org/devel/osc.html";
         license = lib.licenses.free;
       };
     }
@@ -6496,24 +6171,20 @@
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
-      version = "1.3.0.20240708.215736";
+      version = "1.4.0.20240723.220720";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/osm-1.3.0.20240708.215736.tar";
-        sha256 = "12w8mgm7b3hg4h6yks0a1z2sy22b91gk5qsbs014ymq1z4mg38m3";
+        url = "https://elpa.gnu.org/devel/osm-1.4.0.20240723.220720.tar";
+        sha256 = "0z3ng8p5921haj0ynn6sfgsdssfmkz2gsm5ybrz9wanxznswrs9d";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/osm.html";
+        homepage = "https://elpa.gnu.org/devel/osm.html";
         license = lib.licenses.free;
       };
     }
@@ -6521,7 +6192,6 @@
   other-frame-window = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6533,9 +6203,9 @@
         url = "https://elpa.gnu.org/devel/other-frame-window-1.0.6.0.20221221.81352.tar";
         sha256 = "11fdg3nl1w4vm46477kwk6d6vz769q726iz5cwknbvjzj8an994s";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/other-frame-window.html";
+        homepage = "https://elpa.gnu.org/devel/other-frame-window.html";
         license = lib.licenses.free;
       };
     }
@@ -6543,7 +6213,6 @@
   pabbrev = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6555,9 +6224,9 @@
         url = "https://elpa.gnu.org/devel/pabbrev-4.3.0.0.20240617.162224.tar";
         sha256 = "0wkizis0wb6syy2lzp1mi2cn5znzangi1w18jcn5ra8k8xj66yp4";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/pabbrev.html";
+        homepage = "https://elpa.gnu.org/devel/pabbrev.html";
         license = lib.licenses.free;
       };
     }
@@ -6566,7 +6235,6 @@
     {
       async,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6578,12 +6246,9 @@
         url = "https://elpa.gnu.org/devel/paced-1.1.3.0.20190227.204125.tar";
         sha256 = "1ykjmv45kkfa569m8hpvya8a7wvkqrg9nbz28sbxmx79abm1bmmi";
       };
-      packageRequires = [
-        async
-        emacs
-      ];
+      packageRequires = [ async ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/paced.html";
+        homepage = "https://elpa.gnu.org/devel/paced.html";
         license = lib.licenses.free;
       };
     }
@@ -6592,7 +6257,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6604,12 +6268,9 @@
         url = "https://elpa.gnu.org/devel/parsec-0.1.3.0.20180729.171626.tar";
         sha256 = "0lhcj6cjgkq9ha85n0hqcm0ik7avfzw9f8zcklyivwn2bx80r7r7";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/parsec.html";
+        homepage = "https://elpa.gnu.org/devel/parsec.html";
         license = lib.licenses.free;
       };
     }
@@ -6617,7 +6278,6 @@
   parser-generator = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6629,9 +6289,9 @@
         url = "https://elpa.gnu.org/devel/parser-generator-0.2.1.0.20240220.204114.tar";
         sha256 = "1yb3wv183xii4rvj7asccg9cgkv061vprakcpdq99fgc9zdx0maq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/parser-generator.html";
+        homepage = "https://elpa.gnu.org/devel/parser-generator.html";
         license = lib.licenses.free;
       };
     }
@@ -6639,7 +6299,6 @@
   path-iterator = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6651,9 +6310,9 @@
         url = "https://elpa.gnu.org/devel/path-iterator-1.0.0.20221221.81414.tar";
         sha256 = "1ln9l9x6bj1sp7shc2iafn11yji6lsgm4fm1ji1kfp3my1zhqc40";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/path-iterator.html";
+        homepage = "https://elpa.gnu.org/devel/path-iterator.html";
         license = lib.licenses.free;
       };
     }
@@ -6661,7 +6320,6 @@
   peg = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6673,9 +6331,9 @@
         url = "https://elpa.gnu.org/devel/peg-1.0.1.0.20221221.81502.tar";
         sha256 = "0gc41pf2gy01bmjgx09c1kifi6pkhcm8jrbdx1ncblhix76ia4q4";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/peg.html";
+        homepage = "https://elpa.gnu.org/devel/peg.html";
         license = lib.licenses.free;
       };
     }
@@ -6683,7 +6341,6 @@
   perl-doc = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6695,9 +6352,9 @@
         url = "https://elpa.gnu.org/devel/perl-doc-0.81.0.20230805.210315.tar";
         sha256 = "0n129rcmn827payv0aqg8iz7dc7wg4rm27hvvw1wwj2k5x5vnd6r";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/perl-doc.html";
+        homepage = "https://elpa.gnu.org/devel/perl-doc.html";
         license = lib.licenses.free;
       };
     }
@@ -6705,21 +6362,20 @@
   persist = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "persist";
       ename = "persist";
-      version = "0.6.1.0.20240615.190609";
+      version = "0.6.1.0.20240801.14323";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/persist-0.6.1.0.20240615.190609.tar";
-        sha256 = "0qncm2q42y4xqijx468cpvbh841nw9fk27mm5zdc3l792i0i29y4";
+        url = "https://elpa.gnu.org/devel/persist-0.6.1.0.20240801.14323.tar";
+        sha256 = "05y2a66a9gzs2xn4skb7ralidfk01z49ac3hf51sznrlri3wikng";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/persist.html";
+        homepage = "https://elpa.gnu.org/devel/persist.html";
         license = lib.licenses.free;
       };
     }
@@ -6734,14 +6390,14 @@
     elpaBuild {
       pname = "phpinspect";
       ename = "phpinspect";
-      version = "0.0.20240322.152749";
+      version = "0.0.20240819.94625";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/phpinspect-0.0.20240322.152749.tar";
-        sha256 = "0060s1p60cqq0llx5m41iwqj1bxl98c444kyhfvdvx3c7z5dapmp";
+        url = "https://elpa.gnu.org/devel/phpinspect-0.0.20240819.94625.tar";
+        sha256 = "1xmyhfzl04aq82a1880p9l7m0az3267amz2qi0a36p5pxcnshz7z";
       };
       packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/phpinspect.html";
+        homepage = "https://elpa.gnu.org/devel/phpinspect.html";
         license = lib.licenses.free;
       };
     }
@@ -6749,7 +6405,6 @@
   phps-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6761,9 +6416,9 @@
         url = "https://elpa.gnu.org/devel/phps-mode-0.4.49.0.20240424.65247.tar";
         sha256 = "03xz1ig3zsbwixa4hkh7g9ihjxlw2jmzydqldkvjsyv1yhyyf2j4";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/phps-mode.html";
+        homepage = "https://elpa.gnu.org/devel/phps-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -6784,7 +6439,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/pinentry.html";
+        homepage = "https://elpa.gnu.org/devel/pinentry.html";
         license = lib.licenses.free;
       };
     }
@@ -6792,21 +6447,20 @@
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
-      version = "0.9.0.20240610.142147";
+      version = "0.10pre0.20240816.164727";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/plz-0.9.0.20240610.142147.tar";
-        sha256 = "1jbm07jw7kw2s57q4d0l6r8zxwjj1mi9kx37ppdqv28dbjmbln1r";
+        url = "https://elpa.gnu.org/devel/plz-0.10pre0.20240816.164727.tar";
+        sha256 = "13rimqccllasx5zvb5hm3mkcnhwzy2b2fp5p3klv4xz0szf1981k";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/plz.html";
+        homepage = "https://elpa.gnu.org/devel/plz.html";
         license = lib.licenses.free;
       };
     }
@@ -6814,25 +6468,21 @@
   plz-event-source = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
-      plz,
+      plz-media-type,
     }:
     elpaBuild {
       pname = "plz-event-source";
       ename = "plz-event-source";
-      version = "0.1pre0.20240607.160859";
+      version = "0.1.1.0.20240814.73632";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/plz-event-source-0.1pre0.20240607.160859.tar";
-        sha256 = "02wv00dij35crkff82plxlkwgninjnllpc44lq0ynxwk1lgx3q5a";
+        url = "https://elpa.gnu.org/devel/plz-event-source-0.1.1.0.20240814.73632.tar";
+        sha256 = "1bcmc2wribnhvkp0yg57k8xvdbi2hp39jmvapjfpy6hhs1c5j7n9";
       };
-      packageRequires = [
-        emacs
-        plz
-      ];
+      packageRequires = [ plz-media-type ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/plz-event-source.html";
+        homepage = "https://elpa.gnu.org/devel/plz-event-source.html";
         license = lib.licenses.free;
       };
     }
@@ -6840,7 +6490,6 @@
   plz-media-type = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       plz,
@@ -6848,17 +6497,14 @@
     elpaBuild {
       pname = "plz-media-type";
       ename = "plz-media-type";
-      version = "0.1pre0.20240607.134302";
+      version = "0.2.1.0.20240814.73530";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/plz-media-type-0.1pre0.20240607.134302.tar";
-        sha256 = "1q6a4yyy339l2crc24mssxansmpmhq401h3mcqkzkcw60xh9wsr8";
+        url = "https://elpa.gnu.org/devel/plz-media-type-0.2.1.0.20240814.73530.tar";
+        sha256 = "0lw95balq4zasj7q2ck1fmbkzs8rkasaqsda3aj859y3zdsqlqkd";
       };
-      packageRequires = [
-        emacs
-        plz
-      ];
+      packageRequires = [ plz ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/plz-media-type.html";
+        homepage = "https://elpa.gnu.org/devel/plz-media-type.html";
         license = lib.licenses.free;
       };
     }
@@ -6866,7 +6512,6 @@
   plz-see = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       plz,
@@ -6879,12 +6524,9 @@
         url = "https://elpa.gnu.org/devel/plz-see-0.1.0.20231101.73512.tar";
         sha256 = "09ibjvd9wvndrygnfq0jic7m9bk6v490rk1k3b4qjvv5xfvsvvhq";
       };
-      packageRequires = [
-        emacs
-        plz
-      ];
+      packageRequires = [ plz ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/plz-see.html";
+        homepage = "https://elpa.gnu.org/devel/plz-see.html";
         license = lib.licenses.free;
       };
     }
@@ -6892,7 +6534,6 @@
   poke = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6904,9 +6545,9 @@
         url = "https://elpa.gnu.org/devel/poke-3.2.0.20230517.100500.tar";
         sha256 = "0p12szh563vynl7h9j55v7373g43fhmsy03iibvnywaira4arw5l";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/poke.html";
+        homepage = "https://elpa.gnu.org/devel/poke.html";
         license = lib.licenses.free;
       };
     }
@@ -6927,7 +6568,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/poke-mode.html";
+        homepage = "https://elpa.gnu.org/devel/poke-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -6948,7 +6589,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/poker.html";
+        homepage = "https://elpa.gnu.org/devel/poker.html";
         license = lib.licenses.free;
       };
     }
@@ -6956,7 +6597,6 @@
   polymode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6968,9 +6608,9 @@
         url = "https://elpa.gnu.org/devel/polymode-0.2.2.0.20230317.121821.tar";
         sha256 = "17dl20fzn15km0d2ypsrzij247yjr3nx5lk1sn5hwr3dvsapvagz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/polymode.html";
+        homepage = "https://elpa.gnu.org/devel/polymode.html";
         license = lib.licenses.free;
       };
     }
@@ -6978,7 +6618,6 @@
   popper = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -6990,9 +6629,9 @@
         url = "https://elpa.gnu.org/devel/popper-0.4.6.0.20240701.211603.tar";
         sha256 = "0jhcpz0y5girsqqfliyg3a4h798hz316i813qdhz1s1xivpd91pk";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/popper.html";
+        homepage = "https://elpa.gnu.org/devel/popper.html";
         license = lib.licenses.free;
       };
     }
@@ -7000,7 +6639,6 @@
   posframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7012,9 +6650,9 @@
         url = "https://elpa.gnu.org/devel/posframe-1.4.3.0.20240703.35906.tar";
         sha256 = "19jwqgrns7i7dpyb83p7b07qbxw2w50vzcr722i1kzz0nrjl30dj";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/posframe.html";
+        homepage = "https://elpa.gnu.org/devel/posframe.html";
         license = lib.licenses.free;
       };
     }
@@ -7022,7 +6660,6 @@
   pq = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7034,9 +6671,9 @@
         url = "https://elpa.gnu.org/devel/pq-0.2.0.20240317.135839.tar";
         sha256 = "0hva6d8iqqdvnllm7cssxrmn21alcb2aa4d6874bqdfqjij2hw1z";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/pq.html";
+        homepage = "https://elpa.gnu.org/devel/pq.html";
         license = lib.licenses.free;
       };
     }
@@ -7057,7 +6694,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/prefixed-core.html";
+        homepage = "https://elpa.gnu.org/devel/prefixed-core.html";
         license = lib.licenses.free;
       };
     }
@@ -7066,24 +6703,20 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "preview-auto";
       ename = "preview-auto";
-      version = "0.3.0.20240629.205058";
+      version = "0.3.0.20240818.113948";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/preview-auto-0.3.0.20240629.205058.tar";
-        sha256 = "12qmpx9lamxkwkvximygqkczyvwxv6dn8zyv8x55v2qiav0vcp1r";
+        url = "https://elpa.gnu.org/devel/preview-auto-0.3.0.20240818.113948.tar";
+        sha256 = "1nr80nrzkq0pak5pinxz3v6j6kr879y35whaxn9q6as1c93aay9d";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/preview-auto.html";
+        homepage = "https://elpa.gnu.org/devel/preview-auto.html";
         license = lib.licenses.free;
       };
     }
@@ -7092,7 +6725,6 @@
     {
       auctex,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7104,12 +6736,9 @@
         url = "https://elpa.gnu.org/devel/preview-tailor-0.2.0.20240617.174356.tar";
         sha256 = "17x74wzfi7kc08x1kwlzvsyiqmimxf77k58amskyg73l1iqmr8s8";
       };
-      packageRequires = [
-        auctex
-        emacs
-      ];
+      packageRequires = [ auctex ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/preview-tailor.html";
+        homepage = "https://elpa.gnu.org/devel/preview-tailor.html";
         license = lib.licenses.free;
       };
     }
@@ -7117,7 +6746,6 @@
   project = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xref,
@@ -7125,17 +6753,14 @@
     elpaBuild {
       pname = "project";
       ename = "project";
-      version = "0.11.1.0.20240614.152748";
+      version = "0.11.1.0.20240817.24032";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/project-0.11.1.0.20240614.152748.tar";
-        sha256 = "0izv7szsi3gqqafdjrqnpy3znsk1izr2zkcyc45jiyv5bafd76ik";
+        url = "https://elpa.gnu.org/devel/project-0.11.1.0.20240817.24032.tar";
+        sha256 = "1f29qrv2g772sgc4m1y2agm3hwz9fl06mpizak1kbx6ak8klw6zk";
       };
-      packageRequires = [
-        emacs
-        xref
-      ];
+      packageRequires = [ xref ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/project.html";
+        homepage = "https://elpa.gnu.org/devel/project.html";
         license = lib.licenses.free;
       };
     }
@@ -7156,7 +6781,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/psgml.html";
+        homepage = "https://elpa.gnu.org/devel/psgml.html";
         license = lib.licenses.free;
       };
     }
@@ -7177,7 +6802,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/pspp-mode.html";
+        homepage = "https://elpa.gnu.org/devel/pspp-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -7185,7 +6810,6 @@
   pulsar = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7197,9 +6821,9 @@
         url = "https://elpa.gnu.org/devel/pulsar-1.0.1.0.20240429.64508.tar";
         sha256 = "1ak3vphfw0rsm4rrqyg72zjjwm68ypwxbbif8fz31rnsp0n66f8n";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/pulsar.html";
+        homepage = "https://elpa.gnu.org/devel/pulsar.html";
         license = lib.licenses.free;
       };
     }
@@ -7208,7 +6832,6 @@
     {
       async,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xr,
@@ -7223,11 +6846,10 @@
       };
       packageRequires = [
         async
-        emacs
         xr
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/pyim.html";
+        homepage = "https://elpa.gnu.org/devel/pyim.html";
         license = lib.licenses.free;
       };
     }
@@ -7248,7 +6870,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/pyim-basedict.html";
+        homepage = "https://elpa.gnu.org/devel/pyim-basedict.html";
         license = lib.licenses.free;
       };
     }
@@ -7257,7 +6879,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -7272,11 +6893,10 @@
       };
       packageRequires = [
         compat
-        emacs
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/python.html";
+        homepage = "https://elpa.gnu.org/devel/python.html";
         license = lib.licenses.free;
       };
     }
@@ -7297,7 +6917,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/quarter-plane.html";
+        homepage = "https://elpa.gnu.org/devel/quarter-plane.html";
         license = lib.licenses.free;
       };
     }
@@ -7319,7 +6939,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/queue.html";
+        homepage = "https://elpa.gnu.org/devel/queue.html";
         license = lib.licenses.free;
       };
     }
@@ -7340,7 +6960,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rainbow-mode.html";
+        homepage = "https://elpa.gnu.org/devel/rainbow-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -7361,7 +6981,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rbit.html";
+        homepage = "https://elpa.gnu.org/devel/rbit.html";
         license = lib.licenses.free;
       };
     }
@@ -7369,7 +6989,6 @@
   rcirc-color = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7381,9 +7000,9 @@
         url = "https://elpa.gnu.org/devel/rcirc-color-0.4.5.0.20230414.195045.tar";
         sha256 = "1amlzg7njbmk1kbb569ygx2az7vd7py89z9aq9cmf5rm15hjsm59";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rcirc-color.html";
+        homepage = "https://elpa.gnu.org/devel/rcirc-color.html";
         license = lib.licenses.free;
       };
     }
@@ -7404,7 +7023,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rcirc-menu.html";
+        homepage = "https://elpa.gnu.org/devel/rcirc-menu.html";
         license = lib.licenses.free;
       };
     }
@@ -7412,7 +7031,6 @@
   rcirc-sqlite = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7424,9 +7042,9 @@
         url = "https://elpa.gnu.org/devel/rcirc-sqlite-1.0.2.0.20240606.194313.tar";
         sha256 = "0x8mxf03ri10wcm4sqmf2w7858lyxvhlq7d3a7dsblpkhiyaj3fm";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rcirc-sqlite.html";
+        homepage = "https://elpa.gnu.org/devel/rcirc-sqlite.html";
         license = lib.licenses.free;
       };
     }
@@ -7434,7 +7052,6 @@
   realgud = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7450,13 +7067,12 @@
         sha256 = "1nvmpbnx31fdi2ps243xx6cnvhmyv9n1kvb98ydnxydmalxs4iva";
       };
       packageRequires = [
-        emacs
         load-relative
         loc-changes
         test-simple
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud.html";
+        homepage = "https://elpa.gnu.org/devel/realgud.html";
         license = lib.licenses.free;
       };
     }
@@ -7464,7 +7080,6 @@
   realgud-ipdb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7479,12 +7094,11 @@
         sha256 = "1s08gngzq18bgxdc6qpsg7j9wjqq842wj5bki2l8jgyqpin6g3h5";
       };
       packageRequires = [
-        emacs
         load-relative
         realgud
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud-ipdb.html";
+        homepage = "https://elpa.gnu.org/devel/realgud-ipdb.html";
         license = lib.licenses.free;
       };
     }
@@ -7492,7 +7106,6 @@
   realgud-jdb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7507,12 +7120,11 @@
         sha256 = "1vh4x50gcy5i9v9pisn0swmv0ighksn8ni68pdwxkns5ka99qqi6";
       };
       packageRequires = [
-        emacs
         load-relative
         realgud
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud-jdb.html";
+        homepage = "https://elpa.gnu.org/devel/realgud-jdb.html";
         license = lib.licenses.free;
       };
     }
@@ -7520,7 +7132,6 @@
   realgud-lldb = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7535,12 +7146,11 @@
         sha256 = "0isnyflg507qngv8xjw8zwzwh4qy0d3c123d5rirwbissjcfxmrs";
       };
       packageRequires = [
-        emacs
         load-relative
         realgud
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud-lldb.html";
+        homepage = "https://elpa.gnu.org/devel/realgud-lldb.html";
         license = lib.licenses.free;
       };
     }
@@ -7549,7 +7159,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7565,12 +7174,11 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         load-relative
         realgud
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud-node-debug.html";
+        homepage = "https://elpa.gnu.org/devel/realgud-node-debug.html";
         license = lib.licenses.free;
       };
     }
@@ -7579,7 +7187,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7595,12 +7202,11 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         load-relative
         realgud
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud-node-inspect.html";
+        homepage = "https://elpa.gnu.org/devel/realgud-node-inspect.html";
         license = lib.licenses.free;
       };
     }
@@ -7608,7 +7214,6 @@
   realgud-trepan-ni = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7623,12 +7228,11 @@
         sha256 = "0p7sc7g1nwg1hyvgx5mzs2qpjnrayp7brw720kzxfxnxdfj7p0gj";
       };
       packageRequires = [
-        emacs
         load-relative
         realgud
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud-trepan-ni.html";
+        homepage = "https://elpa.gnu.org/devel/realgud-trepan-ni.html";
         license = lib.licenses.free;
       };
     }
@@ -7636,7 +7240,6 @@
   realgud-trepan-xpy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       load-relative,
@@ -7651,12 +7254,11 @@
         sha256 = "0m9pwqbkhwkm9fys7rs2lapydkinh4v7q3q3j8b0qb0nl8qcni7i";
       };
       packageRequires = [
-        emacs
         load-relative
         realgud
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/realgud-trepan-xpy.html";
+        homepage = "https://elpa.gnu.org/devel/realgud-trepan-xpy.html";
         license = lib.licenses.free;
       };
     }
@@ -7664,7 +7266,6 @@
   rec-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7676,9 +7277,9 @@
         url = "https://elpa.gnu.org/devel/rec-mode-1.9.3.0.20231120.221944.tar";
         sha256 = "1vi5fkxfjfq7z0dc3vhdknzw8id5a1fm0zaxr3y09np7z6n3iv7z";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rec-mode.html";
+        homepage = "https://elpa.gnu.org/devel/rec-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -7699,7 +7300,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/register-list.html";
+        homepage = "https://elpa.gnu.org/devel/register-list.html";
         license = lib.licenses.free;
       };
     }
@@ -7707,7 +7308,6 @@
   relint = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       xr,
@@ -7715,17 +7315,14 @@
     elpaBuild {
       pname = "relint";
       ename = "relint";
-      version = "1.24.0.20240510.91500";
+      version = "2.0.0.20240802.81954";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/relint-1.24.0.20240510.91500.tar";
-        sha256 = "171dnhya0ij5lapn9h2d8ssxx163lwgasvfssd07739171h07389";
+        url = "https://elpa.gnu.org/devel/relint-2.0.0.20240802.81954.tar";
+        sha256 = "1ncai8nbswxgx18kc8qvm47am4n6qbhs38gjbx1ps6xxbipbks1z";
       };
-      packageRequires = [
-        emacs
-        xr
-      ];
+      packageRequires = [ xr ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/relint.html";
+        homepage = "https://elpa.gnu.org/devel/relint.html";
         license = lib.licenses.free;
       };
     }
@@ -7733,7 +7330,6 @@
   repology = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7745,9 +7341,9 @@
         url = "https://elpa.gnu.org/devel/repology-1.2.4.0.20240108.130348.tar";
         sha256 = "1ybr0zn647sb6gfqrm6ahdkx3q30j2b0gaab335nkc7jqx1ba565";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/repology.html";
+        homepage = "https://elpa.gnu.org/devel/repology.html";
         license = lib.licenses.free;
       };
     }
@@ -7769,7 +7365,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rich-minority.html";
+        homepage = "https://elpa.gnu.org/devel/rich-minority.html";
         license = lib.licenses.free;
       };
     }
@@ -7790,7 +7386,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rnc-mode.html";
+        homepage = "https://elpa.gnu.org/devel/rnc-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -7811,7 +7407,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rt-liberation.html";
+        homepage = "https://elpa.gnu.org/devel/rt-liberation.html";
         license = lib.licenses.free;
       };
     }
@@ -7832,7 +7428,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ruby-end.html";
+        homepage = "https://elpa.gnu.org/devel/ruby-end.html";
         license = lib.licenses.free;
       };
     }
@@ -7843,7 +7439,6 @@
       cl-lib ? null,
       cl-print ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7859,10 +7454,9 @@
         cl-generic
         cl-lib
         cl-print
-        emacs
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/rudel.html";
+        homepage = "https://elpa.gnu.org/devel/rudel.html";
         license = lib.licenses.free;
       };
     }
@@ -7870,7 +7464,6 @@
   satchel = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -7883,12 +7476,9 @@
         url = "https://elpa.gnu.org/devel/satchel-0.2.0.20220223.202624.tar";
         sha256 = "1x558csdfahlp459m4bb827yayrzgisaijzbpxbl1pjhq595585d";
       };
-      packageRequires = [
-        emacs
-        project
-      ];
+      packageRequires = [ project ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/satchel.html";
+        homepage = "https://elpa.gnu.org/devel/satchel.html";
         license = lib.licenses.free;
       };
     }
@@ -7897,7 +7487,6 @@
     {
       dash,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7909,12 +7498,9 @@
         url = "https://elpa.gnu.org/devel/scanner-0.2.0.20210104.105054.tar";
         sha256 = "1ah74y9ragw3kycqwgxkmnxrzl7s2n43cjpw6r25hmbyzjnhdppm";
       };
-      packageRequires = [
-        dash
-        emacs
-      ];
+      packageRequires = [ dash ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/scanner.html";
+        homepage = "https://elpa.gnu.org/devel/scanner.html";
         license = lib.licenses.free;
       };
     }
@@ -7935,7 +7521,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/scroll-restore.html";
+        homepage = "https://elpa.gnu.org/devel/scroll-restore.html";
         license = lib.licenses.free;
       };
     }
@@ -7956,7 +7542,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sed-mode.html";
+        homepage = "https://elpa.gnu.org/devel/sed-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -7977,7 +7563,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/seq.html";
+        homepage = "https://elpa.gnu.org/devel/seq.html";
         license = lib.licenses.free;
       };
     }
@@ -7985,7 +7571,6 @@
   setup = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -7997,9 +7582,9 @@
         url = "https://elpa.gnu.org/devel/setup-1.4.0.0.20240413.75454.tar";
         sha256 = "1ryxa0991mzvx2ai4bkmjxnikpnalmr4gdggakfg8i8ag65149rn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/setup.html";
+        homepage = "https://elpa.gnu.org/devel/setup.html";
         license = lib.licenses.free;
       };
     }
@@ -8020,7 +7605,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/shelisp.html";
+        homepage = "https://elpa.gnu.org/devel/shelisp.html";
         license = lib.licenses.free;
       };
     }
@@ -8028,21 +7613,20 @@
   shell-command-plus = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "shell-command-plus";
       ename = "shell-command+";
-      version = "2.4.2.0.20240712.91350";
+      version = "2.4.2.0.20240801.143007";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/shell-command+-2.4.2.0.20240712.91350.tar";
-        sha256 = "11qma2a8cph3q87bma8jwb8q4vfqdqs7gmb88yw8ywil76p6jdms";
+        url = "https://elpa.gnu.org/devel/shell-command+-2.4.2.0.20240801.143007.tar";
+        sha256 = "0mhr5yki3b0px40ldk8wzwpzy5ji0l301v4wilivzii8lgaq571c";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/shell-command+.html";
+        homepage = "https://elpa.gnu.org/devel/shell-command+.html";
         license = lib.licenses.free;
       };
     }
@@ -8063,7 +7647,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/shell-quasiquote.html";
+        homepage = "https://elpa.gnu.org/devel/shell-quasiquote.html";
         license = lib.licenses.free;
       };
     }
@@ -8084,7 +7668,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/shen-mode.html";
+        homepage = "https://elpa.gnu.org/devel/shen-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8105,7 +7689,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sisu-mode.html";
+        homepage = "https://elpa.gnu.org/devel/sisu-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8113,7 +7697,6 @@
   site-lisp = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8125,9 +7708,9 @@
         url = "https://elpa.gnu.org/devel/site-lisp-0.1.2.0.20240308.82403.tar";
         sha256 = "0c9r5pp2lr4wmpcfa8qz0xvq1vhzyhvnn14kawjarhx9p5mvgdq1";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/site-lisp.html";
+        homepage = "https://elpa.gnu.org/devel/site-lisp.html";
         license = lib.licenses.free;
       };
     }
@@ -8148,7 +7731,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sketch-mode.html";
+        homepage = "https://elpa.gnu.org/devel/sketch-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8170,7 +7753,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/slime-volleyball.html";
+        homepage = "https://elpa.gnu.org/devel/slime-volleyball.html";
         license = lib.licenses.free;
       };
     }
@@ -8191,7 +7774,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sm-c-mode.html";
+        homepage = "https://elpa.gnu.org/devel/sm-c-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8212,7 +7795,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/smalltalk-mode.html";
+        homepage = "https://elpa.gnu.org/devel/smalltalk-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8220,7 +7803,6 @@
   smart-yank = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8232,9 +7814,9 @@
         url = "https://elpa.gnu.org/devel/smart-yank-0.1.1.0.20221221.82231.tar";
         sha256 = "17w9ybfvdsnsy1vf1mg7a4428rna49i2yfifrp20srj8c0dapwzd";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/smart-yank.html";
+        homepage = "https://elpa.gnu.org/devel/smart-yank.html";
         license = lib.licenses.free;
       };
     }
@@ -8243,7 +7825,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8255,12 +7836,9 @@
         url = "https://elpa.gnu.org/devel/sml-mode-6.12.0.20230411.5343.tar";
         sha256 = "1a7n0lvrjq4xnn0cr6qwgh7l54m95mf2nxwv1rplair4r8si8y0d";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sml-mode.html";
+        homepage = "https://elpa.gnu.org/devel/sml-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8268,7 +7846,6 @@
   so-long = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8280,9 +7857,9 @@
         url = "https://elpa.gnu.org/devel/so-long-1.1.2.0.20240102.22814.tar";
         sha256 = "0fq1c34jlp9jc3zz4rrf9zz6mww0ydm3lh0zrfy3qgssj248ghmy";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/so-long.html";
+        homepage = "https://elpa.gnu.org/devel/so-long.html";
         license = lib.licenses.free;
       };
     }
@@ -8291,7 +7868,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8303,12 +7879,9 @@
         url = "https://elpa.gnu.org/devel/soap-client-3.2.3.0.20240102.22814.tar";
         sha256 = "084svzsb2rrqxvb76qxnwdj64kn364dqgbgdpymqngihngyr88fb";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/soap-client.html";
+        homepage = "https://elpa.gnu.org/devel/soap-client.html";
         license = lib.licenses.free;
       };
     }
@@ -8317,7 +7890,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8329,12 +7901,9 @@
         url = "https://elpa.gnu.org/devel/sokoban-1.4.9.0.20220928.185052.tar";
         sha256 = "1d3s1v81mvfjcq5bbf0338ldxgl2rymqb3vqqw7drbics4jq5fc0";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sokoban.html";
+        homepage = "https://elpa.gnu.org/devel/sokoban.html";
         license = lib.licenses.free;
       };
     }
@@ -8342,7 +7911,6 @@
   sotlisp = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8354,9 +7922,9 @@
         url = "https://elpa.gnu.org/devel/sotlisp-1.6.2.0.20220909.50328.tar";
         sha256 = "1g48ahiwdipk4ckynqipsfradd1qafg59s10jkbpkp3wvfmxi5sf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sotlisp.html";
+        homepage = "https://elpa.gnu.org/devel/sotlisp.html";
         license = lib.licenses.free;
       };
     }
@@ -8364,21 +7932,20 @@
   spacious-padding = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "spacious-padding";
       ename = "spacious-padding";
-      version = "0.5.0.0.20240429.82953";
+      version = "0.5.0.0.20240801.94014";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/spacious-padding-0.5.0.0.20240429.82953.tar";
-        sha256 = "0k5w5d9prlasvv6074nxl8782mbhhvccpkc1zjrp228frkbgfpmi";
+        url = "https://elpa.gnu.org/devel/spacious-padding-0.5.0.0.20240801.94014.tar";
+        sha256 = "0nv1gg30kwdcb0isp159ir03xh3l28yv11m9rznch48axwd1bjwp";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/spacious-padding.html";
+        homepage = "https://elpa.gnu.org/devel/spacious-padding.html";
         license = lib.licenses.free;
       };
     }
@@ -8386,7 +7953,6 @@
   spinner = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8398,9 +7964,9 @@
         url = "https://elpa.gnu.org/devel/spinner-1.7.4.0.20220915.94959.tar";
         sha256 = "1110bxj7vgai0wgsqbd9917k72xmalyfy0rlwqp46azg02ljam6j";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/spinner.html";
+        homepage = "https://elpa.gnu.org/devel/spinner.html";
         license = lib.licenses.free;
       };
     }
@@ -8421,7 +7987,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sql-beeline.html";
+        homepage = "https://elpa.gnu.org/devel/sql-beeline.html";
         license = lib.licenses.free;
       };
     }
@@ -8429,7 +7995,6 @@
   sql-cassandra = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8441,9 +8006,9 @@
         url = "https://elpa.gnu.org/devel/sql-cassandra-0.2.2.0.20221221.82336.tar";
         sha256 = "1rl2bdjyglzssm00zdfqidd9j7jzizxaq60bclqa5dsz80zsd6aq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sql-cassandra.html";
+        homepage = "https://elpa.gnu.org/devel/sql-cassandra.html";
         license = lib.licenses.free;
       };
     }
@@ -8465,7 +8030,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sql-indent.html";
+        homepage = "https://elpa.gnu.org/devel/sql-indent.html";
         license = lib.licenses.free;
       };
     }
@@ -8486,7 +8051,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sql-smie.html";
+        homepage = "https://elpa.gnu.org/devel/sql-smie.html";
         license = lib.licenses.free;
       };
     }
@@ -8494,7 +8059,6 @@
   srht = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       plz,
@@ -8509,12 +8073,11 @@
         sha256 = "1fs6av8l3v4vvzxxhd20rzwrwh8dkk1d1x21jkjx8nczj2jydwb0";
       };
       packageRequires = [
-        emacs
         plz
         transient
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/srht.html";
+        homepage = "https://elpa.gnu.org/devel/srht.html";
         license = lib.licenses.free;
       };
     }
@@ -8522,7 +8085,6 @@
   ssh-deploy = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8534,9 +8096,9 @@
         url = "https://elpa.gnu.org/devel/ssh-deploy-3.1.16.0.20230702.92809.tar";
         sha256 = "0zjkc1gb3hpknx8012crcbdy3w1w597qk8qajhpaijhjhispm507";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ssh-deploy.html";
+        homepage = "https://elpa.gnu.org/devel/ssh-deploy.html";
         license = lib.licenses.free;
       };
     }
@@ -8544,21 +8106,20 @@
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
-      version = "2.0.1.0.20240520.83250";
+      version = "2.1.0.0.20240811.61021";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/standard-themes-2.0.1.0.20240520.83250.tar";
-        sha256 = "08lb47hilg5dniqxlxp773s16m0shqmglcrf1qdm48ddg05911gx";
+        url = "https://elpa.gnu.org/devel/standard-themes-2.1.0.0.20240811.61021.tar";
+        sha256 = "15p3fa8a5gqxkzkk5ldcjbzq7ja478w0w3xc4xhw4hbklzknph6n";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/standard-themes.html";
+        homepage = "https://elpa.gnu.org/devel/standard-themes.html";
         license = lib.licenses.free;
       };
     }
@@ -8566,7 +8127,6 @@
   stream = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8578,9 +8138,9 @@
         url = "https://elpa.gnu.org/devel/stream-2.3.0.0.20230908.74447.tar";
         sha256 = "1zfw7plnlsijs8aw5726adjwd65g1x3xs4vcs3rcc2ybv8cz886s";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/stream.html";
+        homepage = "https://elpa.gnu.org/devel/stream.html";
         license = lib.licenses.free;
       };
     }
@@ -8588,7 +8148,6 @@
   substitute = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8600,9 +8159,9 @@
         url = "https://elpa.gnu.org/devel/substitute-0.3.1.0.20240522.34122.tar";
         sha256 = "02n78x82sl7i0xzpp1468i1bwm9kic2ycc9vvhymxalpiylc3iqq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/substitute.html";
+        homepage = "https://elpa.gnu.org/devel/substitute.html";
         license = lib.licenses.free;
       };
     }
@@ -8610,21 +8169,20 @@
   svg = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "svg";
       ename = "svg";
-      version = "1.1.0.20240102.22814";
+      version = "1.1.0.20240804.74716";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/svg-1.1.0.20240102.22814.tar";
-        sha256 = "1ddz3zadwmm4am2ywwmrqj2a56kr73i45q7svjmgnljgvvs267b3";
+        url = "https://elpa.gnu.org/devel/svg-1.1.0.20240804.74716.tar";
+        sha256 = "1jgcs5x5rq4bd1ac2kyh9ylid9wp9c4sijxd1zch0yi2z67x8z62";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/svg.html";
+        homepage = "https://elpa.gnu.org/devel/svg.html";
         license = lib.licenses.free;
       };
     }
@@ -8632,7 +8190,6 @@
   svg-clock = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       svg,
@@ -8645,12 +8202,9 @@
         url = "https://elpa.gnu.org/devel/svg-clock-1.2.0.20221221.82408.tar";
         sha256 = "15fshgjqv3995f2339rwvjw9vyiqz2lfs9h80gkmssha7fdfw3qx";
       };
-      packageRequires = [
-        emacs
-        svg
-      ];
+      packageRequires = [ svg ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/svg-clock.html";
+        homepage = "https://elpa.gnu.org/devel/svg-clock.html";
         license = lib.licenses.free;
       };
     }
@@ -8658,7 +8212,6 @@
   svg-lib = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8670,9 +8223,9 @@
         url = "https://elpa.gnu.org/devel/svg-lib-0.3.0.20240219.161327.tar";
         sha256 = "1qycnhjinmn1smajsniz34kv7jkl4gycjhsl6mxxjhq0432cw2fc";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/svg-lib.html";
+        homepage = "https://elpa.gnu.org/devel/svg-lib.html";
         license = lib.licenses.free;
       };
     }
@@ -8680,7 +8233,6 @@
   svg-tag-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       svg-lib,
@@ -8693,12 +8245,9 @@
         url = "https://elpa.gnu.org/devel/svg-tag-mode-0.3.2.0.20240624.85758.tar";
         sha256 = "01hhdvbsrdbmaspdl1vbpsa1rxc5qxc5rhqi8yhgb711wcwghgln";
       };
-      packageRequires = [
-        emacs
-        svg-lib
-      ];
+      packageRequires = [ svg-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/svg-tag-mode.html";
+        homepage = "https://elpa.gnu.org/devel/svg-tag-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8706,7 +8255,6 @@
   swiper = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       ivy,
       lib,
@@ -8719,12 +8267,9 @@
         url = "https://elpa.gnu.org/devel/swiper-0.14.2.0.20240520.120545.tar";
         sha256 = "1wcxf1d3kn19yq3gk4d4fqs7p61i1rm316glzlcksny6rp2f1sma";
       };
-      packageRequires = [
-        emacs
-        ivy
-      ];
+      packageRequires = [ ivy ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/swiper.html";
+        homepage = "https://elpa.gnu.org/devel/swiper.html";
         license = lib.licenses.free;
       };
     }
@@ -8733,7 +8278,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8745,12 +8289,9 @@
         url = "https://elpa.gnu.org/devel/switchy-window-1.3.0.20230411.180529.tar";
         sha256 = "1h3jib0qr8wj3xk3qha5yrw2vqhidnqhj4jhw2smrfk61vyfs83b";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/switchy-window.html";
+        homepage = "https://elpa.gnu.org/devel/switchy-window.html";
         license = lib.licenses.free;
       };
     }
@@ -8758,7 +8299,6 @@
   sxhkdrc-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8770,9 +8310,9 @@
         url = "https://elpa.gnu.org/devel/sxhkdrc-mode-1.0.0.0.20240117.30132.tar";
         sha256 = "0sbp6n6j7m0q4gj2x02q2f7ncwsji5jgy6d113n6qfain5ffj0fs";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/sxhkdrc-mode.html";
+        homepage = "https://elpa.gnu.org/devel/sxhkdrc-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -8780,7 +8320,6 @@
   system-packages = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8792,9 +8331,9 @@
         url = "https://elpa.gnu.org/devel/system-packages-1.0.13.0.20230908.453.tar";
         sha256 = "0qh4z6sik94hkms5nfharx2y8np2a1a2r9yrf8lw6xihdnd7bfcv";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/system-packages.html";
+        homepage = "https://elpa.gnu.org/devel/system-packages.html";
         license = lib.licenses.free;
       };
     }
@@ -8816,7 +8355,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/systemd.html";
+        homepage = "https://elpa.gnu.org/devel/systemd.html";
         license = lib.licenses.free;
       };
     }
@@ -8842,7 +8381,7 @@
         queue
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tNFA.html";
+        homepage = "https://elpa.gnu.org/devel/tNFA.html";
         license = lib.licenses.free;
       };
     }
@@ -8850,7 +8389,6 @@
   tam = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8862,9 +8400,9 @@
         url = "https://elpa.gnu.org/devel/tam-0.1.0.20230920.103516.tar";
         sha256 = "01w1vwb1ajmbk90c79wc0dc367sy5b5qdf471zr0xinajfv47709";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tam.html";
+        homepage = "https://elpa.gnu.org/devel/tam.html";
         license = lib.licenses.free;
       };
     }
@@ -8872,21 +8410,20 @@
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
-      version = "0.10.1.0.20220919.160646";
+      version = "0.10.2.0.20240816.184044";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/taxy-0.10.1.0.20220919.160646.tar";
-        sha256 = "0bld0sjni4ipbllrjnlwk5419454ac5s3mf6imw91z4ddk46vp18";
+        url = "https://elpa.gnu.org/devel/taxy-0.10.2.0.20240816.184044.tar";
+        sha256 = "1qsy9j5si9kkhv7vssc7cg8iypizgzfckb5bpvas0cxiv7ibfqv6";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/taxy.html";
+        homepage = "https://elpa.gnu.org/devel/taxy.html";
         license = lib.licenses.free;
       };
     }
@@ -8894,7 +8431,6 @@
   taxy-magit-section = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       magit-section,
@@ -8903,18 +8439,17 @@
     elpaBuild {
       pname = "taxy-magit-section";
       ename = "taxy-magit-section";
-      version = "0.14pre0.20240703.212805";
+      version = "0.14.0.20240816.184417";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/taxy-magit-section-0.14pre0.20240703.212805.tar";
-        sha256 = "0sdjfryyg0lgr8mry0v662j9m3kaqcap6f73s4ds81yc67y30qbg";
+        url = "https://elpa.gnu.org/devel/taxy-magit-section-0.14.0.20240816.184417.tar";
+        sha256 = "1r1akz148a9sbqcsycc8i5vdifxsamcy8qhrlq0s8fj39qcdj39m";
       };
       packageRequires = [
-        emacs
         magit-section
         taxy
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/taxy-magit-section.html";
+        homepage = "https://elpa.gnu.org/devel/taxy-magit-section.html";
         license = lib.licenses.free;
       };
     }
@@ -8922,7 +8457,6 @@
   temp-buffer-browse = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -8934,9 +8468,9 @@
         url = "https://elpa.gnu.org/devel/temp-buffer-browse-1.5.0.20160804.124501.tar";
         sha256 = "0jw3fjbnbbrsz54hmg4rhcwrl0ag7h6873n2kdph3gjds29d8jxp";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/temp-buffer-browse.html";
+        homepage = "https://elpa.gnu.org/devel/temp-buffer-browse.html";
         license = lib.licenses.free;
       };
     }
@@ -8945,24 +8479,20 @@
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
-      version = "1.1.0.20240708.212025";
+      version = "1.2.0.20240723.220630";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/tempel-1.1.0.20240708.212025.tar";
-        sha256 = "0jlqq91w8rwqkd6knqlpw9218xqblfqw253406q4an820rxkzx7l";
+        url = "https://elpa.gnu.org/devel/tempel-1.2.0.20240723.220630.tar";
+        sha256 = "0a5z3lw4lf6swanvs22z2wpayclmk573gb6r9v93xwj3941dwgnk";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tempel.html";
+        homepage = "https://elpa.gnu.org/devel/tempel.html";
         license = lib.licenses.free;
       };
     }
@@ -8984,7 +8514,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/test-simple.html";
+        homepage = "https://elpa.gnu.org/devel/test-simple.html";
         license = lib.licenses.free;
       };
     }
@@ -8992,7 +8522,6 @@
   tex-item = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9004,9 +8533,9 @@
         url = "https://elpa.gnu.org/devel/tex-item-0.1.0.20240617.174820.tar";
         sha256 = "17b95npakxjzc03qrsxla5jhdzhq0clwdrx57f9ck94a0fnpji3x";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tex-item.html";
+        homepage = "https://elpa.gnu.org/devel/tex-item.html";
         license = lib.licenses.free;
       };
     }
@@ -9014,7 +8543,6 @@
   tex-parens = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9026,9 +8554,9 @@
         url = "https://elpa.gnu.org/devel/tex-parens-0.4.0.20240630.70456.tar";
         sha256 = "0rz6qmmmfajndq3irvrfvmjp1l3j0cfkz5fp36nabyrpj0v8g821";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tex-parens.html";
+        homepage = "https://elpa.gnu.org/devel/tex-parens.html";
         license = lib.licenses.free;
       };
     }
@@ -9036,7 +8564,6 @@
   theme-buffet = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9048,9 +8575,9 @@
         url = "https://elpa.gnu.org/devel/theme-buffet-0.1.2.0.20240105.165329.tar";
         sha256 = "1p1vmyl2cdm6vk45884jhrxjgd53mdch4wfkd1hx269v76zl58pa";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/theme-buffet.html";
+        homepage = "https://elpa.gnu.org/devel/theme-buffet.html";
         license = lib.licenses.free;
       };
     }
@@ -9059,7 +8586,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9071,12 +8597,9 @@
         url = "https://elpa.gnu.org/devel/timerfunctions-1.4.2.0.20221221.82440.tar";
         sha256 = "08spli0dfi882wrjcxjgk3zl4g4b5rlrvpyjmkgkzq6ix5z7w80j";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/timerfunctions.html";
+        homepage = "https://elpa.gnu.org/devel/timerfunctions.html";
         license = lib.licenses.free;
       };
     }
@@ -9097,7 +8620,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tiny.html";
+        homepage = "https://elpa.gnu.org/devel/tiny.html";
         license = lib.licenses.free;
       };
     }
@@ -9106,7 +8629,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9118,12 +8640,9 @@
         url = "https://elpa.gnu.org/devel/tmr-0.4.0.0.20240117.30342.tar";
         sha256 = "0sxxc9q97b64rl4kcp0zimlvsvxmdr447vmf8a9f74pddg1djvbw";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tmr.html";
+        homepage = "https://elpa.gnu.org/devel/tmr.html";
         license = lib.licenses.free;
       };
     }
@@ -9131,7 +8650,6 @@
   tomelr = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       map,
@@ -9146,12 +8664,11 @@
         sha256 = "0vjhbz8lfhk84kgm8vd9lfn9qx60g40j7n3kx7iadk0p4842fpaa";
       };
       packageRequires = [
-        emacs
         map
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tomelr.html";
+        homepage = "https://elpa.gnu.org/devel/tomelr.html";
         license = lib.licenses.free;
       };
     }
@@ -9159,7 +8676,6 @@
   topspace = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9171,9 +8687,9 @@
         url = "https://elpa.gnu.org/devel/topspace-0.3.1.0.20230106.94110.tar";
         sha256 = "179k6d4v4lw66gpb2lmf1zcz6ww1fr3ys0x992wd1r7mvlc070s8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/topspace.html";
+        homepage = "https://elpa.gnu.org/devel/topspace.html";
         license = lib.licenses.free;
       };
     }
@@ -9181,7 +8697,6 @@
   track-changes = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9193,9 +8708,9 @@
         url = "https://elpa.gnu.org/devel/track-changes-1.2.0.20240604.221628.tar";
         sha256 = "1pkpifyfmll01n5jiq6819l6xxr05p4v9sw4a7ij49rm2lvdkanf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/track-changes.html";
+        homepage = "https://elpa.gnu.org/devel/track-changes.html";
         license = lib.licenses.free;
       };
     }
@@ -9203,21 +8718,20 @@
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
-      version = "2.7.1.0.20240629.82953";
+      version = "2.7.1.1.0.20240730.150621";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/tramp-2.7.1.0.20240629.82953.tar";
-        sha256 = "0kf7l5v84hqhbxzvg6xmffs8b03shd6062wjxfxy9z8y9xb6zpar";
+        url = "https://elpa.gnu.org/devel/tramp-2.7.1.1.0.20240730.150621.tar";
+        sha256 = "13abfs3a483ird3gwc49ixbxdwmayrlqnh349wm0j1hlmbciqczh";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tramp.html";
+        homepage = "https://elpa.gnu.org/devel/tramp.html";
         license = lib.licenses.free;
       };
     }
@@ -9225,7 +8739,6 @@
   tramp-nspawn = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9237,9 +8750,9 @@
         url = "https://elpa.gnu.org/devel/tramp-nspawn-1.0.1.0.20220923.120957.tar";
         sha256 = "0mpr7d5vgfwsafbmj8lqc1k563b7qnjz1zq73rl8rb2km5jxczhn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tramp-nspawn.html";
+        homepage = "https://elpa.gnu.org/devel/tramp-nspawn.html";
         license = lib.licenses.free;
       };
     }
@@ -9247,7 +8760,6 @@
   tramp-theme = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9259,9 +8771,9 @@
         url = "https://elpa.gnu.org/devel/tramp-theme-0.2.0.20221221.82451.tar";
         sha256 = "0x7wa17f2pnhd6nv7p2m5pafqqgpfp9n773qcmyxkawi4l5bp5d3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tramp-theme.html";
+        homepage = "https://elpa.gnu.org/devel/tramp-theme.html";
         license = lib.licenses.free;
       };
     }
@@ -9282,7 +8794,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/transcribe.html";
+        homepage = "https://elpa.gnu.org/devel/transcribe.html";
         license = lib.licenses.free;
       };
     }
@@ -9291,7 +8803,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -9299,18 +8810,17 @@
     elpaBuild {
       pname = "transient";
       ename = "transient";
-      version = "0.7.2.0.20240629.150812";
+      version = "0.7.4.0.20240805.123130";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/transient-0.7.2.0.20240629.150812.tar";
-        sha256 = "02d73zfxcbk2p5pzs5j2hv0qznj2zbjyjd6xhinpxx657w1c3zsx";
+        url = "https://elpa.gnu.org/devel/transient-0.7.4.0.20240805.123130.tar";
+        sha256 = "1bm1kv7n24bzixa2gmb6km2iacqag4l8kwrcxdf09yxwisg0a3zf";
       };
       packageRequires = [
         compat
-        emacs
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/transient.html";
+        homepage = "https://elpa.gnu.org/devel/transient.html";
         license = lib.licenses.free;
       };
     }
@@ -9318,7 +8828,6 @@
   transient-cycles = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9330,9 +8839,9 @@
         url = "https://elpa.gnu.org/devel/transient-cycles-1.0.0.20220410.130412.tar";
         sha256 = "1rmgmlbjig866gr5jr89mv8ikvpf0p0pcgpa236nmiw3j6jsywa8";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/transient-cycles.html";
+        homepage = "https://elpa.gnu.org/devel/transient-cycles.html";
         license = lib.licenses.free;
       };
     }
@@ -9340,7 +8849,6 @@
   tree-inspector = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       treeview,
@@ -9353,12 +8861,9 @@
         url = "https://elpa.gnu.org/devel/tree-inspector-0.4.0.20240322.113138.tar";
         sha256 = "15k30zdbr8cr88z00dn2jfnybrhkmp769pc361v9n4mdgapwmiap";
       };
-      packageRequires = [
-        emacs
-        treeview
-      ];
+      packageRequires = [ treeview ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/tree-inspector.html";
+        homepage = "https://elpa.gnu.org/devel/tree-inspector.html";
         license = lib.licenses.free;
       };
     }
@@ -9384,7 +8889,7 @@
         tNFA
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/trie.html";
+        homepage = "https://elpa.gnu.org/devel/trie.html";
         license = lib.licenses.free;
       };
     }
@@ -9392,7 +8897,6 @@
   triples = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -9405,12 +8909,9 @@
         url = "https://elpa.gnu.org/devel/triples-0.3.5.0.20240201.233852.tar";
         sha256 = "1hw0pgd87cack1ya76bckwjbxxyr4fd8gkp5ngkvjl8l8yhvvrpi";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/triples.html";
+        homepage = "https://elpa.gnu.org/devel/triples.html";
         license = lib.licenses.free;
       };
     }
@@ -9418,7 +8919,6 @@
   typo = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9430,9 +8930,9 @@
         url = "https://elpa.gnu.org/devel/typo-1.0.1.0.20230730.150555.tar";
         sha256 = "0cjn2lh0949kc6c9fxknzg2fyb4p3iwic2a9md5yxpdl42j24fvw";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/typo.html";
+        homepage = "https://elpa.gnu.org/devel/typo.html";
         license = lib.licenses.free;
       };
     }
@@ -9440,7 +8940,6 @@
   ulisp-repl = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9452,9 +8951,9 @@
         url = "https://elpa.gnu.org/devel/ulisp-repl-1.0.3.0.20230604.111559.tar";
         sha256 = "0b6yvlwikgkkfqklrhbcs0p6y349b6700x78n77xf0kkgv7mca1i";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ulisp-repl.html";
+        homepage = "https://elpa.gnu.org/devel/ulisp-repl.html";
         license = lib.licenses.free;
       };
     }
@@ -9462,7 +8961,6 @@
   undo-tree = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       queue,
@@ -9475,12 +8973,9 @@
         url = "https://elpa.gnu.org/devel/undo-tree-0.8.2.0.20220312.180415.tar";
         sha256 = "1gm5108p4qv7v4dqpxkd3zb2h5w8nsz0xjbxzxpkvykqp982g030";
       };
-      packageRequires = [
-        emacs
-        queue
-      ];
+      packageRequires = [ queue ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/undo-tree.html";
+        homepage = "https://elpa.gnu.org/devel/undo-tree.html";
         license = lib.licenses.free;
       };
     }
@@ -9501,7 +8996,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/uni-confusables.html";
+        homepage = "https://elpa.gnu.org/devel/uni-confusables.html";
         license = lib.licenses.free;
       };
     }
@@ -9509,7 +9004,6 @@
   uniquify-files = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9521,9 +9015,9 @@
         url = "https://elpa.gnu.org/devel/uniquify-files-1.0.4.0.20221221.82507.tar";
         sha256 = "0zn7z3y7f7hw4144ssa398455091qrg238wp9fr53l2rxpdkdkwf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/uniquify-files.html";
+        homepage = "https://elpa.gnu.org/devel/uniquify-files.html";
         license = lib.licenses.free;
       };
     }
@@ -9532,7 +9026,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -9540,18 +9033,17 @@
     elpaBuild {
       pname = "urgrep";
       ename = "urgrep";
-      version = "0.5.1snapshot0.20240530.111648";
+      version = "0.5.1snapshot0.20240729.214836";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/urgrep-0.5.1snapshot0.20240530.111648.tar";
-        sha256 = "160h7jzbkf1igaz49sp9gw30471qmw9b28h2pq9r8f1varkvy9an";
+        url = "https://elpa.gnu.org/devel/urgrep-0.5.1snapshot0.20240729.214836.tar";
+        sha256 = "008kdywxj0zpgiqbjcngs8kbj4az2liisblkcc2cifhj31427cyd";
       };
       packageRequires = [
         compat
-        emacs
         project
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/urgrep.html";
+        homepage = "https://elpa.gnu.org/devel/urgrep.html";
         license = lib.licenses.free;
       };
     }
@@ -9579,7 +9071,7 @@
         ntlm
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/url-http-ntlm.html";
+        homepage = "https://elpa.gnu.org/devel/url-http-ntlm.html";
         license = lib.licenses.free;
       };
     }
@@ -9600,7 +9092,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/url-http-oauth.html";
+        homepage = "https://elpa.gnu.org/devel/url-http-oauth.html";
         license = lib.licenses.free;
       };
     }
@@ -9608,7 +9100,6 @@
   url-scgi = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9620,9 +9111,9 @@
         url = "https://elpa.gnu.org/devel/url-scgi-0.9.0.20231222.161107.tar";
         sha256 = "1dgi0r0igwsk3mx6b7mvd6xz7dmb545g2394s0wh9kkjhlkyd5b3";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/url-scgi.html";
+        homepage = "https://elpa.gnu.org/devel/url-scgi.html";
         license = lib.licenses.free;
       };
     }
@@ -9631,24 +9122,20 @@
     {
       bind-key,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
     elpaBuild {
       pname = "use-package";
       ename = "use-package";
-      version = "2.4.5.0.20240708.120317";
+      version = "2.4.5.0.20240804.85212";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/use-package-2.4.5.0.20240708.120317.tar";
-        sha256 = "1kp1mh2hm6yhwchkr1vxpnnajdc378knwkmf88vky2ygnnscczy7";
+        url = "https://elpa.gnu.org/devel/use-package-2.4.5.0.20240804.85212.tar";
+        sha256 = "1i1vm2vsc9wa25lxyrfaizrnj47l5cbfaxaan3n6rc7i88zw62bx";
       };
-      packageRequires = [
-        bind-key
-        emacs
-      ];
+      packageRequires = [ bind-key ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/use-package.html";
+        homepage = "https://elpa.gnu.org/devel/use-package.html";
         license = lib.licenses.free;
       };
     }
@@ -9657,7 +9144,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -9672,11 +9158,10 @@
       };
       packageRequires = [
         cl-lib
-        emacs
         seq
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/validate.html";
+        homepage = "https://elpa.gnu.org/devel/validate.html";
         license = lib.licenses.free;
       };
     }
@@ -9684,7 +9169,6 @@
   valign = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9696,9 +9180,9 @@
         url = "https://elpa.gnu.org/devel/valign-3.1.1.0.20210501.211155.tar";
         sha256 = "1w5by0y4552c2qlm708b3523fp9sgizd0zxrwk2k1v6qwh04pa67";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/valign.html";
+        homepage = "https://elpa.gnu.org/devel/valign.html";
         license = lib.licenses.free;
       };
     }
@@ -9707,7 +9191,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9719,12 +9202,9 @@
         url = "https://elpa.gnu.org/devel/vc-backup-1.1.0.0.20220825.144758.tar";
         sha256 = "1jd3mv5467vy3ddrrhsv6nwsmyksqls5zhnb8hjb6imrhsylprbv";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vc-backup.html";
+        homepage = "https://elpa.gnu.org/devel/vc-backup.html";
         license = lib.licenses.free;
       };
     }
@@ -9732,7 +9212,6 @@
   vc-got = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9744,9 +9223,9 @@
         url = "https://elpa.gnu.org/devel/vc-got-1.2.0.20230129.104658.tar";
         sha256 = "0dwigmr1rm8a80ngx25jrqlgnbdj51db6avmyg3v7avhkyg5x455";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vc-got.html";
+        homepage = "https://elpa.gnu.org/devel/vc-got.html";
         license = lib.licenses.free;
       };
     }
@@ -9754,7 +9233,6 @@
   vc-hgcmd = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9766,9 +9244,9 @@
         url = "https://elpa.gnu.org/devel/vc-hgcmd-1.14.1.0.20230605.161947.tar";
         sha256 = "1qrrbr7qgbsc00mrbslaa0k6n3dnighw5dq3mx1hlgz0flm623gi";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vc-hgcmd.html";
+        homepage = "https://elpa.gnu.org/devel/vc-hgcmd.html";
         license = lib.licenses.free;
       };
     }
@@ -9776,7 +9254,6 @@
   vcard = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9788,9 +9265,9 @@
         url = "https://elpa.gnu.org/devel/vcard-0.2.2.0.20230718.145809.tar";
         sha256 = "14rc6glk0wyfjymiv2h5db0cxpl7j8i7h3xlm5bhvgiab00vhk6x";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vcard.html";
+        homepage = "https://elpa.gnu.org/devel/vcard.html";
         license = lib.licenses.free;
       };
     }
@@ -9811,7 +9288,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vcl-mode.html";
+        homepage = "https://elpa.gnu.org/devel/vcl-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -9819,7 +9296,6 @@
   vdiff = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       hydra,
       lib,
@@ -9832,12 +9308,9 @@
         url = "https://elpa.gnu.org/devel/vdiff-0.2.4.0.20230620.220116.tar";
         sha256 = "1974s441i7hvz6jly2xzndrfpp94nidhkb6gjgfk9f5lml1z17n1";
       };
-      packageRequires = [
-        emacs
-        hydra
-      ];
+      packageRequires = [ hydra ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vdiff.html";
+        homepage = "https://elpa.gnu.org/devel/vdiff.html";
         license = lib.licenses.free;
       };
     }
@@ -9858,7 +9331,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/verilog-mode.html";
+        homepage = "https://elpa.gnu.org/devel/verilog-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -9867,24 +9340,20 @@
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
-      version = "1.8.0.20240711.185118";
+      version = "1.9.0.20240726.213105";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/vertico-1.8.0.20240711.185118.tar";
-        sha256 = "1wsybijh4h46swlxx7viz0wiwh5hbkh4q3a51r60flvys90cjkgz";
+        url = "https://elpa.gnu.org/devel/vertico-1.9.0.20240726.213105.tar";
+        sha256 = "1gdmn8xs5d4mma8q8zvvnqvzdblxcv2xyc3lbkjw1rjjqg5xzj2i";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vertico.html";
+        homepage = "https://elpa.gnu.org/devel/vertico.html";
         license = lib.licenses.free;
       };
     }
@@ -9892,7 +9361,6 @@
   vertico-posframe = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       posframe,
@@ -9907,12 +9375,11 @@
         sha256 = "02kwhyhvcjpnq5wskhydjf0v2qbk4dfp8x4nvsxfh31jfvxqvn8k";
       };
       packageRequires = [
-        emacs
         posframe
         vertico
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vertico-posframe.html";
+        homepage = "https://elpa.gnu.org/devel/vertico-posframe.html";
         license = lib.licenses.free;
       };
     }
@@ -9920,7 +9387,6 @@
   vigenere = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9932,9 +9398,9 @@
         url = "https://elpa.gnu.org/devel/vigenere-1.0.0.20221221.82600.tar";
         sha256 = "03zkmvx6cs5s0plbafb40pxs0rqx1vz12ql03zlx21h0zwgynqwf";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vigenere.html";
+        homepage = "https://elpa.gnu.org/devel/vigenere.html";
         license = lib.licenses.free;
       };
     }
@@ -9942,21 +9408,20 @@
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
-      version = "1.2.0.20221221.82606";
+      version = "1.3.0.20240721.74720";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/visual-filename-abbrev-1.2.0.20221221.82606.tar";
-        sha256 = "1lb02jpljj2l1qkmn2pmbvw910nrpg9bsz6yfqfccyppvnmrv788";
+        url = "https://elpa.gnu.org/devel/visual-filename-abbrev-1.3.0.20240721.74720.tar";
+        sha256 = "06pl6cn2lrxjvhdjmcw0lf7hh1p4lhii86imxa2cqiciyysfxm9c";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/visual-filename-abbrev.html";
+        homepage = "https://elpa.gnu.org/devel/visual-filename-abbrev.html";
         license = lib.licenses.free;
       };
     }
@@ -9977,7 +9442,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/visual-fill.html";
+        homepage = "https://elpa.gnu.org/devel/visual-fill.html";
         license = lib.licenses.free;
       };
     }
@@ -9985,7 +9450,6 @@
   vlf = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -9997,9 +9461,9 @@
         url = "https://elpa.gnu.org/devel/vlf-1.7.2.0.20231016.224412.tar";
         sha256 = "1smcw9x38cl7pnxdzy8ycx6g80yb5k0qd7x1520wzbp1g31dsar1";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vlf.html";
+        homepage = "https://elpa.gnu.org/devel/vlf.html";
         license = lib.licenses.free;
       };
     }
@@ -10007,7 +9471,6 @@
   vundo = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10019,9 +9482,9 @@
         url = "https://elpa.gnu.org/devel/vundo-2.3.0.0.20240425.211317.tar";
         sha256 = "0dif9f3s3igpfi0r4dgzy14g8m6xf1g6lqyc0gfzf40n301iw4kz";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/vundo.html";
+        homepage = "https://elpa.gnu.org/devel/vundo.html";
         license = lib.licenses.free;
       };
     }
@@ -10042,7 +9505,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/wcheck-mode.html";
+        homepage = "https://elpa.gnu.org/devel/wcheck-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -10050,7 +9513,6 @@
   wconf = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10062,9 +9524,9 @@
         url = "https://elpa.gnu.org/devel/wconf-0.2.1.0.20201202.220257.tar";
         sha256 = "0nnf2jak4hjzj2m2v44ymnyvsgiyzz49nnz48j3cpiw7vpb79ibh";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/wconf.html";
+        homepage = "https://elpa.gnu.org/devel/wconf.html";
         license = lib.licenses.free;
       };
     }
@@ -10073,7 +9535,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10085,12 +9546,9 @@
         url = "https://elpa.gnu.org/devel/web-server-0.1.2.0.20210811.22503.tar";
         sha256 = "1d2ij23gswvg41xgdg51m2prqn1f9lcwb2rb9rh3s9p6skj14y9b";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/web-server.html";
+        homepage = "https://elpa.gnu.org/devel/web-server.html";
         license = lib.licenses.free;
       };
     }
@@ -10098,7 +9556,6 @@
   webfeeder = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10110,9 +9567,9 @@
         url = "https://elpa.gnu.org/devel/webfeeder-1.1.2.0.20210605.74155.tar";
         sha256 = "1xcaycimshijmyq071i5qch3idjfl3g4sws9ig97a9hx3m5wfi53";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/webfeeder.html";
+        homepage = "https://elpa.gnu.org/devel/webfeeder.html";
         license = lib.licenses.free;
       };
     }
@@ -10134,7 +9591,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/websocket.html";
+        homepage = "https://elpa.gnu.org/devel/websocket.html";
         license = lib.licenses.free;
       };
     }
@@ -10142,21 +9599,20 @@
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
-      version = "3.6.0.0.20240625.112213";
+      version = "3.6.1.0.20240727.42753";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/which-key-3.6.0.0.20240625.112213.tar";
-        sha256 = "1shjn6bqnwr8fxccfz86dpwvyqw0crmrn7pb60dwvvjmxqfm0aj6";
+        url = "https://elpa.gnu.org/devel/which-key-3.6.1.0.20240727.42753.tar";
+        sha256 = "1db4g0yhin44lxl4hpzsnn68f8hik705a89dgq20jiyihdji5ldq";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/which-key.html";
+        homepage = "https://elpa.gnu.org/devel/which-key.html";
         license = lib.licenses.free;
       };
     }
@@ -10164,7 +9620,6 @@
   window-commander = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10176,9 +9631,9 @@
         url = "https://elpa.gnu.org/devel/window-commander-3.0.2.0.20240314.125442.tar";
         sha256 = "082fwi8basfddwvi5yjgvdbf0f7xh58kmbvshnpim143pyxzgi9q";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/window-commander.html";
+        homepage = "https://elpa.gnu.org/devel/window-commander.html";
         license = lib.licenses.free;
       };
     }
@@ -10187,7 +9642,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10199,12 +9653,9 @@
         url = "https://elpa.gnu.org/devel/window-tool-bar-0.2.1.0.20240609.122134.tar";
         sha256 = "1xfwirfdy69c349052jx31c3ib708mwl68458lj8dar5y2cqwk0q";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/window-tool-bar.html";
+        homepage = "https://elpa.gnu.org/devel/window-tool-bar.html";
         license = lib.licenses.free;
       };
     }
@@ -10212,7 +9663,6 @@
   windower = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10224,9 +9674,9 @@
         url = "https://elpa.gnu.org/devel/windower-0.0.1.0.20200212.91532.tar";
         sha256 = "1s9kq9256x8chayqfcczxfcdb67pk6752xg7v6ixb9f3ad590ls2";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/windower.html";
+        homepage = "https://elpa.gnu.org/devel/windower.html";
         license = lib.licenses.free;
       };
     }
@@ -10247,7 +9697,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/windresize.html";
+        homepage = "https://elpa.gnu.org/devel/windresize.html";
         license = lib.licenses.free;
       };
     }
@@ -10255,7 +9705,6 @@
   wisi = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       seq,
@@ -10268,12 +9717,9 @@
         url = "https://elpa.gnu.org/devel/wisi-4.3.2.0.20240313.173240.tar";
         sha256 = "01i5r77ndxy76gby6v4j25w4pf6kmqaxagya29b9gnrnw07m8n5b";
       };
-      packageRequires = [
-        emacs
-        seq
-      ];
+      packageRequires = [ seq ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/wisi.html";
+        homepage = "https://elpa.gnu.org/devel/wisi.html";
         license = lib.licenses.free;
       };
     }
@@ -10281,7 +9727,6 @@
   wisitoken-grammar-mode = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       mmm-mode,
@@ -10296,12 +9741,11 @@
         sha256 = "0ai5s1sgy0wk8hc84w7da65p30ldk514n2h6hqa71f9ia5jbd0j8";
       };
       packageRequires = [
-        emacs
         mmm-mode
         wisi
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/wisitoken-grammar-mode.html";
+        homepage = "https://elpa.gnu.org/devel/wisitoken-grammar-mode.html";
         license = lib.licenses.free;
       };
     }
@@ -10322,7 +9766,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/wpuzzle.html";
+        homepage = "https://elpa.gnu.org/devel/wpuzzle.html";
         license = lib.licenses.free;
       };
     }
@@ -10336,14 +9780,14 @@
     elpaBuild {
       pname = "wrap-search";
       ename = "wrap-search";
-      version = "4.16.13.0.20240517.214404";
+      version = "4.16.19.0.20240813.40618";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/wrap-search-4.16.13.0.20240517.214404.tar";
-        sha256 = "14rk7gyab0m19z0rhrpqcfdqrdrbz9v5zw36rkn5qxzrpv6cw7hq";
+        url = "https://elpa.gnu.org/devel/wrap-search-4.16.19.0.20240813.40618.tar";
+        sha256 = "1g8c6wdwb6clrqy61n914ilk1bq1023dilfcqx98c37x8yi0wmm2";
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/wrap-search.html";
+        homepage = "https://elpa.gnu.org/devel/wrap-search.html";
         license = lib.licenses.free;
       };
     }
@@ -10364,7 +9808,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/xclip.html";
+        homepage = "https://elpa.gnu.org/devel/xclip.html";
         license = lib.licenses.free;
       };
     }
@@ -10372,7 +9816,6 @@
   xeft = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10384,9 +9827,9 @@
         url = "https://elpa.gnu.org/devel/xeft-3.3.0.20230913.220528.tar";
         sha256 = "1zpm678nmnfs7vwirjil35nfwjkhr83f6pmn43lcdzrcz6y7nxn1";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/xeft.html";
+        homepage = "https://elpa.gnu.org/devel/xeft.html";
         license = lib.licenses.free;
       };
     }
@@ -10395,7 +9838,6 @@
     {
       compat,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10407,12 +9849,9 @@
         url = "https://elpa.gnu.org/devel/xelb-0.20.0.20240708.212415.tar";
         sha256 = "0sv3p1q3gc9jpjvnl9pjr98kzl3i969hmqbznpby1fgdrlbinvik";
       };
-      packageRequires = [
-        compat
-        emacs
-      ];
+      packageRequires = [ compat ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/xelb.html";
+        homepage = "https://elpa.gnu.org/devel/xelb.html";
         license = lib.licenses.free;
       };
     }
@@ -10438,7 +9877,7 @@
         queue
       ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/xpm.html";
+        homepage = "https://elpa.gnu.org/devel/xpm.html";
         license = lib.licenses.free;
       };
     }
@@ -10446,21 +9885,20 @@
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
-      version = "1.25.0.20240401.74532";
+      version = "2.0.0.20240802.81742";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/xr-1.25.0.20240401.74532.tar";
-        sha256 = "0q9s706dz52mfnjhc9b5km7756zsx9ws4nlc607i1v71hhz2k3lg";
+        url = "https://elpa.gnu.org/devel/xr-2.0.0.20240802.81742.tar";
+        sha256 = "1x93v2x8zkr3s55c8r8lpimavqzcq0zjxshg5kif84gir10jgcdn";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/xr.html";
+        homepage = "https://elpa.gnu.org/devel/xr.html";
         license = lib.licenses.free;
       };
     }
@@ -10468,7 +9906,6 @@
   xref = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10480,9 +9917,9 @@
         url = "https://elpa.gnu.org/devel/xref-1.7.0.0.20240707.154630.tar";
         sha256 = "1j9p82w2qf6lv7jl92ihlrixacgj4c271ncylvg97an3lx3fprh7";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/xref.html";
+        homepage = "https://elpa.gnu.org/devel/xref.html";
         license = lib.licenses.free;
       };
     }
@@ -10490,7 +9927,6 @@
   xref-union = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10502,9 +9938,9 @@
         url = "https://elpa.gnu.org/devel/xref-union-0.2.0.0.20231225.162837.tar";
         sha256 = "0is4r12r30drq1msa5143bgnwam1kgbf2iia30fbqv0l0rhvqd9x";
       };
-      packageRequires = [ emacs ];
+      packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/xref-union.html";
+        homepage = "https://elpa.gnu.org/devel/xref-union.html";
         license = lib.licenses.free;
       };
     }
@@ -10513,7 +9949,6 @@
     {
       cl-lib ? null,
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
     }:
@@ -10525,12 +9960,9 @@
         url = "https://elpa.gnu.org/devel/yasnippet-0.14.1.0.20240406.91451.tar";
         sha256 = "02nkjbn2kgq2x1kbbmqygwqzrdy48nhizsy734n3gm8fnp4p5kxp";
       };
-      packageRequires = [
-        cl-lib
-        emacs
-      ];
+      packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/yasnippet.html";
+        homepage = "https://elpa.gnu.org/devel/yasnippet.html";
         license = lib.licenses.free;
       };
     }
@@ -10552,7 +9984,7 @@
       };
       packageRequires = [ yasnippet ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/yasnippet-classic-snippets.html";
+        homepage = "https://elpa.gnu.org/devel/yasnippet-classic-snippets.html";
         license = lib.licenses.free;
       };
     }
@@ -10573,7 +10005,7 @@
       };
       packageRequires = [ ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/zones.html";
+        homepage = "https://elpa.gnu.org/devel/zones.html";
         license = lib.licenses.free;
       };
     }
@@ -10595,7 +10027,7 @@
       };
       packageRequires = [ cl-lib ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/ztree.html";
+        homepage = "https://elpa.gnu.org/devel/ztree.html";
         license = lib.licenses.free;
       };
     }
@@ -10603,7 +10035,6 @@
   zuul = callPackage (
     {
       elpaBuild,
-      emacs,
       fetchurl,
       lib,
       project,
@@ -10616,12 +10047,9 @@
         url = "https://elpa.gnu.org/devel/zuul-0.4.0.0.20230524.131806.tar";
         sha256 = "1pvfi8dp5i6h7z35h91408pz8bsval35sd7dk02v0hr6znln0pvb";
       };
-      packageRequires = [
-        emacs
-        project
-      ];
+      packageRequires = [ project ];
       meta = {
-        homepage = "https://elpa.gnu.org/packages/zuul.html";
+        homepage = "https://elpa.gnu.org/devel/zuul.html";
         license = lib.licenses.free;
       };
     }
