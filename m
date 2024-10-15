From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nongnu-packages: updated 2024-10-15 (from overlay)
Date: Tue, 15 Oct 2024 03:53:55 +0000
Message-ID: <348670.patch.375810631e0a@nixpkgs.nixlore.dev>
In-Reply-To: <348670@nixpkgs.nixlore.dev>
References: <348670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348670/commits/375810631e0a73c6c94e940acef15b1632187a56
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/nongnu-generated.nix | 234 +++++++++++-------
 1 file changed, 141 insertions(+), 93 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
index 832fc2c9b16f..e4b11ec07df7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
@@ -135,10 +135,10 @@
     elpaBuild {
       pname = "anzu";
       ename = "anzu";
-      version = "0.64";
+      version = "0.66";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/anzu-0.64.tar";
-        sha256 = "0mv4xiy3481d5r4rypmw7nn1hjmsvlfz5dhgmpn6cqbpzkgb6zjb";
+        url = "https://elpa.nongnu.org/nongnu/anzu-0.66.tar";
+        sha256 = "17pyi02mydv59g5qwdzmf1rymkvvg52kx4b8n45pkwkhrwdmj2g3";
       };
       packageRequires = [ ];
       meta = {
@@ -453,10 +453,10 @@
     elpaBuild {
       pname = "buttercup";
       ename = "buttercup";
-      version = "1.35";
+      version = "1.36";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/buttercup-1.35.tar";
-        sha256 = "0b9dxbn7pni2203xdg289ymkmhf458898i2lh7aplppmh68bms2c";
+        url = "https://elpa.nongnu.org/nongnu/buttercup-1.36.tar";
+        sha256 = "1glcsigj1s796xr9wps6a5mzrdl5qlfvmsnsa2yp5cwhkb9h1f50";
       };
       packageRequires = [ ];
       meta = {
@@ -516,10 +516,10 @@
     elpaBuild {
       pname = "cdlatex";
       ename = "cdlatex";
-      version = "4.18.4";
+      version = "4.18.5";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/cdlatex-4.18.4.tar";
-        sha256 = "174i72z3pyxsbagqk7g8d84282fh3y3ipv0bcghrgqjznxdjx427";
+        url = "https://elpa.nongnu.org/nongnu/cdlatex-4.18.5.tar";
+        sha256 = "0d7ivpxkn7a4cam0cmgar9s0r943ni046dfn6z9k50zhzhaxcw6y";
       };
       packageRequires = [ ];
       meta = {
@@ -544,10 +544,10 @@
     elpaBuild {
       pname = "cider";
       ename = "cider";
-      version = "1.15.1";
+      version = "1.16.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/cider-1.15.1.tar";
-        sha256 = "0qfh98hrlxpr71jqgsghmv687sp90iaffcgb7q5candcq8dscfb6";
+        url = "https://elpa.nongnu.org/nongnu/cider-1.16.0.tar";
+        sha256 = "1chp9ixd0k6yv4m727si6pgn2kys3zi5xkiq88xbv7bjcjryqmgz";
       };
       packageRequires = [
         clojure-mode
@@ -1116,10 +1116,10 @@
     elpaBuild {
       pname = "elpher";
       ename = "elpher";
-      version = "3.6.2";
+      version = "3.6.3";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/elpher-3.6.2.tar";
-        sha256 = "168cyhkp2q57k26r961c3g521qf8gj2b5rl8k1fg4z60y63s1rpk";
+        url = "https://elpa.nongnu.org/nongnu/elpher-3.6.3.tar";
+        sha256 = "0vjsb2jfgnf9jya14zigy2jcd8agxsncm7cxg61jm940jyvs8fsq";
       };
       packageRequires = [ ];
       meta = {
@@ -1137,10 +1137,10 @@
     elpaBuild {
       pname = "emacsql";
       ename = "emacsql";
-      version = "4.0.1";
+      version = "4.0.3";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/emacsql-4.0.1.tar";
-        sha256 = "0098ixlx70vx4mxlcyddkij9aj4sgcf7p699cii0pz51lg9bymc0";
+        url = "https://elpa.nongnu.org/nongnu/emacsql-4.0.3.tar";
+        sha256 = "1179z8d5mzhmnq2b1q9pf450jflxvrk5y2i3hzdl8lvd4nrm6kgw";
       };
       packageRequires = [ ];
       meta = {
@@ -1785,10 +1785,10 @@
     elpaBuild {
       pname = "geiser";
       ename = "geiser";
-      version = "0.31";
+      version = "0.31.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/geiser-0.31.tar";
-        sha256 = "0szyasza76ak4qny9v9i3sk1m3mahlxcvvsk078q8rp9cms5lzkv";
+        url = "https://elpa.nongnu.org/nongnu/geiser-0.31.1.tar";
+        sha256 = "14d8syc51fkagc5isb8pym7mq5bw6ng83qxv1g5dnnj7nydl0gcr";
       };
       packageRequires = [ project ];
       meta = {
@@ -1918,10 +1918,10 @@
     elpaBuild {
       pname = "geiser-guile";
       ename = "geiser-guile";
-      version = "0.28.2";
+      version = "0.28.3";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/geiser-guile-0.28.2.tar";
-        sha256 = "02s44dj6cr6fmiby6yljil7cgp00h31h3fs1a428lr3v51z1i38m";
+        url = "https://elpa.nongnu.org/nongnu/geiser-guile-0.28.3.tar";
+        sha256 = "163p8ll68qdgpz6l1ixwcmffcsv1kas095davgwgq001hfx9db5x";
       };
       packageRequires = [
         geiser
@@ -2085,10 +2085,10 @@
     elpaBuild {
       pname = "gnosis";
       ename = "gnosis";
-      version = "0.4.1";
+      version = "0.4.5";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/gnosis-0.4.1.tar";
-        sha256 = "1iqpssf3gxv54gig718529y3cfjybvvjcvndzhjsiyw5b33pkbby";
+        url = "https://elpa.nongnu.org/nongnu/gnosis-0.4.5.tar";
+        sha256 = "00rca3rfij2c8120kzs8wc6xsarpcj20gzwys05c7fhf7j8l5bdy";
       };
       packageRequires = [
         compat
@@ -2259,10 +2259,10 @@
     elpaBuild {
       pname = "gptel";
       ename = "gptel";
-      version = "0.9.0";
+      version = "0.9.5";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/gptel-0.9.0.tar";
-        sha256 = "1crcng1h6i64h6l3pha96k3hy2hga73pp0wy4i9gdrc1ra0dbjf4";
+        url = "https://elpa.nongnu.org/nongnu/gptel-0.9.5.tar";
+        sha256 = "0ixji76xaqkm0ziidjmanax4q0xqyj1qcwva6r5sbsks6gpmrziv";
       };
       packageRequires = [
         compat
@@ -2423,6 +2423,27 @@
       };
     }
   ) { };
+  haskell-ts-mode = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "haskell-ts-mode";
+      ename = "haskell-ts-mode";
+      version = "1";
+      src = fetchurl {
+        url = "https://elpa.nongnu.org/nongnu/haskell-ts-mode-1.tar";
+        sha256 = "16x2dr64f6s8837pl7dn7my3xpfc0x11p556r1ds5hwg0c82ikh4";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.nongnu.org/nongnu/haskell-ts-mode.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   helm = callPackage (
     {
       elpaBuild,
@@ -2434,10 +2455,10 @@
     elpaBuild {
       pname = "helm";
       ename = "helm";
-      version = "3.9.9";
+      version = "4.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/helm-3.9.9.tar";
-        sha256 = "1k3jq2miivj881h0mpl68zgd229kj50axynsgxizdddg56nfsdm0";
+        url = "https://elpa.nongnu.org/nongnu/helm-4.0.tar";
+        sha256 = "1nvdadphkqizrpd92wp9n8dhbqp7dh7m4vhpxf9m18hqwrwsbm0v";
       };
       packageRequires = [
         helm-core
@@ -2459,10 +2480,10 @@
     elpaBuild {
       pname = "helm-core";
       ename = "helm-core";
-      version = "3.9.9";
+      version = "4.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/helm-core-3.9.9.tar";
-        sha256 = "067x4g19w032671545bfah4262xyhgnwxkaw8pdk4fqd5znw0yck";
+        url = "https://elpa.nongnu.org/nongnu/helm-core-4.0.tar";
+        sha256 = "043pavv01m7frhdvfnp3f1xfbs1xjv43p1xs96yg75gyg1cigfd5";
       };
       packageRequires = [ async ];
       meta = {
@@ -2564,10 +2585,10 @@
     elpaBuild {
       pname = "htmlize";
       ename = "htmlize";
-      version = "1.56";
+      version = "1.58";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/htmlize-1.56.tar";
-        sha256 = "0s4k5q8b4grx3zyrryxcqahixkpzcni2qqnmm07axfxpgcqcnk9c";
+        url = "https://elpa.nongnu.org/nongnu/htmlize-1.58.tar";
+        sha256 = "1vd7pq8rrxnc5x2nc6qjjkh3hyk89m7g8zdijpw463d4v6wrrfpx";
       };
       packageRequires = [ ];
       meta = {
@@ -2583,6 +2604,7 @@
       fetchurl,
       lib,
       map,
+      org,
       persist,
       plz,
       taxy-magit-section,
@@ -2591,14 +2613,15 @@
     elpaBuild {
       pname = "hyperdrive";
       ename = "hyperdrive";
-      version = "0.3";
+      version = "0.4.2";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/hyperdrive-0.3.tar";
-        sha256 = "03r5qx3a0w1ll4ql7nrjgp19cnk7rrf7ibvj8gd57gqqihkdmqqw";
+        url = "https://elpa.nongnu.org/nongnu/hyperdrive-0.4.2.tar";
+        sha256 = "19cgx0x54xj2z98m8mr1xmz0bbja0nilh8n47mkbnzmcqidv75gq";
       };
       packageRequires = [
         compat
         map
+        org
         persist
         plz
         taxy-magit-section
@@ -2610,6 +2633,32 @@
       };
     }
   ) { };
+  hyperdrive-org-transclusion = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      hyperdrive,
+      lib,
+      org-transclusion,
+    }:
+    elpaBuild {
+      pname = "hyperdrive-org-transclusion";
+      ename = "hyperdrive-org-transclusion";
+      version = "0.2";
+      src = fetchurl {
+        url = "https://elpa.nongnu.org/nongnu/hyperdrive-org-transclusion-0.2.tar";
+        sha256 = "1zbhbsfrdcc5mfkpbzwkyn9bgapf8hs0jzy14lv9d5g99wskzbis";
+      };
+      packageRequires = [
+        hyperdrive
+        org-transclusion
+      ];
+      meta = {
+        homepage = "https://elpa.nongnu.org/nongnu/hyperdrive-org-transclusion.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   idle-highlight-mode = callPackage (
     {
       elpaBuild,
@@ -2840,10 +2889,10 @@
     elpaBuild {
       pname = "julia-mode";
       ename = "julia-mode";
-      version = "0.4";
+      version = "1.0.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/julia-mode-0.4.tar";
-        sha256 = "15x63nwq6rh1yxwwd8hf0a8nznws8gzxqiw45n6pv8vp8h2v3fsi";
+        url = "https://elpa.nongnu.org/nongnu/julia-mode-1.0.0.tar";
+        sha256 = "02xab8qhf1z4cdn847n9ar2g65843qknca88jkaa94zzkxpv2bi1";
       };
       packageRequires = [ ];
       meta = {
@@ -2969,7 +3018,6 @@
       dash,
       elpaBuild,
       fetchurl,
-      git-commit,
       lib,
       magit-section,
       seq,
@@ -2979,15 +3027,14 @@
     elpaBuild {
       pname = "magit";
       ename = "magit";
-      version = "4.0.0";
+      version = "4.1.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/magit-4.0.0.tar";
-        sha256 = "0sii8gr69j29fzvcdyabnabldkvi6r5dpiamfs3bsmh66vf8wvjh";
+        url = "https://elpa.nongnu.org/nongnu/magit-4.1.1.tar";
+        sha256 = "0rjxlrs5ik6mqnvs9mz2pjmz23np3ch0ybkzimd9ji70283fyif6";
       };
       packageRequires = [
         compat
         dash
-        git-commit
         magit-section
         seq
         transient
@@ -3011,10 +3058,10 @@
     elpaBuild {
       pname = "magit-section";
       ename = "magit-section";
-      version = "4.0.0";
+      version = "4.1.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/magit-section-4.0.0.tar";
-        sha256 = "1dyw275qfnpz7fs1s952b9fl9vgfzfk8aiclznfhhl43nvxxglb7";
+        url = "https://elpa.nongnu.org/nongnu/magit-section-4.1.1.tar";
+        sha256 = "1vbfvnmmm026zk098vxk21zh8r444cy476br4b6y20lhnniybh7s";
       };
       packageRequires = [
         compat
@@ -3059,10 +3106,10 @@
     elpaBuild {
       pname = "mastodon";
       ename = "mastodon";
-      version = "1.0.26";
+      version = "1.0.27";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/mastodon-1.0.26.tar";
-        sha256 = "1p4nzgw8rf7zx4z17nn7bdh106qdhb54m20dkkz43wr4dgqp61bn";
+        url = "https://elpa.nongnu.org/nongnu/mastodon-1.0.27.tar";
+        sha256 = "0kbbzmqnnh0pvd215660p1c2wljnxr5139vs17k9cnh8n5qsddjr";
       };
       packageRequires = [
         persist
@@ -3400,10 +3447,10 @@
     elpaBuild {
       pname = "org-contrib";
       ename = "org-contrib";
-      version = "0.4.2";
+      version = "0.6";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/org-contrib-0.4.2.tar";
-        sha256 = "1v1g359dqyq8h4y5rjhllc93dq1vysnfk23lqn3smdvdi3ba9zlr";
+        url = "https://elpa.nongnu.org/nongnu/org-contrib-0.6.tar";
+        sha256 = "02rpy7psjp1mj2nbzzbc06i4961m83hkq5ndks56mfkcz4hdhj2m";
       };
       packageRequires = [ org ];
       meta = {
@@ -3471,10 +3518,10 @@
     elpaBuild {
       pname = "org-mime";
       ename = "org-mime";
-      version = "0.3.3";
+      version = "0.3.4";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/org-mime-0.3.3.tar";
-        sha256 = "1ylsdfifa4ykrf5vncnnj6v2bgc3ixlskgxb1v7qggmkb5mzy2yv";
+        url = "https://elpa.nongnu.org/nongnu/org-mime-0.3.4.tar";
+        sha256 = "06ard0fndp1iffd8lqqrf4dahbxkh76blava9s6xzxf75zzmlsyj";
       };
       packageRequires = [ ];
       meta = {
@@ -3633,10 +3680,10 @@
     elpaBuild {
       pname = "package-lint";
       ename = "package-lint";
-      version = "0.23";
+      version = "0.24";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/package-lint-0.23.tar";
-        sha256 = "116kc7j0g2r8fzyb07b7xb767wzjqnigi504r0rb7cc93b44c4gg";
+        url = "https://elpa.nongnu.org/nongnu/package-lint-0.24.tar";
+        sha256 = "1cdm86vyi3whq2gmb3dfkzir6hx2pf5m0yxg8pfj7ja31jfi4r25";
       };
       packageRequires = [ let-alist ];
       meta = {
@@ -3833,10 +3880,10 @@
     elpaBuild {
       pname = "php-mode";
       ename = "php-mode";
-      version = "1.25.1";
+      version = "1.26.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/php-mode-1.25.1.tar";
-        sha256 = "1cfk7nq5x2p4adcf6q9igsh2jm0sdmsaf5l2sqx4idda28vp3gwc";
+        url = "https://elpa.nongnu.org/nongnu/php-mode-1.26.1.tar";
+        sha256 = "151hk9kmwlaq243qfwh2s1vqk5xsyikl9gj5b65ywhhf326dirz1";
       };
       packageRequires = [ ];
       meta = {
@@ -3960,10 +4007,10 @@
     elpaBuild {
       pname = "racket-mode";
       ename = "racket-mode";
-      version = "1.0.20240813.124142";
+      version = "1.0.20241001.105847";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/racket-mode-1.0.20240813.124142.tar";
-        sha256 = "0arsrq5lp8a6s6gh2dwc4m43f7gmhrwlpgxn6xsglscpvhlrair8";
+        url = "https://elpa.nongnu.org/nongnu/racket-mode-1.0.20241001.105847.tar";
+        sha256 = "0wwg30wbigmnb7yz9wc2yrq58jzysd2vp1g2324lbc95z61ng5yd";
       };
       packageRequires = [ ];
       meta = {
@@ -4128,10 +4175,10 @@
     elpaBuild {
       pname = "rust-mode";
       ename = "rust-mode";
-      version = "1.0.5";
+      version = "1.0.6";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/rust-mode-1.0.5.tar";
-        sha256 = "1cilbf4yw4723bn1vh9ww79875fxh0r1j2c7wxjqfjk5xnx4s6q4";
+        url = "https://elpa.nongnu.org/nongnu/rust-mode-1.0.6.tar";
+        sha256 = "1x2hj5rhdcm9hdnr78430jh1ycwjiva5vv7xqm7758vcxw7x0nag";
       };
       packageRequires = [ ];
       meta = {
@@ -4488,10 +4535,10 @@
     elpaBuild {
       pname = "subed";
       ename = "subed";
-      version = "1.2.14";
+      version = "1.2.16";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/subed-1.2.14.tar";
-        sha256 = "0kzb054radxq9hqviadmbr4cln39yp7yz4inq4ip52rd3qdm8vy4";
+        url = "https://elpa.nongnu.org/nongnu/subed-1.2.16.tar";
+        sha256 = "0fsxsp8g70mr36njmv2h3qrmp1mw3r4clrlzib33iq02wmw7q3rg";
       };
       packageRequires = [ ];
       meta = {
@@ -4510,10 +4557,10 @@
     elpaBuild {
       pname = "sweeprolog";
       ename = "sweeprolog";
-      version = "0.27.5";
+      version = "0.27.6";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/sweeprolog-0.27.5.tar";
-        sha256 = "0mw8fddzcbn9h5l55v12n4nmickqdxc3y7y0xfzm6m42cvqkzdzf";
+        url = "https://elpa.nongnu.org/nongnu/sweeprolog-0.27.6.tar";
+        sha256 = "063bindr1rfbpa59nf0zrjq3axj3siiskaxd7d37pada411j654i";
       };
       packageRequires = [ compat ];
       meta = {
@@ -4532,10 +4579,10 @@
     elpaBuild {
       pname = "swift-mode";
       ename = "swift-mode";
-      version = "9.1.0";
+      version = "9.2.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/swift-mode-9.1.0.tar";
-        sha256 = "1h7fbrgp2jsn0nk6c84vzvipm86macxf2975l0av8gxv0kpzcaiv";
+        url = "https://elpa.nongnu.org/nongnu/swift-mode-9.2.0.tar";
+        sha256 = "1mnkwy7cglwrfln8hknbxyzg4z6zb6cmycl19acxslbgrviwh9j3";
       };
       packageRequires = [ seq ];
       meta = {
@@ -4571,16 +4618,17 @@
       elpaBuild,
       fetchurl,
       lib,
+      seq,
     }:
     elpaBuild {
       pname = "symbol-overlay";
       ename = "symbol-overlay";
-      version = "4.1";
+      version = "4.3";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/symbol-overlay-4.1.tar";
-        sha256 = "0l877zm8fbf6qqcg7zx26w32x885axcj01l4y1m98jzryjhszfgn";
+        url = "https://elpa.nongnu.org/nongnu/symbol-overlay-4.3.tar";
+        sha256 = "0f27axzjbrh4nx6ixpjbb8vx7s2y6l074cdqzia1c87a8b6301c6";
       };
-      packageRequires = [ ];
+      packageRequires = [ seq ];
       meta = {
         homepage = "https://elpa.nongnu.org/nongnu/symbol-overlay.html";
         license = lib.licenses.free;
@@ -5073,10 +5121,10 @@
     elpaBuild {
       pname = "with-editor";
       ename = "with-editor";
-      version = "3.4.1";
+      version = "3.4.2";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/with-editor-3.4.1.tar";
-        sha256 = "0nhlr2qjn351p0vd8vdnrwsb6wi2klh5ny84k90m8kzwcmvglhfd";
+        url = "https://elpa.nongnu.org/nongnu/with-editor-3.4.2.tar";
+        sha256 = "0z6zi271p2ch4gylkz4ynj44hyxjmvvmg7xjsxwjmsyi800kwr58";
       };
       packageRequires = [ compat ];
       meta = {
@@ -5183,10 +5231,10 @@
     elpaBuild {
       pname = "xah-fly-keys";
       ename = "xah-fly-keys";
-      version = "25.9.20240725161125";
+      version = "26.6.20241009212806";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/xah-fly-keys-25.9.20240725161125.tar";
-        sha256 = "1kkis9qrfks40dlibkn4f75al0h61ixdw30a45ql09nsg4n5rzky";
+        url = "https://elpa.nongnu.org/nongnu/xah-fly-keys-26.6.20241009212806.tar";
+        sha256 = "17xyb1dvsi2hqnhhk8vzbrskhlbh6w869c1iy14cdy3yndj7y8v2";
       };
       packageRequires = [ ];
       meta = {
