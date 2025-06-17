From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] vimPlugins.nvim-treesitter: update grammars
Date: Tue, 17 Jun 2025 13:54:23 +0000
Message-ID: <417546.patch.b057317d52aa@nixpkgs.nixlore.dev>
In-Reply-To: <417546@nixpkgs.nixlore.dev>
References: <417546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417546/commits/b057317d52aa966a8e316d1a02a7cb65d41be1ad
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/nvim-treesitter/generated.nix | 305 +++++++++---------
 1 file changed, 147 insertions(+), 158 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 1979699c777c..bdeec7c9c694 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -43,12 +43,12 @@
   };
   angular = buildGrammar {
     language = "angular";
-    version = "0.0.0+rev=8435251";
+    version = "0.0.0+rev=820566b";
     src = fetchFromGitHub {
       owner = "dlvandenberg";
       repo = "tree-sitter-angular";
-      rev = "843525141575e397541e119698f0532755e959f6";
-      hash = "sha256-SPBtbwEMGPrEUCbxSlQl44+hK4Yphngp8QsLkmMsDBk=";
+      rev = "820566bb4eb3d288822dbfee42417a5a9491aea6";
+      hash = "sha256-sSa/a0Py0M5fDRxe/9jTLHDq7Wl4bK3umSZOI82FLwg=";
     };
     meta.homepage = "https://github.com/dlvandenberg/tree-sitter-angular";
   };
@@ -121,12 +121,12 @@
   };
   bash = buildGrammar {
     language = "bash";
-    version = "0.0.0+rev=0c46d79";
+    version = "0.0.0+rev=56b54c6";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-bash";
-      rev = "0c46d792d54c536be5ff7eb18eb95c70fccdb232";
-      hash = "sha256-ODWgFpCLLPgzNYXFhfAVvDXPr5bW8/49ezsaS9MOWMk=";
+      rev = "56b54c61fb48bce0c63e3dfa2240b5d274384763";
+      hash = "sha256-vRaN/mNfpR+hdv2HVS1bzaW0o+HGjizRFsk3iinICJE=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-bash";
   };
@@ -231,23 +231,23 @@
   };
   c = buildGrammar {
     language = "c";
-    version = "0.0.0+rev=0910937";
+    version = "0.0.0+rev=7fa1be1";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-c";
-      rev = "091093731389448e10822dd140621cfec1ff96b2";
-      hash = "sha256-VKbmi5UjwkK1sME11x97lAvLvliDK4Wc/1V0hkQZDS0=";
+      rev = "7fa1be1b694b6e763686793d97da01f36a0e5c12";
+      hash = "sha256-gmzbdwvrKSo6C1fqTJFGxy8x0+T+vUTswm7F5sojzKc=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-c";
   };
   c3 = buildGrammar {
     language = "c3";
-    version = "0.0.0+rev=dce56cc";
+    version = "0.0.0+rev=6eb8acc";
     src = fetchFromGitHub {
       owner = "c3lang";
       repo = "tree-sitter-c3";
-      rev = "dce56ccc5d2731ac14a0f6bb3fd1666d994b2a25";
-      hash = "sha256-EWM787+zcaEULu2fnt/fmATSmBhVU/zp9vxI4xdcXEI=";
+      rev = "6eb8acc275961d137b4b4dd7fe84a19a0680c893";
+      hash = "sha256-SRA1u4763dyRilr3oja/izNDEx5eejGivMbxVg9snYo=";
     };
     meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
   };
@@ -319,12 +319,12 @@
   };
   clojure = buildGrammar {
     language = "clojure";
-    version = "0.0.0+rev=f4236d4";
+    version = "0.0.0+rev=40c5fc2";
     src = fetchFromGitHub {
       owner = "sogaiu";
       repo = "tree-sitter-clojure";
-      rev = "f4236d4da8aa92bc105d9c118746474c608e6af7";
-      hash = "sha256-UlK6D/xnuPFL/Cu5W7hBMQ/zbodFwrS1CeJDjVpZFpo=";
+      rev = "40c5fc2e2a0f511a802a82002553c5de00feeaf4";
+      hash = "sha256-t5lLOUBgsUewnfTOIreGq83OnGNzUbl6UDDB/HCocpg=";
     };
     meta.homepage = "https://github.com/sogaiu/tree-sitter-clojure";
   };
@@ -452,12 +452,12 @@
   };
   cylc = buildGrammar {
     language = "cylc";
-    version = "0.0.0+rev=1f3cb70";
+    version = "0.0.0+rev=5517eca";
     src = fetchFromGitHub {
       owner = "elliotfontaine";
       repo = "tree-sitter-cylc";
-      rev = "1f3cb70200b4e238e19652705336e7f2c52b8e2f";
-      hash = "sha256-bUyjBY4lunMKYvuD/AnqLJF8Ej0AM7unnEropIcqwFg=";
+      rev = "5517ecade85b1de85ed8e0cb742b81decc64183a";
+      hash = "sha256-nKlQ80s7JytMsvJdoIdGmWo3KRs9YDe3W3PBjcvSB1A=";
     };
     meta.homepage = "https://github.com/elliotfontaine/tree-sitter-cylc";
   };
@@ -584,12 +584,12 @@
   };
   dtd = buildGrammar {
     language = "dtd";
-    version = "0.0.0+rev=291b020";
+    version = "0.0.0+rev=87be254";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-xml";
-      rev = "291b02018c525abe70fec41559cfe8f2f1cc84b2";
-      hash = "sha256-UxFI86fbhuij+QTex4l139PPMMgAha7rZcBlHSRPJYI=";
+      rev = "87be254e12169240a0e0214dbee5e208df96fa75";
+      hash = "sha256-Wf5PY8I0i/YH5dTgVhiZ+DZ2LGsc+NPVWyzkidaQxeI=";
     };
     location = "dtd";
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-xml";
@@ -619,12 +619,12 @@
   };
   editorconfig = buildGrammar {
     language = "editorconfig";
-    version = "0.0.0+rev=65de8da";
+    version = "0.0.0+rev=cbe0d13";
     src = fetchFromGitHub {
       owner = "ValdezFOmar";
       repo = "tree-sitter-editorconfig";
-      rev = "65de8da4ff21a8be40adb5dadcd7a0f39d2f0747";
-      hash = "sha256-nxDl0/2zsTL7ae1L+NvMn2QoaaJa0YTk7BP8bHnkAUA=";
+      rev = "cbe0d13e8d67d3a97856f29e5b1d4233cbf32577";
+      hash = "sha256-NAFZy/Mhn8o3Cvfs6eRdwJL3etD9eh8o3wQ7nejXl8Y=";
     };
     meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-editorconfig";
   };
@@ -707,23 +707,23 @@
   };
   enforce = buildGrammar {
     language = "enforce";
-    version = "0.0.0+rev=36064bd";
+    version = "0.0.0+rev=8e4c841";
     src = fetchFromGitHub {
       owner = "simonvic";
       repo = "tree-sitter-enforce";
-      rev = "36064bd71ce22e9a8c73b64b1a3448cc600a4312";
-      hash = "sha256-Ijt0OSQtyXU1zTqkaudN0c7i0jV6asN1VR/Ip06LLsw=";
+      rev = "8e4c84144153deaf2b8461def43126cea6790020";
+      hash = "sha256-63zruBKP7aeyJ6SOTMaic/7xXibxuiETdPVqhj1UlfI=";
     };
     meta.homepage = "https://github.com/simonvic/tree-sitter-enforce";
   };
   erlang = buildGrammar {
     language = "erlang";
-    version = "0.0.0+rev=067d669";
+    version = "0.0.0+rev=07dad14";
     src = fetchFromGitHub {
       owner = "WhatsApp";
       repo = "tree-sitter-erlang";
-      rev = "067d66937c8eeb6651e349f400c1756c2ea90b2e";
-      hash = "sha256-EJJZr193G6O8cTOkqfp1zbWfzp0NBWzAqReGHk0+BQo=";
+      rev = "07dad1469ecb7df80f2b6d5178f79564d19d67e0";
+      hash = "sha256-wo6EX5X0Cuby9CEwfTTZjZ/RHq3/U910wuowFoNkQf8=";
     };
     meta.homepage = "https://github.com/WhatsApp/tree-sitter-erlang";
   };
@@ -740,12 +740,12 @@
   };
   faust = buildGrammar {
     language = "faust";
-    version = "0.0.0+rev=f3b9274";
+    version = "0.0.0+rev=aa033eb";
     src = fetchFromGitHub {
       owner = "khiner";
       repo = "tree-sitter-faust";
-      rev = "f3b9274514b5f9bf6b0dd4a01c30f9cc15c58bc4";
-      hash = "sha256-JwR8LCEptgQmEG/ruK5ukIGCNtvKJw5bobZ0WXF1ulY=";
+      rev = "aa033eb46c3b40e936db5847e0e91445ab606ee4";
+      hash = "sha256-OTevU/b8jcnShXXPHTHhF5urppU0QMa+6iFO/m+7NDY=";
     };
     meta.homepage = "https://github.com/khiner/tree-sitter-faust";
   };
@@ -784,12 +784,12 @@
   };
   fish = buildGrammar {
     language = "fish";
-    version = "0.0.0+rev=70640c0";
+    version = "0.0.0+rev=aa074a0";
     src = fetchFromGitHub {
       owner = "ram02z";
       repo = "tree-sitter-fish";
-      rev = "70640c0696abde32622afc43291a385681afbd32";
-      hash = "sha256-d+z43w7nl0ZzVjypwxk+xPivb/W6xJ21Uc63Ux9S74k=";
+      rev = "aa074a0bacde8b5823c592574d7138f156a95776";
+      hash = "sha256-ZQj6XR7pHGoCOBS6GOHiRW9LWNoNPlwVcZe5F2mtGNE=";
     };
     meta.homepage = "https://github.com/ram02z/tree-sitter-fish";
   };
@@ -817,12 +817,12 @@
   };
   fortran = buildGrammar {
     language = "fortran";
-    version = "0.0.0+rev=d738334";
+    version = "0.0.0+rev=1b08f4c";
     src = fetchFromGitHub {
       owner = "stadelmanma";
       repo = "tree-sitter-fortran";
-      rev = "d738334e4a21866a1ab81fb3f27f9b0b2ad2e515";
-      hash = "sha256-NiGBc8o+WOegHm/2yl5EXAdjpKE+l9Lo5bUvOkCWXqo=";
+      rev = "1b08f4c65fb47c76d3532cd3f7432d03abb9ef69";
+      hash = "sha256-s3yRM80QTy1KnVObmHtKQRY8hLe/nBRUWpdsHf7TYLc=";
     };
     meta.homepage = "https://github.com/stadelmanma/tree-sitter-fortran";
   };
@@ -895,12 +895,12 @@
   };
   gdscript = buildGrammar {
     language = "gdscript";
-    version = "0.0.0+rev=e964ce9";
+    version = "0.0.0+rev=2ed3ef9";
     src = fetchFromGitHub {
       owner = "PrestonKnopp";
       repo = "tree-sitter-gdscript";
-      rev = "e964ce912b5b835f1caedb600df9d5be77e803a8";
-      hash = "sha256-nLe5AY3my4fjez6EFRL8l3JFJWJWoq3jWUn0Apq/Lac=";
+      rev = "2ed3ef9e30a7998a98eea4dfbcd308678f93b88f";
+      hash = "sha256-I/agMiJlg3Ddf+tkM+80b/TtA6yXaGl5ndFrhYfBhRU=";
     };
     meta.homepage = "https://github.com/PrestonKnopp/tree-sitter-gdscript";
   };
@@ -939,12 +939,12 @@
   };
   gitattributes = buildGrammar {
     language = "gitattributes";
-    version = "0.0.0+rev=5425944";
+    version = "0.0.0+rev=f23072a";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-gitattributes";
-      rev = "5425944fd61bf2b3bad2c17c2dc9f53172b0f01d";
-      hash = "sha256-X6M9/41xISnkDnXNgQAWexs68h8A0dwOz+aQa86H0pc=";
+      rev = "f23072a51e1c764d6c5bf461194a775c8a5c7a95";
+      hash = "sha256-CPs4loc+UcFZTeC+NkFo/LK2UAxG39RTkbnKR6g9kOE=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-gitattributes";
   };
@@ -1071,12 +1071,12 @@
   };
   godot_resource = buildGrammar {
     language = "godot_resource";
-    version = "0.0.0+rev=a1a7295";
+    version = "0.0.0+rev=9bbb540";
     src = fetchFromGitHub {
       owner = "PrestonKnopp";
       repo = "tree-sitter-godot-resource";
-      rev = "a1a7295b376fbd2531601f4ffff191b031ffc795";
-      hash = "sha256-+tUMLqtak9ToY+UUnIiqngDs6diG8crW8Ac0mbk7FMo=";
+      rev = "9bbb540e8a2734101c6857bd437f04baa974e03d";
+      hash = "sha256-cBhDILQwu+RmYVXrnQ2eBCyUlDj7yztdc2nb/jIFikg=";
     };
     meta.homepage = "https://github.com/PrestonKnopp/tree-sitter-godot-resource";
   };
@@ -1225,12 +1225,12 @@
   };
   hcl = buildGrammar {
     language = "hcl";
-    version = "0.0.0+rev=009def4";
+    version = "0.0.0+rev=28e327c";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-hcl";
-      rev = "009def4ae38ec30e5b40beeae26efe93484ab286";
-      hash = "sha256-3tM4cggewH2uorO8sgM0E/YFt1//zxBKHAqZVNmZVQU=";
+      rev = "28e327cd3f5be4816020b1230c0602a6deb40290";
+      hash = "sha256-IAcr6D53b6i8S9/5ZTHKcH6BBPcg4BIbssD16n382YM=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-hcl";
   };
@@ -1358,12 +1358,12 @@
   };
   hyprlang = buildGrammar {
     language = "hyprlang";
-    version = "0.0.0+rev=d0441fd";
+    version = "0.0.0+rev=d626ec0";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-hyprlang";
-      rev = "d0441fd4b883ecc0e70140723a1cf5907992639a";
-      hash = "sha256-pNAN5TF01Bnqfcsoa0IllchCCBph9/SowzIoMyQcN5w=";
+      rev = "d626ec06e4d876fc41200a30b3e6f2b4714c7367";
+      hash = "sha256-f8CjiLd2tof+zfr7ze/CxZWtKRqQv8sK9Q21ZxEg6C8=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-hyprlang";
   };
@@ -1391,12 +1391,12 @@
   };
   ini = buildGrammar {
     language = "ini";
-    version = "0.0.0+rev=32b3186";
+    version = "0.0.0+rev=31899df";
     src = fetchFromGitHub {
       owner = "justinmk";
       repo = "tree-sitter-ini";
-      rev = "32b31863f222bf22eb43b07d4e9be8017e36fb31";
-      hash = "sha256-kWCaOIC81GP5EHCqzPZP9EUgYy39CZ6/8TVS6soB6Wo=";
+      rev = "31899dfa3b91622ea39e5c0bcddc88f45a9a3cfe";
+      hash = "sha256-vplaqSCW2hUU0A4jzc+bpozTuUlGI6TaEUaglD8E6w0=";
     };
     meta.homepage = "https://github.com/justinmk/tree-sitter-ini";
   };
@@ -1411,17 +1411,6 @@
     };
     meta.homepage = "https://github.com/inko-lang/tree-sitter-inko";
   };
-  ipkg = buildGrammar {
-    language = "ipkg";
-    version = "0.0.0+rev=8d3e978";
-    src = fetchFromGitHub {
-      owner = "srghma";
-      repo = "tree-sitter-ipkg";
-      rev = "8d3e9782f2d091d0cd39c13bfb3068db0c675960";
-      hash = "sha256-DyxD+Ehoqh0ywgU+J6EgnOQTcwOUJEuuXSOVjZ8M89c=";
-    };
-    meta.homepage = "https://github.com/srghma/tree-sitter-ipkg";
-  };
   ispc = buildGrammar {
     language = "ispc";
     version = "0.0.0+rev=9b2f9ae";
@@ -1457,12 +1446,12 @@
   };
   javadoc = buildGrammar {
     language = "javadoc";
-    version = "0.0.0+rev=001a8e4";
+    version = "0.0.0+rev=573ff1f";
     src = fetchFromGitHub {
       owner = "rmuir";
       repo = "tree-sitter-javadoc";
-      rev = "001a8e4f8e839b640201c49046fbf5957fe1ee2c";
-      hash = "sha256-8jNosU9jcQ5ffA1asoa6eFBdX/jE+sZPqOj3hufDl+g=";
+      rev = "573ff1f5e909daade4fba984fc5e8b14afe278ef";
+      hash = "sha256-SpOICmpBjVZ5NR7jafJbspgjtq8a/aP5SUPmNXotnnk=";
     };
     meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
   };
@@ -1635,12 +1624,12 @@
   };
   koto = buildGrammar {
     language = "koto";
-    version = "0.0.0+rev=1e61074";
+    version = "0.0.0+rev=620ff8a";
     src = fetchFromGitHub {
       owner = "koto-lang";
       repo = "tree-sitter-koto";
-      rev = "1e610746f48c24607733fac158d5bae79accd845";
-      hash = "sha256-+Qzj4jliz4KyitBln6YyQyxpNrngnZo6KICqdvmIAsk=";
+      rev = "620ff8a32143f24f6f8e157bd1836183599d334d";
+      hash = "sha256-IT9ZgZr2VViD9PyyqZTEmkgLHDD17aYMPx+IznagNAQ=";
     };
     meta.homepage = "https://github.com/koto-lang/tree-sitter-koto";
   };
@@ -1668,12 +1657,12 @@
   };
   latex = buildGrammar {
     language = "latex";
-    version = "0.0.0+rev=f736d24";
+    version = "0.0.0+rev=8e130cd";
     src = fetchFromGitHub {
       owner = "latex-lsp";
       repo = "tree-sitter-latex";
-      rev = "f736d24d89acbd90092d92089e5171e6a449db40";
-      hash = "sha256-R2HYfoLL4vEeSRbp3APVw6YsEYSppu7k3g0aN3+ld2Q=";
+      rev = "8e130cd5394487f5b686fbbb547f4ad7dbe811db";
+      hash = "sha256-n8earQJI1KEuU89o7NmvzczB4HiJsKHRkvMTNccckic=";
     };
     generate = true;
     meta.homepage = "https://github.com/latex-lsp/tree-sitter-latex";
@@ -1812,36 +1801,36 @@
   };
   markdown = buildGrammar {
     language = "markdown";
-    version = "0.0.0+rev=efb075c";
+    version = "0.0.0+rev=9dca2b6";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-markdown";
-      rev = "efb075cbd57ce33f694c2bb264b99cdba0f31789";
-      hash = "sha256-Vz5bzIvJ0ZojK61RbU+uV59c5cyLA4M1Vw7H6O8JFrE=";
+      rev = "9dca2b6834df9be17bed2ec0fc05c215fa10acf3";
+      hash = "sha256-8O8U7bLvzimLYzQAhwi7fYa9QkrvMHwVtL++4Fu4uyk=";
     };
     location = "tree-sitter-markdown";
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
   };
   markdown_inline = buildGrammar {
     language = "markdown_inline";
-    version = "0.0.0+rev=efb075c";
+    version = "0.0.0+rev=9dca2b6";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-markdown";
-      rev = "efb075cbd57ce33f694c2bb264b99cdba0f31789";
-      hash = "sha256-Vz5bzIvJ0ZojK61RbU+uV59c5cyLA4M1Vw7H6O8JFrE=";
+      rev = "9dca2b6834df9be17bed2ec0fc05c215fa10acf3";
+      hash = "sha256-8O8U7bLvzimLYzQAhwi7fYa9QkrvMHwVtL++4Fu4uyk=";
     };
     location = "tree-sitter-markdown-inline";
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
   };
   matlab = buildGrammar {
     language = "matlab";
-    version = "0.0.0+rev=88ccb5e";
+    version = "0.0.0+rev=a419361";
     src = fetchFromGitHub {
       owner = "acristoffers";
       repo = "tree-sitter-matlab";
-      rev = "88ccb5ee90711e9961582d421c42bc8c6bd53f59";
-      hash = "sha256-iiELNwO4m0lr2Bcowu5zj0VdA2Eg2i5N58MwC7HiGbs=";
+      rev = "a419361e4a6f2ec435dac4465fb0c0e5b2446b08";
+      hash = "sha256-QPxuK+1jiKZakVE2+Op96yxmtJZgQ+sCCXZ7UPEkec4=";
     };
     meta.homepage = "https://github.com/acristoffers/tree-sitter-matlab";
   };
@@ -1869,23 +1858,23 @@
   };
   meson = buildGrammar {
     language = "meson";
-    version = "0.0.0+rev=b1ff003";
+    version = "0.0.0+rev=243aa33";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-meson";
-      rev = "b1ff0037b665e7e84715390820d6ecbe763a9c79";
-      hash = "sha256-wO8N5RBZMQ5Bwq8JPHiYldjwOw0qKRv3WfSX5p5Vhpo=";
+      rev = "243aa33382d6ac7b8b66d962024d339cb3bae3f6";
+      hash = "sha256-pL7PnHVUt0wmJSk8UUQhc5s8je6FRAlJ0nPk9OVlvVM=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-meson";
   };
   mlir = buildGrammar {
     language = "mlir";
-    version = "0.0.0+rev=4d2396f";
+    version = "0.0.0+rev=eb78968";
     src = fetchFromGitHub {
       owner = "artagnon";
       repo = "tree-sitter-mlir";
-      rev = "4d2396f21722d0c8d2ea285f380b21f1a71668b3";
-      hash = "sha256-zYT9C6NXJqlOiv2JZLTfu4Vv4tmwA1SaKWKRFobrJKc=";
+      rev = "eb78968fdb3728510f9260129a2dd57b7c04f761";
+      hash = "sha256-CC13vsuX41Ie/lqbT8gtMj7BcT9pkmD1j6fqtq2To1E=";
     };
     generate = true;
     meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -1991,12 +1980,12 @@
   };
   nu = buildGrammar {
     language = "nu";
-    version = "0.0.0+rev=d5c71a1";
+    version = "0.0.0+rev=100d06e";
     src = fetchFromGitHub {
       owner = "nushell";
       repo = "tree-sitter-nu";
-      rev = "d5c71a10b4d1b02e38967b05f8de70e847448dd1";
-      hash = "sha256-7Ny3wXa5iE6s7szqTkPqaXWL/NL5yA2MbhdQHylxwE0=";
+      rev = "100d06e29d13a8ebfc3f29173c07a5c4f2050586";
+      hash = "sha256-ZKpaAvXwMP6Z/15u1TwocCrgfD+ebPywM+UDTt04Sh0=";
     };
     meta.homepage = "https://github.com/nushell/tree-sitter-nu";
   };
@@ -2024,24 +2013,24 @@
   };
   ocaml = buildGrammar {
     language = "ocaml";
-    version = "0.0.0+rev=ef6ed4a";
+    version = "0.0.0+rev=3ef7c00";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-ocaml";
-      rev = "ef6ed4a773a260545f0b03c43d2ca78235e9a488";
-      hash = "sha256-mSp6ib5FWSB8iA3HmOEk6CAh0/sPw0a13lcFQNzTSLA=";
+      rev = "3ef7c00b29e41e3a0c1d18e82ea37c64d72b93fc";
+      hash = "sha256-8u1jtUFMjykVG6aCDzqcb4vFCY401CZ2o+JPGMadg6o=";
     };
     location = "grammars/ocaml";
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-ocaml";
   };
   ocaml_interface = buildGrammar {
     language = "ocaml_interface";
-    version = "0.0.0+rev=ef6ed4a";
+    version = "0.0.0+rev=3ef7c00";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-ocaml";
-      rev = "ef6ed4a773a260545f0b03c43d2ca78235e9a488";
-      hash = "sha256-mSp6ib5FWSB8iA3HmOEk6CAh0/sPw0a13lcFQNzTSLA=";
+      rev = "3ef7c00b29e41e3a0c1d18e82ea37c64d72b93fc";
+      hash = "sha256-8u1jtUFMjykVG6aCDzqcb4vFCY401CZ2o+JPGMadg6o=";
     };
     location = "grammars/interface";
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-ocaml";
@@ -2115,24 +2104,24 @@
   };
   php = buildGrammar {
     language = "php";
-    version = "0.0.0+rev=eb289f1";
+    version = "0.0.0+rev=b2278db";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-php";
-      rev = "eb289f127fc341ae7129902a2dd1c6c197a4c1e7";
-      hash = "sha256-RtUzTFt23b/qA0NHjR/T4L5+JzTUoyBKf7U2zsQPwXs=";
+      rev = "b2278dbac9d58b02653fe6a8530ccebc492e4ed4";
+      hash = "sha256-xvUUw+532j49MhEgAeEDfLo+bqN0U65s/uV9BPbsVt4=";
     };
     location = "php";
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-php";
   };
   php_only = buildGrammar {
     language = "php_only";
-    version = "0.0.0+rev=eb289f1";
+    version = "0.0.0+rev=b2278db";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-php";
-      rev = "eb289f127fc341ae7129902a2dd1c6c197a4c1e7";
-      hash = "sha256-RtUzTFt23b/qA0NHjR/T4L5+JzTUoyBKf7U2zsQPwXs=";
+      rev = "b2278dbac9d58b02653fe6a8530ccebc492e4ed4";
+      hash = "sha256-xvUUw+532j49MhEgAeEDfLo+bqN0U65s/uV9BPbsVt4=";
     };
     location = "php_only";
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-php";
@@ -2340,12 +2329,12 @@
   };
   purescript = buildGrammar {
     language = "purescript";
-    version = "0.0.0+rev=4cacfda";
+    version = "0.0.0+rev=603daa9";
     src = fetchFromGitHub {
       owner = "postsolar";
       repo = "tree-sitter-purescript";
-      rev = "4cacfdaa75090bb790965674fe387bb215bab64b";
-      hash = "sha256-UPK3PkBLO5c5AokvFfICwBjy1cPUOVx/pwDNuZTW8FA=";
+      rev = "603daa9178bcef3386b3040d86435794965fc6f2";
+      hash = "sha256-hOY2TfG+rAZyjm3PxXvF/Z3kEpIC2yZctk9YvWfG8wg=";
     };
     meta.homepage = "https://github.com/postsolar/tree-sitter-purescript";
   };
@@ -2406,23 +2395,23 @@
   };
   query = buildGrammar {
     language = "query";
-    version = "0.0.0+rev=8bf3112";
+    version = "0.0.0+rev=2b36699";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-query";
-      rev = "8bf3112db43bdba3002bb1f88b7cda5f6278fc88";
-      hash = "sha256-3HnLSe47TQzQwy/ZLO87b6S+fi0CKytsoRkUncy8/+k=";
+      rev = "2b3669919b22f1a6e5bfcf3753caaa63fd14e8ec";
+      hash = "sha256-9lNtbyRCwTvYGscDyncSfnzQFIP9KOV981QvtPHQKK8=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-query";
   };
   r = buildGrammar {
     language = "r";
-    version = "0.0.0+rev=a0d3e33";
+    version = "0.0.0+rev=95aff09";
     src = fetchFromGitHub {
       owner = "r-lib";
       repo = "tree-sitter-r";
-      rev = "a0d3e3307489c3ca54da8c7b5b4e0c5f5fd6953a";
-      hash = "sha256-ryKgJ+3dv/O2AN5zIGtQnKml0zU0/s4Io8Tumpm62Gc=";
+      rev = "95aff097aa927a66bb357f715b58cde821be8867";
+      hash = "sha256-H4iK2p4xXjP6gGrOP/qpHQCiO3Jyy0jmb8u29RM0sBg=";
     };
     meta.homepage = "https://github.com/r-lib/tree-sitter-r";
   };
@@ -2582,12 +2571,12 @@
   };
   roc = buildGrammar {
     language = "roc";
-    version = "0.0.0+rev=0b1afe8";
+    version = "0.0.0+rev=94634c7";
     src = fetchFromGitHub {
       owner = "faldor20";
       repo = "tree-sitter-roc";
-      rev = "0b1afe88161cbd81f5ddea1bb4fa786314ed49a7";
-      hash = "sha256-DO0c6xRpJvj35qifh9/sfj5Op9CPsKA+4X6A7FBTGLI=";
+      rev = "94634c7e882d3c55066aa074cab4911284326deb";
+      hash = "sha256-469w0zP+hQ6zbC+WSVInpfzXBZr2+51Ee/tuz9oGi38=";
     };
     meta.homepage = "https://github.com/faldor20/tree-sitter-roc";
   };
@@ -2648,12 +2637,12 @@
   };
   scala = buildGrammar {
     language = "scala";
-    version = "0.0.0+rev=c118995";
+    version = "0.0.0+rev=2d55e74";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-scala";
-      rev = "c1189954df854977c3a52003ca8a247c5f4729ba";
-      hash = "sha256-aomchVnOjYrgGA3hem/PEumkiUuIiJbb89hnz7uYAwI=";
+      rev = "2d55e74b0485fe05058ffe5e8155506c9710c767";
+      hash = "sha256-ZE+zjpb52hvehJjNchJYK81XZbGAudeTRxlczuoix5g=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
   };
@@ -2671,12 +2660,12 @@
   };
   scheme = buildGrammar {
     language = "scheme";
-    version = "0.0.0+rev=1e4d38d";
+    version = "0.0.0+rev=e35b41a";
     src = fetchFromGitHub {
       owner = "6cdh";
       repo = "tree-sitter-scheme";
-      rev = "1e4d38d650bf6b53930ec9d41a7000775c134039";
-      hash = "sha256-ZBMDnFp5dqVLng5AvdzzJxbF+jZctoAzFmkmvDW4sCA=";
+      rev = "e35b41a183164f4a12e10da3d0c430e837c3d75a";
+      hash = "sha256-drLgTk0opTlyQFgsFdz0hPNl6wzMcQaRycpqIpWirIk=";
     };
     meta.homepage = "https://github.com/6cdh/tree-sitter-scheme";
   };
@@ -2705,34 +2694,34 @@
   };
   slang = buildGrammar {
     language = "slang";
-    version = "0.0.0+rev=327b1b8";
+    version = "0.0.0+rev=a4454e3";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-slang";
-      rev = "327b1b821c255867a4fb724c8eee48887e3d014b";
-      hash = "sha256-Oj3Z1Zw1geM2jid7xg0041cYtStV+CRl7anXbIIGE5c=";
+      rev = "a4454e3004a9e8fea2df7fd2535fbaa05500da21";
+      hash = "sha256-z1cIxsunZ7ZhzaQVuYtsXbgdrNjDcYtGi/jOQ+FhlYM=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-slang";
   };
   slim = buildGrammar {
     language = "slim";
-    version = "0.0.0+rev=d8a79d1";
+    version = "0.0.0+rev=a06113f";
     src = fetchFromGitHub {
       owner = "theoo";
       repo = "tree-sitter-slim";
-      rev = "d8a79d15c7b9a68d2d1616c319d2b04d1999ab9f";
-      hash = "sha256-jgED9DCpv3Kz24LvUbUmO1/G+O8hVQTY2K0qI6j+fRA=";
+      rev = "a06113f5175b805a37d20df0a6f9d722e0ab6cfe";
+      hash = "sha256-Uk0AltQNhVd3VHQYRN+gJWd7tnVYr7qzBce6yEdtVaw=";
     };
     meta.homepage = "https://github.com/theoo/tree-sitter-slim";
   };
   slint = buildGrammar {
     language = "slint";
-    version = "0.0.0+rev=3493309";
+    version = "0.0.0+rev=cd04d91";
     src = fetchFromGitHub {
       owner = "slint-ui";
       repo = "tree-sitter-slint";
-      rev = "3493309534cd08ae176c7b917ec79068dca2c1c9";
-      hash = "sha256-GM1h+7IcPXTxoRVjVIRWk+3xSWxS3nhPdGaehq2/1xE=";
+      rev = "cd04d91ff4eaff3467a6a0968e29fa9e4ac8f024";
+      hash = "sha256-Kf87ccFZrVyVduEB/2/g3BmDLQGVutKoloYt4AKSDB4=";
     };
     meta.homepage = "https://github.com/slint-ui/tree-sitter-slint";
   };
@@ -2806,12 +2795,12 @@
   };
   sourcepawn = buildGrammar {
     language = "sourcepawn";
-    version = "0.0.0+rev=f2af8d0";
+    version = "0.0.0+rev=5a8fdd4";
     src = fetchFromGitHub {
       owner = "nilshelmig";
       repo = "tree-sitter-sourcepawn";
-      rev = "f2af8d0dc14c6790130cceb2a20027eb41a8297c";
-      hash = "sha256-u8/wM2Dj+uO3g24MsGZfH9zkABCEaWWFI8EX3fxuljk=";
+      rev = "5a8fdd446b516c81e218245c12129c6ad4bccfa2";
+      hash = "sha256-TfLCG2Ro3QnGStyCNqHwO54HQMR2fEOV6FjBv+0LjJ0=";
     };
     meta.homepage = "https://github.com/nilshelmig/tree-sitter-sourcepawn";
   };
@@ -2984,12 +2973,12 @@
   };
   t32 = buildGrammar {
     language = "t32";
-    version = "0.0.0+rev=61607b3";
+    version = "0.0.0+rev=15f0032";
     src = fetchFromGitLab {
       owner = "xasc";
       repo = "tree-sitter-t32";
-      rev = "61607b32915fdeda275b2346e6a76a7c9b363251";
-      hash = "sha256-tNRYOPUSquxxyazBvgvjRCObf8Z7D98GDtKY5MAExqE=";
+      rev = "15f0032f3eadf95988293338e883c095fd5936f6";
+      hash = "sha256-wL19lYFhtGRXQst1NSTIamONKJVT5fl6J2h+S/11/BA=";
     };
     meta.homepage = "https://gitlab.com/xasc/tree-sitter-t32";
   };
@@ -3040,12 +3029,12 @@
   };
   templ = buildGrammar {
     language = "templ";
-    version = "0.0.0+rev=5504cc9";
+    version = "0.0.0+rev=de35706";
     src = fetchFromGitHub {
       owner = "vrischmann";
       repo = "tree-sitter-templ";
-      rev = "5504cc96fbf5c9a029add2dfcb6e585e8fdaad75";
-      hash = "sha256-bbwRwk8FHmtL4VcGIWm9w5ApPfYN0EAHHkcjt7wF1OY=";
+      rev = "de35706f89beed5087670a9c4421b7794ef02411";
+      hash = "sha256-YMhUsJHeUPbWf6FGIoE5S39Bglo/5f78XWelg4qecG0=";
     };
     meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
   };
@@ -3062,12 +3051,12 @@
   };
   terraform = buildGrammar {
     language = "terraform";
-    version = "0.0.0+rev=009def4";
+    version = "0.0.0+rev=28e327c";
     src = fetchFromGitHub {
       owner = "MichaHoffmann";
       repo = "tree-sitter-hcl";
-      rev = "009def4ae38ec30e5b40beeae26efe93484ab286";
-      hash = "sha256-3tM4cggewH2uorO8sgM0E/YFt1//zxBKHAqZVNmZVQU=";
+      rev = "28e327cd3f5be4816020b1230c0602a6deb40290";
+      hash = "sha256-IAcr6D53b6i8S9/5ZTHKcH6BBPcg4BIbssD16n382YM=";
     };
     location = "dialects/terraform";
     meta.homepage = "https://github.com/MichaHoffmann/tree-sitter-hcl";
@@ -3343,12 +3332,12 @@
   };
   vhdl = buildGrammar {
     language = "vhdl";
-    version = "0.0.0+rev=ec2cb14";
+    version = "0.0.0+rev=5840549";
     src = fetchFromGitHub {
       owner = "jpt13653903";
       repo = "tree-sitter-vhdl";
-      rev = "ec2cb14f68053cf49d1d18cd5742af8e81771ebb";
-      hash = "sha256-UbrTs3r+0gSHePTRiHyxZe55t9EIkaK2Auwojq6Dd+A=";
+      rev = "5840549516f2faf8c45cae5a3b16c1b81a2498a1";
+      hash = "sha256-53KZbyiYZR/vlmgcELzo/0+Fop3CQrFQudFpARbNrEs=";
     };
     meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
   };
@@ -3464,35 +3453,35 @@
   };
   xml = buildGrammar {
     language = "xml";
-    version = "0.0.0+rev=291b020";
+    version = "0.0.0+rev=87be254";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-xml";
-      rev = "291b02018c525abe70fec41559cfe8f2f1cc84b2";
-      hash = "sha256-UxFI86fbhuij+QTex4l139PPMMgAha7rZcBlHSRPJYI=";
+      rev = "87be254e12169240a0e0214dbee5e208df96fa75";
+      hash = "sha256-Wf5PY8I0i/YH5dTgVhiZ+DZ2LGsc+NPVWyzkidaQxeI=";
     };
     location = "xml";
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-xml";
   };
   xresources = buildGrammar {
     language = "xresources";
-    version = "0.0.0+rev=dcbce0c";
+    version = "0.0.0+rev=45c020e";
     src = fetchFromGitHub {
       owner = "ValdezFOmar";
       repo = "tree-sitter-xresources";
-      rev = "dcbce0c5dde0fca01dd83a8f497ebe4d053eab1d";
-      hash = "sha256-JgPQxB0nT+4YvwKfAHgUC+Eo664l93ITuWLG7IWUZnU=";
+      rev = "45c020e74e924d8e3a0656a0dbe18688c063f5f0";
+      hash = "sha256-+HXnWfSlI09HOeBfKx1FJVSn4rXbjIlMTrTYvtHudIU=";
     };
     meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-xresources";
   };
   yaml = buildGrammar {
     language = "yaml";
-    version = "0.0.0+rev=08c5caa";
+    version = "0.0.0+rev=3431ec2";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-yaml";
-      rev = "08c5caaeb34e5ccd614706d3b5359a78f1c9e275";
-      hash = "sha256-mQvo90Z4xCXwMDKnCGScw9dKtplEtJuRa1QDjhM4wR4=";
+      rev = "3431ec21da1dde751bab55520963cf3a4f1121f3";
+      hash = "sha256-4XYAgMXq9AmEuejbM+y1x9oHrStxgrXlm3zg33iEvNQ=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-yaml";
   };
