From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] elpa-packages: updated 2024-10-15 (from overlay)
Date: Tue, 15 Oct 2024 03:53:52 +0000
Message-ID: <348670.patch.d104116fd3e0@nixpkgs.nixlore.dev>
In-Reply-To: <348670@nixpkgs.nixlore.dev>
References: <348670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348670/commits/d104116fd3e097783194db1cd903e3683260661a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/elpa-generated.nix   | 374 +++++++++++-------
 1 file changed, 233 insertions(+), 141 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index d9839c4d46e5..b343604a9b6f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -398,10 +398,10 @@
     elpaBuild {
       pname = "async";
       ename = "async";
-      version = "1.9.8";
+      version = "1.9.9";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/async-1.9.8.tar";
-        sha256 = "0m9w7f8rgpcljsv2p6a9gwqx12whf66mbjranwwzacn98rwchh4v";
+        url = "https://elpa.gnu.org/packages/async-1.9.9.tar";
+        sha256 = "00slbyzjjn2v90lkaa9kc3wvlibs0rldh9crzjgp43y31xrzgpsg";
       };
       packageRequires = [ ];
       meta = {
@@ -419,10 +419,10 @@
     elpaBuild {
       pname = "auctex";
       ename = "auctex";
-      version = "14.0.6";
+      version = "14.0.7";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/auctex-14.0.6.tar";
-        sha256 = "0cajri7x6770wjkrasa0p2s0dvcp74fpv1znac5wdfiwhvl1i9yr";
+        url = "https://elpa.gnu.org/packages/auctex-14.0.7.tar";
+        sha256 = "1m71jr853b4d713z1k4jj73c8ba4753hv8nighx62razgmpn4ci8";
       };
       packageRequires = [ ];
       meta = {
@@ -855,10 +855,10 @@
     elpaBuild {
       pname = "brief";
       ename = "brief";
-      version = "5.91";
+      version = "5.92";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/brief-5.91.tar";
-        sha256 = "106xm23045l3ds5q04s7c6wa00ffv7rw495cjqp99nzqvvbmivcb";
+        url = "https://elpa.gnu.org/packages/brief-5.92.tar";
+        sha256 = "0nfnk5aag5w7170njdl9gq2kf48gzmbmdpz209y1vzdxw91jrwql";
       };
       packageRequires = [
         cl-lib
@@ -1014,10 +1014,10 @@
     elpaBuild {
       pname = "cape";
       ename = "cape";
-      version = "1.6";
+      version = "1.7";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/cape-1.6.tar";
-        sha256 = "1pqkdajl7nd510hxq4lph5cqj3j84mi01nl0ka2k4j8wrvb9zagn";
+        url = "https://elpa.gnu.org/packages/cape-1.7.tar";
+        sha256 = "03npj4a8g73dgrivjgc27w0c957naqhxq0hfzshdqci6mrq1gph3";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1248,10 +1248,10 @@
     elpaBuild {
       pname = "comint-mime";
       ename = "comint-mime";
-      version = "0.4";
+      version = "0.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/comint-mime-0.4.tar";
-        sha256 = "13vi973p0ahpvssv5m1pb63f2wkca0lz0nw3nsj6p4s3jzp46npa";
+        url = "https://elpa.gnu.org/packages/comint-mime-0.6.tar";
+        sha256 = "017d62n3n2jmsxb3r9jm4vk8vpapddbxfjjh8ww1vgcbzqr76zwy";
       };
       packageRequires = [ ];
       meta = {
@@ -1290,10 +1290,10 @@
     elpaBuild {
       pname = "company";
       ename = "company";
-      version = "0.10.2";
+      version = "1.0.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/company-0.10.2.tar";
-        sha256 = "1708cqrcw26y8z7inm4nzbn2y8gkan5nv5bjzc4ry8zhqz94sxkz";
+        url = "https://elpa.gnu.org/packages/company-1.0.2.tar";
+        sha256 = "00vmqra0fav0w4q13ngwpyqpxqah0ahfg7kp5l2nd0h2l8sp79qr";
       };
       packageRequires = [ ];
       meta = {
@@ -1398,6 +1398,27 @@
       };
     }
   ) { };
+  constants = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "constants";
+      ename = "constants";
+      version = "2.11.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/constants-2.11.1.tar";
+        sha256 = "0n1wa9hr0841733s6w30x1n5mmis8fpjfzl5mn7s9q12djpp20fy";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/constants.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   consult = callPackage (
     {
       compat,
@@ -1431,10 +1452,10 @@
     elpaBuild {
       pname = "consult-denote";
       ename = "consult-denote";
-      version = "0.1.1";
+      version = "0.2.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/consult-denote-0.1.1.tar";
-        sha256 = "0yhf9fifas87rs4wdapszbpx1xqyq44izjq7vzpyvdlh5a5fhhx1";
+        url = "https://elpa.gnu.org/packages/consult-denote-0.2.1.tar";
+        sha256 = "15hih62a6lyfgw3ha86hppc9wp468gslrdcnx8kcz0dlkvp0k1kx";
       };
       packageRequires = [
         consult
@@ -1448,6 +1469,7 @@
   ) { };
   consult-hoogle = callPackage (
     {
+      consult,
       elpaBuild,
       fetchurl,
       haskell-mode,
@@ -1456,12 +1478,15 @@
     elpaBuild {
       pname = "consult-hoogle";
       ename = "consult-hoogle";
-      version = "0.2.1";
+      version = "0.2.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/consult-hoogle-0.2.1.tar";
-        sha256 = "15am29sn0qx6yn8xcmdafzh1ijph10yd65cphcax02yx782hv6pr";
+        url = "https://elpa.gnu.org/packages/consult-hoogle-0.2.2.tar";
+        sha256 = "07z98nnxcaaws18by4id6c45yxlfwb9fk3p0gzll4ngym29zkd8c";
       };
-      packageRequires = [ haskell-mode ];
+      packageRequires = [
+        consult
+        haskell-mode
+      ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/consult-hoogle.html";
         license = lib.licenses.free;
@@ -1738,10 +1763,10 @@
     elpaBuild {
       pname = "cursory";
       ename = "cursory";
-      version = "1.0.1";
+      version = "1.1.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/cursory-1.0.1.tar";
-        sha256 = "09ddn7rlmznq833nsm6s6zhzrq94lrbmm1vln43hax9yf784pqbr";
+        url = "https://elpa.gnu.org/packages/cursory-1.1.0.tar";
+        sha256 = "1n2d7nxg4m4i303vmsz0cxv9p5q6630y6x2g7mq51wbc7g0zdrhc";
       };
       packageRequires = [ ];
       meta = {
@@ -1781,10 +1806,10 @@
     elpaBuild {
       pname = "dape";
       ename = "dape";
-      version = "0.14.0";
+      version = "0.16.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/dape-0.14.0.tar";
-        sha256 = "1aakk2v3nw1pl4ai9bb4h748z6bkfkilw283ndfah7jz61j90van";
+        url = "https://elpa.gnu.org/packages/dape-0.16.0.tar";
+        sha256 = "0zv2l2d91ywbi2v36kn7na94lm09zz5yyq50xdf5i44h9ridz7zw";
       };
       packageRequires = [ jsonrpc ];
       meta = {
@@ -1868,10 +1893,10 @@
     elpaBuild {
       pname = "debbugs";
       ename = "debbugs";
-      version = "0.40";
+      version = "0.41";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/debbugs-0.40.tar";
-        sha256 = "1agms2il38lgz02g4fswil9x5j1xwpl8kvhbd48jcx57nq18a7bl";
+        url = "https://elpa.gnu.org/packages/debbugs-0.41.tar";
+        sha256 = "0nchb7dnkrn34nh3bi0k5xmsn3da9m9v4iksh18045mfj6wn6bl5";
       };
       packageRequires = [ soap-client ];
       meta = {
@@ -1915,10 +1940,10 @@
     elpaBuild {
       pname = "denote";
       ename = "denote";
-      version = "3.0.8";
+      version = "3.1.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/denote-3.0.8.tar";
-        sha256 = "0hqv0lbjjs3df2vjwx3mnyj98kl3shh9aahl2y9mnmfq4fingdi8";
+        url = "https://elpa.gnu.org/packages/denote-3.1.0.tar";
+        sha256 = "03l9ya2n0nrj72dpnflxv19k8agzl3lab7hq0aqb7vzxafjfip74";
       };
       packageRequires = [ ];
       meta = {
@@ -2177,10 +2202,10 @@
     elpaBuild {
       pname = "dired-preview";
       ename = "dired-preview";
-      version = "0.2.0";
+      version = "0.3.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/dired-preview-0.2.0.tar";
-        sha256 = "15l01javijjjjc9bycljgshg9jv3clmfnsisy7f3caqxq78sb61l";
+        url = "https://elpa.gnu.org/packages/dired-preview-0.3.0.tar";
+        sha256 = "0cfwpdh70a7n37nkwqqnjfjb6nc8mfkcry3dl95xj2wj70bavsf8";
       };
       packageRequires = [ ];
       meta = {
@@ -2485,10 +2510,10 @@
     elpaBuild {
       pname = "ediprolog";
       ename = "ediprolog";
-      version = "2.2";
+      version = "2.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ediprolog-2.2.tar";
-        sha256 = "13g8y51lvdphi1v6rdca36c0r9v35lldx5979yrccsf07h0hw5gm";
+        url = "https://elpa.gnu.org/packages/ediprolog-2.3.tar";
+        sha256 = "02ynwqhkpv4wcz87zkr9188kjmhd8s9zkfiawn7gywb5jkki6nd0";
       };
       packageRequires = [ ];
       meta = {
@@ -2506,10 +2531,10 @@
     elpaBuild {
       pname = "eev";
       ename = "eev";
-      version = "20240811";
+      version = "20241002";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/eev-20240811.tar";
-        sha256 = "1m5d0jr408fc42kk5vdkdb2kk3x4k1q7k32hwbjb7fkmp8nkv7ll";
+        url = "https://elpa.gnu.org/packages/eev-20241002.tar";
+        sha256 = "0cl65zxryr6mlhbbpb9nbmabn8vnwc17vpqr7611s79jb9a7xsvf";
       };
       packageRequires = [ ];
       meta = {
@@ -2527,10 +2552,10 @@
     elpaBuild {
       pname = "ef-themes";
       ename = "ef-themes";
-      version = "1.7.0";
+      version = "1.8.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ef-themes-1.7.0.tar";
-        sha256 = "0d6rpwk1z9sc1yzfc4d4icb43pqwvdfvqap1m4r4aajvc5kasq1v";
+        url = "https://elpa.gnu.org/packages/ef-themes-1.8.0.tar";
+        sha256 = "0fv7m4cd4sdn8skx5li8g41kyjniwzfp8sn7jd9s4f7wzls5rnay";
       };
       packageRequires = [ ];
       meta = {
@@ -2706,10 +2731,10 @@
     elpaBuild {
       pname = "ellama";
       ename = "ellama";
-      version = "0.11.13";
+      version = "0.11.14";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ellama-0.11.13.tar";
-        sha256 = "1i5pn976a8y3b6927wq51cy9adjipn7xqlmdxy9gnhfnjsma2446";
+        url = "https://elpa.gnu.org/packages/ellama-0.11.14.tar";
+        sha256 = "1xd1pj02kgz83wsvygi5p7hlzx2898d38jmwq899qzpjn80jajb1";
       };
       packageRequires = [
         compat
@@ -2809,10 +2834,10 @@
     elpaBuild {
       pname = "ement";
       ename = "ement";
-      version = "0.15.1";
+      version = "0.16";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ement-0.15.1.tar";
-        sha256 = "1n1kxj5p6c6cnz6z54zayyb9lr6l54crfh5im2pbwpai1bk8lsld";
+        url = "https://elpa.gnu.org/packages/ement-0.16.tar";
+        sha256 = "1c496sm9lad5m18pjfwnqf6l1kjrnyayip8flj1ijm13996c3mp3";
       };
       packageRequires = [
         map
@@ -3097,10 +3122,10 @@
     elpaBuild {
       pname = "exwm";
       ename = "exwm";
-      version = "0.31";
+      version = "0.32";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/exwm-0.31.tar";
-        sha256 = "1i1k8w641n2fd6xifl92pvvq0s0b820lq76d1cyc7iyaqs44w9qq";
+        url = "https://elpa.gnu.org/packages/exwm-0.32.tar";
+        sha256 = "0k3c7grgkkpgd0r8b9vsqa5ywhb4vwxr3wfjyfxw8xy0yq7y0jvn";
       };
       packageRequires = [
         compat
@@ -3317,10 +3342,10 @@
     elpaBuild {
       pname = "fontaine";
       ename = "fontaine";
-      version = "2.0.0";
+      version = "2.1.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/fontaine-2.0.0.tar";
-        sha256 = "1h3hsqfx16ff0s776xvnafrlmj0m0r66hjra1mq2j55ahvh0aavk";
+        url = "https://elpa.gnu.org/packages/fontaine-2.1.0.tar";
+        sha256 = "10wywr7h4li99zxw3mzmy44rnkvii8rwri23b7vkacvhv3z8sfrf";
       };
       packageRequires = [ ];
       meta = {
@@ -3766,10 +3791,10 @@
     elpaBuild {
       pname = "greader";
       ename = "greader";
-      version = "0.11.15";
+      version = "0.11.18";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/greader-0.11.15.tar";
-        sha256 = "0052gsjdqnlxgwd8l3h3x2zh2lzw76cwfdxvgxdk6x1g4cvhmjbx";
+        url = "https://elpa.gnu.org/packages/greader-0.11.18.tar";
+        sha256 = "122mvjcbvi7dzggx1dl02iw9jl0h33l8ka4mzvlr6sl0wwwzfpr8";
       };
       packageRequires = [
         compat
@@ -4064,6 +4089,28 @@
       };
     }
   ) { };
+  indent-bars = callPackage (
+    {
+      compat,
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "indent-bars";
+      ename = "indent-bars";
+      version = "0.8";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/indent-bars-0.8.tar";
+        sha256 = "0sy34xkghlwndyrismdrrsgnsz2901j8pdpfy8drbka6x4g6x36k";
+      };
+      packageRequires = [ compat ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/indent-bars.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   inspector = callPackage (
     {
       elpaBuild,
@@ -4073,10 +4120,10 @@
     elpaBuild {
       pname = "inspector";
       ename = "inspector";
-      version = "0.37";
+      version = "0.38";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/inspector-0.37.tar";
-        sha256 = "0825qd5ldx63li3vf89dsizn6w2gj87jn16yrfw0bxxn5jg255a0";
+        url = "https://elpa.gnu.org/packages/inspector-0.38.tar";
+        sha256 = "1b0hb8cd85p41kzalkkg698qx515gzrr85d6j7wn2b8h3rrpp3g4";
       };
       packageRequires = [ ];
       meta = {
@@ -4558,10 +4605,10 @@
     elpaBuild {
       pname = "kubed";
       ename = "kubed";
-      version = "0.3.2";
+      version = "0.4.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/kubed-0.3.2.tar";
-        sha256 = "1adr74gdfvg9djd8hr457jgx2p08drc235l3p4ni76fnjngki1z2";
+        url = "https://elpa.gnu.org/packages/kubed-0.4.1.tar";
+        sha256 = "1p0r6jcwydh25ff613imr49yjw4hhy9wcxlzxrk3d2szipj4q8hs";
       };
       packageRequires = [ ];
       meta = {
@@ -4814,10 +4861,10 @@
     elpaBuild {
       pname = "llm";
       ename = "llm";
-      version = "0.17.1";
+      version = "0.17.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/llm-0.17.1.tar";
-        sha256 = "15raqqychsag53q4pnlh6iwzb81z9zmi7nd0x5zkfpf4q71llsxc";
+        url = "https://elpa.gnu.org/packages/llm-0.17.4.tar";
+        sha256 = "01a4vnbffrh53q1j2if63a05j4859rzrrf7p3fisfbfj1cr2ywvw";
       };
       packageRequires = [ plz ];
       meta = {
@@ -4940,10 +4987,10 @@
     elpaBuild {
       pname = "logos";
       ename = "logos";
-      version = "1.1.1";
+      version = "1.2.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/logos-1.1.1.tar";
-        sha256 = "0dyy1y6225kbmsl5zy4hp0bdnnp06l05m8zqxc22alsivy2qvkjb";
+        url = "https://elpa.gnu.org/packages/logos-1.2.0.tar";
+        sha256 = "0a609jfgfwq71ksxw4h2q25qbix75yrf7vm0dfpyzjvgcmqiviab";
       };
       packageRequires = [ ];
       meta = {
@@ -5302,10 +5349,10 @@
     elpaBuild {
       pname = "modus-themes";
       ename = "modus-themes";
-      version = "4.4.0";
+      version = "4.5.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/modus-themes-4.4.0.tar";
-        sha256 = "1bqvyf8xq55dligwqhw4d6z9bv529rhnijxv5y5gdlzap973bf71";
+        url = "https://elpa.gnu.org/packages/modus-themes-4.5.0.tar";
+        sha256 = "1f75rkl6bvqsc2s4fz67rk3h3fl9qw4vay0dj1agas4x0zskm89v";
       };
       packageRequires = [ ];
       meta = {
@@ -5706,10 +5753,10 @@
     elpaBuild {
       pname = "oauth2";
       ename = "oauth2";
-      version = "0.16";
+      version = "0.17";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/oauth2-0.16.tar";
-        sha256 = "0bz4gqg5bhv6zk875q7sb0y56yvylnv0chj77ivjjpkha6rdp311";
+        url = "https://elpa.gnu.org/packages/oauth2-0.17.tar";
+        sha256 = "0ah0h3k6hiqm977414kyg96r6rrvnwvik3hz3ra3r0mxx7lksqha";
       };
       packageRequires = [
         cl-lib
@@ -5851,6 +5898,7 @@
   ) { };
   orderless = callPackage (
     {
+      compat,
       elpaBuild,
       fetchurl,
       lib,
@@ -5858,12 +5906,12 @@
     elpaBuild {
       pname = "orderless";
       ename = "orderless";
-      version = "1.1";
+      version = "1.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/orderless-1.1.tar";
-        sha256 = "1qjxln21ydc86kabk5kwa6ky40qjqcrk5nmc92w42x3ypxs711f3";
+        url = "https://elpa.gnu.org/packages/orderless-1.2.tar";
+        sha256 = "1iyfnvwqwn8y4bkv25zw15y8yy5dm89kyk7wlxw0al22bhfc2cm7";
       };
-      packageRequires = [ ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/orderless.html";
         license = lib.licenses.free;
@@ -5879,10 +5927,10 @@
     elpaBuild {
       pname = "org";
       ename = "org";
-      version = "9.7.10";
+      version = "9.7.12";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/org-9.7.10.tar";
-        sha256 = "0rabxq2diikdwifybril1b9cxkwry7agyw8gsdyf1n800f8vq5ka";
+        url = "https://elpa.gnu.org/packages/org-9.7.12.tar";
+        sha256 = "0v0mims57k5ffaf9i8szmrq3zvk3zd7xz7386k8lwc58mmhhdw15";
       };
       packageRequires = [ ];
       meta = {
@@ -6351,6 +6399,28 @@
       };
     }
   ) { };
+  phpinspect = callPackage (
+    {
+      compat,
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "phpinspect";
+      ename = "phpinspect";
+      version = "2.1.0";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/phpinspect-2.1.0.tar";
+        sha256 = "1ic5dnp2sgahzpfxxgkfbk5as91l23vs1ly23b1igi3b4ajcaqjz";
+      };
+      packageRequires = [ compat ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/phpinspect.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   phps-mode = callPackage (
     {
       elpaBuild,
@@ -6573,10 +6643,10 @@
     elpaBuild {
       pname = "posframe";
       ename = "posframe";
-      version = "1.4.3";
+      version = "1.4.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/posframe-1.4.3.tar";
-        sha256 = "1kw37dhyd6qxj0h2qpzi539jrgc0pj90psf2k58z4jc9199bgsax";
+        url = "https://elpa.gnu.org/packages/posframe-1.4.4.tar";
+        sha256 = "18cvfr2jxwsnsdg9f8wr0g64rkk6q1cc4gchrw76lnnknanidpk7";
       };
       packageRequires = [ ];
       meta = {
@@ -6723,10 +6793,10 @@
     elpaBuild {
       pname = "pulsar";
       ename = "pulsar";
-      version = "1.0.1";
+      version = "1.1.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/pulsar-1.0.1.tar";
-        sha256 = "0xljxkls6lckfg5whx2kb44dp67q2jfs7cbk6ih5b3zm6h599d4k";
+        url = "https://elpa.gnu.org/packages/pulsar-1.1.0.tar";
+        sha256 = "0hs65y2avl8w5g4zd68sdg4rl4q15ac53xlbc4qrfjynlajma6mm";
       };
       packageRequires = [ ];
       meta = {
@@ -6766,16 +6836,17 @@
       elpaBuild,
       fetchurl,
       lib,
+      pyim,
     }:
     elpaBuild {
       pname = "pyim-basedict";
       ename = "pyim-basedict";
-      version = "0.5.4";
+      version = "0.5.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/pyim-basedict-0.5.4.tar";
-        sha256 = "0i42i9jr0p940w17fjjrzd258winjl7sv4g423ihd6057xmdpyd8";
+        url = "https://elpa.gnu.org/packages/pyim-basedict-0.5.5.tar";
+        sha256 = "04sfiywyrvilymg013gk81ya0ax6p24d4zyrjg8limjw0fn1b347";
       };
-      packageRequires = [ ];
+      packageRequires = [ pyim ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/pyim-basedict.html";
         license = lib.licenses.free;
@@ -6939,10 +7010,10 @@
     elpaBuild {
       pname = "rcirc-sqlite";
       ename = "rcirc-sqlite";
-      version = "1.0.2";
+      version = "1.0.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/rcirc-sqlite-1.0.2.tar";
-        sha256 = "128wq3mm2ckcchly6c31i87jrkq19q7ysvx5fg34jhjg53dkrz28";
+        url = "https://elpa.gnu.org/packages/rcirc-sqlite-1.0.3.tar";
+        sha256 = "11m6n93qwfkn6jhn3vlvdz48wsqixlkbwbxsx3qdyj8jmjqpjvz6";
       };
       packageRequires = [ ];
       meta = {
@@ -7174,10 +7245,10 @@
     elpaBuild {
       pname = "rec-mode";
       ename = "rec-mode";
-      version = "1.9.3";
+      version = "1.9.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/rec-mode-1.9.3.tar";
-        sha256 = "00hps4pi7r20qqqlfl8g5dqwipgyqqrhxc4hi5igl0rg563jc1wx";
+        url = "https://elpa.gnu.org/packages/rec-mode-1.9.4.tar";
+        sha256 = "0pi483g5qgz6gvyi13a4ldfbkaad3xkad08aqfcnmsdylvc9zzma";
       };
       packageRequires = [ ];
       meta = {
@@ -7554,6 +7625,27 @@
       };
     }
   ) { };
+  show-font = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "show-font";
+      ename = "show-font";
+      version = "0.1.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/show-font-0.1.1.tar";
+        sha256 = "0l7l2kx5kq5p5kzigj0h3dwsf2hbcz8xlj06bz5m91gjblm3q6pd";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/show-font.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   sisu-mode = callPackage (
     {
       elpaBuild,
@@ -8274,10 +8366,10 @@
     elpaBuild {
       pname = "taxy-magit-section";
       ename = "taxy-magit-section";
-      version = "0.14";
+      version = "0.14.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/taxy-magit-section-0.14.tar";
-        sha256 = "13xwhqlvzfkm5gpprv683r8jri6wy54bhbzg3wiw3m020hqw6ygi";
+        url = "https://elpa.gnu.org/packages/taxy-magit-section-0.14.3.tar";
+        sha256 = "16j1a2vx9awr5vk1x3i1m526ym6836zxlypx1f50fcwjy0w8q8a3";
       };
       packageRequires = [
         magit-section
@@ -8377,7 +8469,6 @@
   ) { };
   tex-parens = callPackage (
     {
-      auctex,
       elpaBuild,
       fetchurl,
       lib,
@@ -8385,12 +8476,12 @@
     elpaBuild {
       pname = "tex-parens";
       ename = "tex-parens";
-      version = "0.4";
+      version = "0.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/tex-parens-0.4.tar";
-        sha256 = "08mj18sh32z61kjizf3y6bb0zvb6qgdhrk9q7b15bi5mllk834zd";
+        url = "https://elpa.gnu.org/packages/tex-parens-0.6.tar";
+        sha256 = "0pgzs0fw2ijns2xqbyq7whlhjjrhp0axja0381q9v75c7fxrp6ba";
       };
-      packageRequires = [ auctex ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tex-parens.html";
         license = lib.licenses.free;
@@ -8463,6 +8554,7 @@
   ) { };
   tmr = callPackage (
     {
+      compat,
       elpaBuild,
       fetchurl,
       lib,
@@ -8470,12 +8562,12 @@
     elpaBuild {
       pname = "tmr";
       ename = "tmr";
-      version = "0.4.0";
+      version = "1.0.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/tmr-0.4.0.tar";
-        sha256 = "0vvsanjs6b9m3gxm84qr0ywwdj0378y5jkv1nzqdn980rfgfimsv";
+        url = "https://elpa.gnu.org/packages/tmr-1.0.0.tar";
+        sha256 = "02dj5kh8ayhfy1w9vy77s7izz4495n4jkcbw6xscc8wyfml0j15f";
       };
-      packageRequires = [ ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/tmr.html";
         license = lib.licenses.free;
@@ -8559,10 +8651,10 @@
     elpaBuild {
       pname = "tramp";
       ename = "tramp";
-      version = "2.7.1.1";
+      version = "2.7.1.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/tramp-2.7.1.1.tar";
-        sha256 = "1b14gwgfwx9n01mvbpi8q8lr9n4ik8lm580b8dvcaz456pm7bxb8";
+        url = "https://elpa.gnu.org/packages/tramp-2.7.1.3.tar";
+        sha256 = "0ii16y283yidql05f69yx0x2jf71w8niq5k8mlrqq05z5h4h3sw3";
       };
       packageRequires = [ ];
       meta = {
@@ -8645,10 +8737,10 @@
     elpaBuild {
       pname = "transient";
       ename = "transient";
-      version = "0.7.4";
+      version = "0.7.7";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/transient-0.7.4.tar";
-        sha256 = "00fcrbdk7gxaa25n5j1g688mlislnyj6w4743870liavvg982z9w";
+        url = "https://elpa.gnu.org/packages/transient-0.7.7.tar";
+        sha256 = "07c1n76nlchm5pp74hnx7bkwiibpal1ajdkmj559ja3099rgghkx";
       };
       packageRequires = [
         compat
@@ -8739,10 +8831,10 @@
     elpaBuild {
       pname = "triples";
       ename = "triples";
-      version = "0.3.5";
+      version = "0.4.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/triples-0.3.5.tar";
-        sha256 = "1wvmfw8yc7nh42f1skmpxqz5f57vkhg7x2cdngpq11lqbgvypj7m";
+        url = "https://elpa.gnu.org/packages/triples-0.4.0.tar";
+        sha256 = "0g29i33bmh9gh4mmk92h6vhhw42k1f2ph02qlrasn0w5fq3pg8vp";
       };
       packageRequires = [ seq ];
       meta = {
@@ -8868,10 +8960,10 @@
     elpaBuild {
       pname = "urgrep";
       ename = "urgrep";
-      version = "0.5.0";
+      version = "0.5.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/urgrep-0.5.0.tar";
-        sha256 = "14vga04hf03hj1ilcpl3qblmb7mhl9j0qwkq2whbc50p98avkhqi";
+        url = "https://elpa.gnu.org/packages/urgrep-0.5.1.tar";
+        sha256 = "1g0gcd3ayqjaj5yl95psh8qnjgaxd6l4r8gn4wlj5pnjnkz4llmv";
       };
       packageRequires = [
         compat
@@ -8963,10 +9055,10 @@
     elpaBuild {
       pname = "use-package";
       ename = "use-package";
-      version = "2.4.5";
+      version = "2.4.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/use-package-2.4.5.tar";
-        sha256 = "060bbrbmx3psv4jkn95zjyhbyfidip86sfi8975fhqcc0aagnwhp";
+        url = "https://elpa.gnu.org/packages/use-package-2.4.6.tar";
+        sha256 = "0idy78mpg9zikjqfg431q7fd34mwz18blvp6yq1bf29q582a9jyf";
       };
       packageRequires = [ bind-key ];
       meta = {
@@ -9158,10 +9250,10 @@
     elpaBuild {
       pname = "verilog-mode";
       ename = "verilog-mode";
-      version = "2024.3.1.121933719";
+      version = "2024.10.9.140346409";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/verilog-mode-2024.3.1.121933719.tar";
-        sha256 = "1z0mbd5sbbq2prhc0vfpqd4h4a6jwl5fqyrnl39yp05zm66va34w";
+        url = "https://elpa.gnu.org/packages/verilog-mode-2024.10.9.140346409.tar";
+        sha256 = "1hm0id8sivb7znvw1f63asbs4sf4v6hkimr0j8bqqda3h9sz197l";
       };
       packageRequires = [ ];
       meta = {
@@ -9613,10 +9705,10 @@
     elpaBuild {
       pname = "wrap-search";
       ename = "wrap-search";
-      version = "4.16.19";
+      version = "4.17.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/wrap-search-4.16.19.tar";
-        sha256 = "1qrvn5cxvd5sl18hyn979f9kany5vnypbflkhzmxas5q0n2miyfw";
+        url = "https://elpa.gnu.org/packages/wrap-search-4.17.6.tar";
+        sha256 = "0wq0fw5ry5fnp96q9bffawc1vdl4p6kknwhlyf4xypmja011afys";
       };
       packageRequires = [ ];
       meta = {
@@ -9634,10 +9726,10 @@
     elpaBuild {
       pname = "xclip";
       ename = "xclip";
-      version = "1.11";
+      version = "1.11.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/xclip-1.11.tar";
-        sha256 = "081k9azz9jnmjmqlcc1yw9s4nziac772lw75xcm78fgsfrx42hmr";
+        url = "https://elpa.gnu.org/packages/xclip-1.11.1.tar";
+        sha256 = "0raqlpskjrkxv7a0q5ikq8dqf2h21g0vcxdw03vqcah2v43zxflx";
       };
       packageRequires = [ ];
       meta = {
