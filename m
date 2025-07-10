From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] vimPlugins.nvim-treesitter: grammar update on 2025-07-09
Date: Thu, 10 Jul 2025 16:48:53 +0000
Message-ID: <424100.patch.fcabdc8a0dbc@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/fcabdc8a0dbcd7dbb401d6b3b803eda22c40781d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/nvim-treesitter/generated.nix | 132 +++++++++---------
 1 file changed, 66 insertions(+), 66 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 88da9200164b..af823fa2d5d8 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -198,12 +198,12 @@
   };
   blueprint = buildGrammar {
     language = "blueprint";
-    version = "0.0.0+rev=60ba737";
+    version = "0.0.0+rev=355ef84";
     src = fetchFromGitLab {
       owner = "gabmus";
       repo = "tree-sitter-blueprint";
-      rev = "60ba73739c6083c693d86a1a7cf039c07eb4ed59";
-      hash = "sha256-ojm6OKgriKUqUcRBf8WgHv+BvPjUuYOaabC8VXE+Kwk=";
+      rev = "355ef84ef8a958ac822117b652cf4d49bac16c79";
+      hash = "sha256-+lkDfAL3zKt+NpvHIb1nyHvHkmZ2Ydh78N22ZOeiErs=";
     };
     meta.homepage = "https://gitlab.com/gabmus/tree-sitter-blueprint";
   };
@@ -242,12 +242,12 @@
   };
   c3 = buildGrammar {
     language = "c3";
-    version = "0.0.0+rev=6eb8acc";
+    version = "0.0.0+rev=5abce05";
     src = fetchFromGitHub {
       owner = "c3lang";
       repo = "tree-sitter-c3";
-      rev = "6eb8acc275961d137b4b4dd7fe84a19a0680c893";
-      hash = "sha256-SRA1u4763dyRilr3oja/izNDEx5eejGivMbxVg9snYo=";
+      rev = "5abce05689bf46999c17bd0dcda2f75b8de61d0d";
+      hash = "sha256-76KqDWcGDV8oJGLAW2+Wdo7cAWH0T4SZYtsQxcL83U0=";
     };
     meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
   };
@@ -396,12 +396,12 @@
   };
   cpp = buildGrammar {
     language = "cpp";
-    version = "0.0.0+rev=56455f4";
+    version = "0.0.0+rev=2871652";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-cpp";
-      rev = "56455f4245baf4ea4e0881c5169de69d7edd5ae7";
-      hash = "sha256-yU1bwDhwcqeKrho0bo4qclqDDm1EuZWHENI2PNYnxVs=";
+      rev = "2871652b9893ab19e621628da03e670227a5d9d0";
+      hash = "sha256-ZeO+Jjw1/UnLLVvdOpwWVWZtVI910gtMCPK5Kh8dM1U=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-cpp";
   };
@@ -463,12 +463,12 @@
   };
   d = buildGrammar {
     language = "d";
-    version = "0.0.0+rev=45e5f1e";
+    version = "0.0.0+rev=fb028c8";
     src = fetchFromGitHub {
       owner = "gdamore";
       repo = "tree-sitter-d";
-      rev = "45e5f1e9d6de2c68591bc8e5ec662cf18e950b4a";
-      hash = "sha256-q96RgJWrMop2HBBsQloVTspe3EaMtUL3wmVuT9xnE/g=";
+      rev = "fb028c8f14f4188286c2eef143f105def6fbf24f";
+      hash = "sha256-Xi8out5j4L5pAArA9zmLA7aGhma++G+AaVLgFW+TEAo=";
     };
     meta.homepage = "https://github.com/gdamore/tree-sitter-d";
   };
@@ -740,12 +740,12 @@
   };
   faust = buildGrammar {
     language = "faust";
-    version = "0.0.0+rev=aa033eb";
+    version = "0.0.0+rev=122dd10";
     src = fetchFromGitHub {
       owner = "khiner";
       repo = "tree-sitter-faust";
-      rev = "aa033eb46c3b40e936db5847e0e91445ab606ee4";
-      hash = "sha256-OTevU/b8jcnShXXPHTHhF5urppU0QMa+6iFO/m+7NDY=";
+      rev = "122dd101919289ea809bad643712fcb483a1bed0";
+      hash = "sha256-5T+Om1qdSIal1pMIoaM44FexSqZyhZCZb/Pa0/udzZI=";
     };
     meta.homepage = "https://github.com/khiner/tree-sitter-faust";
   };
@@ -817,12 +817,12 @@
   };
   fortran = buildGrammar {
     language = "fortran";
-    version = "0.0.0+rev=1b08f4c";
+    version = "0.0.0+rev=7021f9f";
     src = fetchFromGitHub {
       owner = "stadelmanma";
       repo = "tree-sitter-fortran";
-      rev = "1b08f4c65fb47c76d3532cd3f7432d03abb9ef69";
-      hash = "sha256-s3yRM80QTy1KnVObmHtKQRY8hLe/nBRUWpdsHf7TYLc=";
+      rev = "7021f9f0f44bbcb7c646b594b6ef8db3ed787f8e";
+      hash = "sha256-r2w64an5ND7miSivulXqQbloLroemQFPW+MDCit69OY=";
     };
     meta.homepage = "https://github.com/stadelmanma/tree-sitter-fortran";
   };
@@ -839,12 +839,12 @@
   };
   fsharp = buildGrammar {
     language = "fsharp";
-    version = "0.0.0+rev=f296051";
+    version = "0.0.0+rev=5141851";
     src = fetchFromGitHub {
       owner = "ionide";
       repo = "tree-sitter-fsharp";
-      rev = "f29605148f24199cf4d9c4a203a5debc0cbcc648";
-      hash = "sha256-xcejOUhJvECH9taGV0BR5TmTVluF6FSaO68Lg9wlTEc=";
+      rev = "5141851c278a99958469eb1736c7afc4ec738e47";
+      hash = "sha256-cJpbO9PjGtJu4RCDsmQ0qjys765/z397y/wbfGxTY9Y=";
     };
     location = "fsharp";
     meta.homepage = "https://github.com/ionide/tree-sitter-fsharp";
@@ -1446,12 +1446,12 @@
   };
   javadoc = buildGrammar {
     language = "javadoc";
-    version = "0.0.0+rev=ac58d03";
+    version = "0.0.0+rev=e3420bd";
     src = fetchFromGitHub {
       owner = "rmuir";
       repo = "tree-sitter-javadoc";
-      rev = "ac58d03fde1aaf7dbf499e57bfed9ce87e36188d";
-      hash = "sha256-wMXcozRsJE4rZO81QCKL3mNR08z4gO02pYlaT1XPm+E=";
+      rev = "e3420bd8b3e6fa996348c4bbcf627b812a8c1422";
+      hash = "sha256-9c6P3Wt6g14f3egr0pG2FMPj9C/d58Fza0Ga4H8mZIU=";
     };
     meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
   };
@@ -1713,23 +1713,23 @@
   };
   liquidsoap = buildGrammar {
     language = "liquidsoap";
-    version = "0.0.0+rev=68e6b24";
+    version = "0.0.0+rev=05a5dbb";
     src = fetchFromGitHub {
       owner = "savonet";
       repo = "tree-sitter-liquidsoap";
-      rev = "68e6b247c880d1521f7b454663fb3735609eacf2";
-      hash = "sha256-fcZYpNPKZeVu9+B357kyCjAt4RNBKHc7Ce03zG8eK9k=";
+      rev = "05a5dbb23addd207a295b904e44dbdd321b3b332";
+      hash = "sha256-8aKDOe77/nLLkhubCoXr4MMvJr/uhR7T6dk7TpMxTOA=";
     };
     meta.homepage = "https://github.com/savonet/tree-sitter-liquidsoap";
   };
   llvm = buildGrammar {
     language = "llvm";
-    version = "0.0.0+rev=1ac8311";
+    version = "0.0.0+rev=badf46d";
     src = fetchFromGitHub {
       owner = "benwilliamgraham";
       repo = "tree-sitter-llvm";
-      rev = "1ac83114e71839fa67f4cce2f864ebbbdf6e2a4f";
-      hash = "sha256-2U7T81rVGXWZDBXUR0BEQU0biggqyFrjL4jWccDDWQM=";
+      rev = "badf46daedc7b469f5e849b53f2fb34e881962f1";
+      hash = "sha256-0rnumtLMKM1g2wcevIowCaawms2ghOQIR96cpRIe5Uc=";
     };
     meta.homepage = "https://github.com/benwilliamgraham/tree-sitter-llvm";
   };
@@ -1858,23 +1858,23 @@
   };
   meson = buildGrammar {
     language = "meson";
-    version = "0.0.0+rev=243aa33";
+    version = "0.0.0+rev=280b6e5";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-meson";
-      rev = "243aa33382d6ac7b8b66d962024d339cb3bae3f6";
-      hash = "sha256-pL7PnHVUt0wmJSk8UUQhc5s8je6FRAlJ0nPk9OVlvVM=";
+      rev = "280b6e59186f18528bab1567f5cc43b78b9cd881";
+      hash = "sha256-zqsSx5sfX28RrywHLKhAqtVZs9cI6rjU/3pt22b3/Ec=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-meson";
   };
   mlir = buildGrammar {
     language = "mlir";
-    version = "0.0.0+rev=eb78968";
+    version = "0.0.0+rev=78eb123";
     src = fetchFromGitHub {
       owner = "artagnon";
       repo = "tree-sitter-mlir";
-      rev = "eb78968fdb3728510f9260129a2dd57b7c04f761";
-      hash = "sha256-CC13vsuX41Ie/lqbT8gtMj7BcT9pkmD1j6fqtq2To1E=";
+      rev = "78eb123cab8bb0dfaacb6b1ee617ef3fcc29d8b1";
+      hash = "sha256-H7tMlGt3xB14n2mDksU2K9uh65ioYM1/TU/ce3kNWv0=";
     };
     generate = true;
     meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -1980,12 +1980,12 @@
   };
   nu = buildGrammar {
     language = "nu";
-    version = "0.0.0+rev=d62bb4a";
+    version = "0.0.0+rev=6810930";
     src = fetchFromGitHub {
       owner = "nushell";
       repo = "tree-sitter-nu";
-      rev = "d62bb4a0c78e9476a6dd0081761444f6870252ed";
-      hash = "sha256-pmW4F3Gif5VRosA+4CVzbF0ZrZioRujyiEJyWq6+dwg=";
+      rev = "6810930d133af12aed8fe4557935b635934ab61a";
+      hash = "sha256-5LcREDBKFGiFSuziEYQ9RKnHkwR/qKijmW5dSrrxGhA=";
     };
     meta.homepage = "https://github.com/nushell/tree-sitter-nu";
   };
@@ -2516,12 +2516,12 @@
   };
   requirements = buildGrammar {
     language = "requirements";
-    version = "0.0.0+rev=7289100";
+    version = "0.0.0+rev=caeb2ba";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-requirements";
-      rev = "728910099ddea7f1f94ea95a35a70d1ea76a1639";
-      hash = "sha256-IiIvU4iyqlP9px6qCivmQXusp/vuhOJBfWqMfcdKN7s=";
+      rev = "caeb2ba854dea55931f76034978de1fd79362939";
+      hash = "sha256-YszXgZZSMiWBf2vIij8+5GA1FY3Ipeoow8dkrzkLl78=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-requirements";
   };
@@ -2571,12 +2571,12 @@
   };
   roc = buildGrammar {
     language = "roc";
-    version = "0.0.0+rev=94634c7";
+    version = "0.0.0+rev=40e52f3";
     src = fetchFromGitHub {
       owner = "faldor20";
       repo = "tree-sitter-roc";
-      rev = "94634c7e882d3c55066aa074cab4911284326deb";
-      hash = "sha256-469w0zP+hQ6zbC+WSVInpfzXBZr2+51Ee/tuz9oGi38=";
+      rev = "40e52f343f1b1f270d6ecb2ca898ca9b8cba6936";
+      hash = "sha256-TugDNG21Y4VutMvqQJ6iEyozqcFIdFPDbpV87hqymdM=";
     };
     meta.homepage = "https://github.com/faldor20/tree-sitter-roc";
   };
@@ -2894,12 +2894,12 @@
   };
   superhtml = buildGrammar {
     language = "superhtml";
-    version = "0.0.0+rev=13f5a22";
+    version = "0.0.0+rev=0b9bd0e";
     src = fetchFromGitHub {
       owner = "kristoff-it";
       repo = "superhtml";
-      rev = "13f5a2221cb748bbe50ad702e89362afd5b925a7";
-      hash = "sha256-kAQ1jxiVUhAVmIsyWAwqK2e0kJOsfN0h3m90VdRwiJ0=";
+      rev = "0b9bd0e8fd6284c0cfca85f7997535fe7f051046";
+      hash = "sha256-LydAGMEcUhT87SvD5WtmMMHtQG+x6dVoWmHJnat3jzw=";
     };
     location = "tree-sitter-superhtml";
     meta.homepage = "https://github.com/kristoff-it/superhtml";
@@ -2973,23 +2973,23 @@
   };
   systemverilog = buildGrammar {
     language = "systemverilog";
-    version = "0.0.0+rev=3089b3f";
+    version = "0.0.0+rev=0dc5d86";
     src = fetchFromGitHub {
       owner = "gmlarumbe";
       repo = "tree-sitter-systemverilog";
-      rev = "3089b3fe310dd6cf9531e5e45f123202053a29a1";
-      hash = "sha256-k3UGnWn2grkbiJ3L4mgyuVXKsJWOOtOMRtTnRVz3IyI=";
+      rev = "0dc5d86af86120094d9f1268613b529142212ddd";
+      hash = "sha256-tFj6khM98KQ8022S/YA6i4hDYrAbsEBuKF7M3mjfcGg=";
     };
     meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
   };
   t32 = buildGrammar {
     language = "t32";
-    version = "0.0.0+rev=15f0032";
+    version = "0.0.0+rev=412cf98";
     src = fetchFromGitLab {
       owner = "xasc";
       repo = "tree-sitter-t32";
-      rev = "15f0032f3eadf95988293338e883c095fd5936f6";
-      hash = "sha256-wL19lYFhtGRXQst1NSTIamONKJVT5fl6J2h+S/11/BA=";
+      rev = "412cf98b2784dfe9c95ce0d7de840605c6953417";
+      hash = "sha256-BzKKBZyg/ezg2AauxNbvPP4LGtoeyKQdRbHRDldLDWc=";
     };
     meta.homepage = "https://gitlab.com/xasc/tree-sitter-t32";
   };
@@ -3298,12 +3298,12 @@
   };
   v = buildGrammar {
     language = "v";
-    version = "0.0.0+rev=5720fd0";
+    version = "0.0.0+rev=236d51b";
     src = fetchFromGitHub {
       owner = "vlang";
       repo = "v-analyzer";
-      rev = "5720fd00538ed069b43917fe377ca3fc21c89cb3";
-      hash = "sha256-U+SZkJ0ae1w+7y9sEgXIHn4/vQkapaSqyN3j2I1bSvI=";
+      rev = "236d51bba1bccd57fd2950956fbffe5fe0248735";
+      hash = "sha256-rw/8sPQPB4yfe+EPgMoyyRjuf8JjdNJGpo17/9w8JCs=";
     };
     location = "tree_sitter_v";
     meta.homepage = "https://github.com/vlang/v-analyzer";
@@ -3354,12 +3354,12 @@
   };
   vim = buildGrammar {
     language = "vim";
-    version = "0.0.0+rev=ccc312e";
+    version = "0.0.0+rev=a93e834";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-vim";
-      rev = "ccc312e878aa84f32d180b8528a3585c7b86a545";
-      hash = "sha256-JvZFFh00lJFcQAXJag8+Jr3yyo4EdkTdi46pkslTh6E=";
+      rev = "a93e834bea0975ec0ccb3f6d18540e9bd8170a4d";
+      hash = "sha256-LMQhbSScd9uFRmVun/c3hatmbDgXurDmRfMNgSQu7xI=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-vim";
   };
@@ -3465,12 +3465,12 @@
   };
   xresources = buildGrammar {
     language = "xresources";
-    version = "0.0.0+rev=65d52b2";
+    version = "0.0.0+rev=db9bf1a";
     src = fetchFromGitHub {
       owner = "ValdezFOmar";
       repo = "tree-sitter-xresources";
-      rev = "65d52b286af0b2dd7153e045869a566b33a28f44";
-      hash = "sha256-NXdjHoy/PgnV/wj1cPwlj9A6txYmTmgX9l23EMLps0M=";
+      rev = "db9bf1aeca3e54dd390ae1d3994c665ca7ef5fa2";
+      hash = "sha256-tp14NEo4KhiBTIgGGVNxhlwXuspi0bH9EaRzj9xfG2s=";
     };
     meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-xresources";
   };
@@ -3531,12 +3531,12 @@
   };
   ziggy = buildGrammar {
     language = "ziggy";
-    version = "0.0.0+rev=fe3bf93";
+    version = "0.0.0+rev=eeb21ac";
     src = fetchFromGitHub {
       owner = "kristoff-it";
       repo = "ziggy";
-      rev = "fe3bf9389e7ff213cf3548caaf9c6f3d4bb38647";
-      hash = "sha256-w2WO2N3+XJWhWnt9swOux2ynKxmePbB4VojXM8K5GAo=";
+      rev = "eeb21acc0a369dca503167fe963f4f5a7eda2659";
+      hash = "sha256-5gW1hpJcnayA6veLWCiksGpfZBZX3UsQmYC4XlZRaEo=";
     };
     location = "tree-sitter-ziggy";
     meta.homepage = "https://github.com/kristoff-it/ziggy";
