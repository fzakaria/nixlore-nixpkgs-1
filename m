From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.nvim-treesitter: update grammars
Date: Fri, 30 May 2025 03:51:29 +0000
Message-ID: <412235.patch.1a5eb7256af4@nixpkgs.nixlore.dev>
In-Reply-To: <412235@nixpkgs.nixlore.dev>
References: <412235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412235/commits/1a5eb7256af4c2d94c445c5ac190b82c86e1bc00
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/nvim-treesitter/generated.nix | 125 ++++++++++--------
 1 file changed, 68 insertions(+), 57 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 6cd3aca03402..1979699c777c 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -231,15 +231,26 @@
   };
   c = buildGrammar {
     language = "c";
-    version = "0.0.0+rev=2a265d6";
+    version = "0.0.0+rev=0910937";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-c";
-      rev = "2a265d69a4caf57108a73ad2ed1e6922dd2f998c";
-      hash = "sha256-6sebiNg9P/B/5HrbGO7bl3GHVMfVUepetJuszEeTh+8=";
+      rev = "091093731389448e10822dd140621cfec1ff96b2";
+      hash = "sha256-VKbmi5UjwkK1sME11x97lAvLvliDK4Wc/1V0hkQZDS0=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-c";
   };
+  c3 = buildGrammar {
+    language = "c3";
+    version = "0.0.0+rev=dce56cc";
+    src = fetchFromGitHub {
+      owner = "c3lang";
+      repo = "tree-sitter-c3";
+      rev = "dce56ccc5d2731ac14a0f6bb3fd1666d994b2a25";
+      hash = "sha256-EWM787+zcaEULu2fnt/fmATSmBhVU/zp9vxI4xdcXEI=";
+    };
+    meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
+  };
   c_sharp = buildGrammar {
     language = "c_sharp";
     version = "0.0.0+rev=b5eb574";
@@ -319,12 +330,12 @@
   };
   cmake = buildGrammar {
     language = "cmake";
-    version = "0.0.0+rev=c2fdefa";
+    version = "0.0.0+rev=cf97996";
     src = fetchFromGitHub {
       owner = "uyha";
       repo = "tree-sitter-cmake";
-      rev = "c2fdefaf7ae3b7c5cf11705fe63c516b1c490590";
-      hash = "sha256-053MSoEeeSPOVKWR96tZnZjXbR+597ZoqE8ai9CEWKc=";
+      rev = "cf9799600b2ba5e6620fdabddec3b2db8306bc46";
+      hash = "sha256-OxViW7H5fNc5BP072ob7GGgx1EYc6TiQEut0wHGrE1c=";
     };
     meta.homepage = "https://github.com/uyha/tree-sitter-cmake";
   };
@@ -474,12 +485,12 @@
   };
   desktop = buildGrammar {
     language = "desktop";
-    version = "0.0.0+rev=6d66eea";
+    version = "0.0.0+rev=afec309";
     src = fetchFromGitHub {
       owner = "ValdezFOmar";
       repo = "tree-sitter-desktop";
-      rev = "6d66eea37afa1d6bc1e25ef457113743df42416d";
-      hash = "sha256-vaWcgt4bwO1PCG0BJrp6oSY6DEWfMiuWtOPUwKvzmPg=";
+      rev = "afec3093f6102b83a72aece728c53d17d3fcb2d4";
+      hash = "sha256-71ovOHHxER2R8d8Vkgk+PlOO9GbtlRJApcet0FSfJKg=";
     };
     meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-desktop";
   };
@@ -573,12 +584,12 @@
   };
   dtd = buildGrammar {
     language = "dtd";
-    version = "0.0.0+rev=0d9a809";
+    version = "0.0.0+rev=291b020";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-xml";
-      rev = "0d9a8099c963ed53e183425c1b47fa2622c8eaf7";
-      hash = "sha256-0kqCDLCxsvrqu5pKrDZDJt9lSlxU6fzM/CxrWb/oodw=";
+      rev = "291b02018c525abe70fec41559cfe8f2f1cc84b2";
+      hash = "sha256-UxFI86fbhuij+QTex4l139PPMMgAha7rZcBlHSRPJYI=";
     };
     location = "dtd";
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-xml";
@@ -608,12 +619,12 @@
   };
   editorconfig = buildGrammar {
     language = "editorconfig";
-    version = "0.0.0+rev=3f2b371";
+    version = "0.0.0+rev=65de8da";
     src = fetchFromGitHub {
       owner = "ValdezFOmar";
       repo = "tree-sitter-editorconfig";
-      rev = "3f2b371537355f6e53cc3af37f79ba450efb5132";
-      hash = "sha256-z5pTG7EbmEZV+5RtXI8jGxxb0ifb67EJXquWQ0IA1a8=";
+      rev = "65de8da4ff21a8be40adb5dadcd7a0f39d2f0747";
+      hash = "sha256-nxDl0/2zsTL7ae1L+NvMn2QoaaJa0YTk7BP8bHnkAUA=";
     };
     meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-editorconfig";
   };
@@ -884,12 +895,12 @@
   };
   gdscript = buildGrammar {
     language = "gdscript";
-    version = "0.0.0+rev=48b4933";
+    version = "0.0.0+rev=e964ce9";
     src = fetchFromGitHub {
       owner = "PrestonKnopp";
       repo = "tree-sitter-gdscript";
-      rev = "48b49330888a4669b48619b211cc8da573827725";
-      hash = "sha256-mGmrCK3nGSzi/66mOxvpRyTA9b74aTMSoIISqzj+l90=";
+      rev = "e964ce912b5b835f1caedb600df9d5be77e803a8";
+      hash = "sha256-nLe5AY3my4fjez6EFRL8l3JFJWJWoq3jWUn0Apq/Lac=";
     };
     meta.homepage = "https://github.com/PrestonKnopp/tree-sitter-gdscript";
   };
@@ -1424,12 +1435,12 @@
   };
   janet_simple = buildGrammar {
     language = "janet_simple";
-    version = "0.0.0+rev=b08b402";
+    version = "0.0.0+rev=7e28cbf";
     src = fetchFromGitHub {
       owner = "sogaiu";
       repo = "tree-sitter-janet-simple";
-      rev = "b08b402207fba0037d5152ce7c521351147f4388";
-      hash = "sha256-9mNMur8oPdCCh5/gn5GLR9HFVM/phOOX2+b5EpI4Ey8=";
+      rev = "7e28cbf1ca061887ea43591a2898001f4245fddf";
+      hash = "sha256-qWsUPZfQkuEUiuCSsqs92MIMEvdD+q2bwKir3oE5thc=";
     };
     meta.homepage = "https://github.com/sogaiu/tree-sitter-janet-simple";
   };
@@ -1558,12 +1569,12 @@
   };
   julia = buildGrammar {
     language = "julia";
-    version = "0.0.0+rev=12a3aed";
+    version = "0.0.0+rev=18b739c";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-julia";
-      rev = "12a3aede757bc7fbdfb1909507c7a6fddd31df37";
-      hash = "sha256-527US8LI8ZItb/O0em47+v4HnYnhJd48KBAWpasD62E=";
+      rev = "18b739c1563c83fc816170a4241adfa4b69e5c47";
+      hash = "sha256-DLzbu/r+CNQinHDoy4IihHHbr/j+WDMfimn03gWNO5s=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-julia";
   };
@@ -1702,12 +1713,12 @@
   };
   liquid = buildGrammar {
     language = "liquid";
-    version = "0.0.0+rev=d269f4d";
+    version = "0.0.0+rev=d6ebde3";
     src = fetchFromGitHub {
       owner = "hankthetank27";
       repo = "tree-sitter-liquid";
-      rev = "d269f4d52cd08f6cbc6636ee23cc30a9f6c32e42";
-      hash = "sha256-vOQirMsR+UqUyC7yJfuFynXEorkkUYjAB4C08Wf+zE4=";
+      rev = "d6ebde3974742cd1b61b55d1d94aab1dacb41056";
+      hash = "sha256-rcRbo6iyO2uC2OS0dR20xJlDlBdCoyIUc9nEv0KPWxI=";
     };
     meta.homepage = "https://github.com/hankthetank27/tree-sitter-liquid";
   };
@@ -1869,12 +1880,12 @@
   };
   mlir = buildGrammar {
     language = "mlir";
-    version = "0.0.0+rev=3b2ae4c";
+    version = "0.0.0+rev=4d2396f";
     src = fetchFromGitHub {
       owner = "artagnon";
       repo = "tree-sitter-mlir";
-      rev = "3b2ae4ce9a8abca997ed3b34625d462248d1bbac";
-      hash = "sha256-js25s2JqvhQgbHzFJquBYv1+WRDgUCNby/PMn5CzwBA=";
+      rev = "4d2396f21722d0c8d2ea285f380b21f1a71668b3";
+      hash = "sha256-zYT9C6NXJqlOiv2JZLTfu4Vv4tmwA1SaKWKRFobrJKc=";
     };
     generate = true;
     meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2093,12 +2104,12 @@
   };
   perl = buildGrammar {
     language = "perl";
-    version = "0.0.0+rev=ecd90bd";
+    version = "0.0.0+rev=a2d8e5a";
     src = fetchFromGitHub {
       owner = "tree-sitter-perl";
       repo = "tree-sitter-perl";
-      rev = "ecd90bd8b381bcc7219fed4fe351903630e761c6";
-      hash = "sha256-iIa0FJ4kCgfOM/jKwSpaGyOlNwUtczhqoO5gKW7PAHI=";
+      rev = "a2d8e5a32a63019d25bb7452455f4d646d11cce5";
+      hash = "sha256-4it9/LCX36i0XYikYrL8OTwUlfUiJMTV58sYyJ78HQg=";
     };
     meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
   };
@@ -3006,12 +3017,12 @@
   };
   tcl = buildGrammar {
     language = "tcl";
-    version = "0.0.0+rev=f15e711";
+    version = "0.0.0+rev=8f11ac7";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-tcl";
-      rev = "f15e711167661d1ba541d4f62b9dbfc4ce61ec56";
-      hash = "sha256-173xUAc2/LMDQSTEM3l3R4UuF/R5fdUyhEpXv6Eh02s=";
+      rev = "8f11ac7206a54ed11210491cee1e0657e2962c47";
+      hash = "sha256-JrGSHGolf7OhInxotXslw1QXxJscl+bXCxZPYJeBfTY=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-tcl";
   };
@@ -3029,12 +3040,12 @@
   };
   templ = buildGrammar {
     language = "templ";
-    version = "0.0.0+rev=54367ac";
+    version = "0.0.0+rev=5504cc9";
     src = fetchFromGitHub {
       owner = "vrischmann";
       repo = "tree-sitter-templ";
-      rev = "54367acb2b250879f39f2afee123c917ed0798e0";
-      hash = "sha256-LJ1Hu64pDv0gwovp2yrINM+G4aHNUF0Gc1K7QXEwXpo=";
+      rev = "5504cc96fbf5c9a029add2dfcb6e585e8fdaad75";
+      hash = "sha256-bbwRwk8FHmtL4VcGIWm9w5ApPfYN0EAHHkcjt7wF1OY=";
     };
     meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
   };
@@ -3096,12 +3107,12 @@
   };
   tlaplus = buildGrammar {
     language = "tlaplus";
-    version = "0.0.0+rev=4ba91b0";
+    version = "0.0.0+rev=2d83194";
     src = fetchFromGitHub {
       owner = "tlaplus-community";
       repo = "tree-sitter-tlaplus";
-      rev = "4ba91b07b97741a67f61221d0d50e6d962e4987e";
-      hash = "sha256-Oc+VYBLP1XcfMTWmcYyJRXzq1Ty838TnF2fPGIsjtOE=";
+      rev = "2d831940c782850f64dabf5b7b17e9e51f7f0ebb";
+      hash = "sha256-AW22SNBF6Y2jD6ROwE3vANWGX08HqR0XjVkthAL+QJs=";
     };
     meta.homepage = "https://github.com/tlaplus-community/tree-sitter-tlaplus";
   };
@@ -3287,12 +3298,12 @@
   };
   v = buildGrammar {
     language = "v";
-    version = "0.0.0+rev=59a8889";
+    version = "0.0.0+rev=0f963ca";
     src = fetchFromGitHub {
       owner = "vlang";
       repo = "v-analyzer";
-      rev = "59a8889d84a293d7c0366d14c8dbb0eec24fe889";
-      hash = "sha256-I6+4CRwLNFwozNRNE5+cbrOX8hBroCh90H2V7qo2gIo=";
+      rev = "0f963ca4c0cc888252f5a31f37c974d5e2527d06";
+      hash = "sha256-kDPxBgmde4ChaH+45yly2kkqW7G3w68JZMWOZKYwBas=";
     };
     location = "tree_sitter_v";
     meta.homepage = "https://github.com/vlang/v-analyzer";
@@ -3332,12 +3343,12 @@
   };
   vhdl = buildGrammar {
     language = "vhdl";
-    version = "0.0.0+rev=35ed277";
+    version = "0.0.0+rev=ec2cb14";
     src = fetchFromGitHub {
       owner = "jpt13653903";
       repo = "tree-sitter-vhdl";
-      rev = "35ed277d3e98836796bc764010dc3fb800d14ee4";
-      hash = "sha256-BuPqRNzsPKaUwXNp10KoZwnW5+/rFQ/11TcY0DpNUuk=";
+      rev = "ec2cb14f68053cf49d1d18cd5742af8e81771ebb";
+      hash = "sha256-UbrTs3r+0gSHePTRiHyxZe55t9EIkaK2Auwojq6Dd+A=";
     };
     meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
   };
@@ -3453,35 +3464,35 @@
   };
   xml = buildGrammar {
     language = "xml";
-    version = "0.0.0+rev=0d9a809";
+    version = "0.0.0+rev=291b020";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-xml";
-      rev = "0d9a8099c963ed53e183425c1b47fa2622c8eaf7";
-      hash = "sha256-0kqCDLCxsvrqu5pKrDZDJt9lSlxU6fzM/CxrWb/oodw=";
+      rev = "291b02018c525abe70fec41559cfe8f2f1cc84b2";
+      hash = "sha256-UxFI86fbhuij+QTex4l139PPMMgAha7rZcBlHSRPJYI=";
     };
     location = "xml";
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-xml";
   };
   xresources = buildGrammar {
     language = "xresources";
-    version = "0.0.0+rev=d0f9dc7";
+    version = "0.0.0+rev=dcbce0c";
     src = fetchFromGitHub {
       owner = "ValdezFOmar";
       repo = "tree-sitter-xresources";
-      rev = "d0f9dc7cec4dc15fc6f9d556bb4e9dd5050328a6";
-      hash = "sha256-3TBpNdIsmOutazBlMKAsQaq7RPu4vUeZMFuZ2/2HDKo=";
+      rev = "dcbce0c5dde0fca01dd83a8f497ebe4d053eab1d";
+      hash = "sha256-JgPQxB0nT+4YvwKfAHgUC+Eo664l93ITuWLG7IWUZnU=";
     };
     meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-xresources";
   };
   yaml = buildGrammar {
     language = "yaml";
-    version = "0.0.0+rev=1805917";
+    version = "0.0.0+rev=08c5caa";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-yaml";
-      rev = "1805917414a9a8ba2473717fd69447277a175fae";
-      hash = "sha256-lcdlvzDhl0mDCe4olMoEynxFFLfn3w4p24C1k/7DItA=";
+      rev = "08c5caaeb34e5ccd614706d3b5359a78f1c9e275";
+      hash = "sha256-mQvo90Z4xCXwMDKnCGScw9dKtplEtJuRa1QDjhM4wR4=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-yaml";
   };
