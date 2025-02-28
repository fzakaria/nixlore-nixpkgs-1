From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins: update on 2025-02-28
Date: Fri, 28 Feb 2025 14:29:11 +0000
Message-ID: <385809.patch.f4f79c9c9fa0@nixpkgs.nixlore.dev>
In-Reply-To: <385809@nixpkgs.nixlore.dev>
References: <385809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385809/commits/f4f79c9c9fa02ac21370e6b7080a48f3cfcb8daf
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 1150 ++++++++---------
 .../editors/vim/plugins/overrides.nix         |    2 +
 2 files changed, 577 insertions(+), 575 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d4c0361227fe..48928ca4a2bc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -70,12 +70,12 @@ final: prev:
 
   CopilotChat-nvim = buildVimPlugin {
     pname = "CopilotChat.nvim";
-    version = "2025-02-15";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "CopilotC-Nvim";
       repo = "CopilotChat.nvim";
-      rev = "7e6583c75f1231ea1eac70e06995dd3f97a58478";
-      sha256 = "17rql0fky15xx5r6n7vjjql6c4p93wjvfxxyws6jnyvwvdw7bz0m";
+      rev = "f8d47ce9adace3c1fe9fa7737bc1fde861bb8317";
+      sha256 = "0l910b7ww07a0vpnbx9xwm2r20rnp7xn902mddd7y769pa99fnb0";
     };
     meta.homepage = "https://github.com/CopilotC-Nvim/CopilotChat.nvim/";
     meta.hydraPlatforms = [ ];
@@ -83,12 +83,12 @@ final: prev:
 
   Coqtail = buildVimPlugin {
     pname = "Coqtail";
-    version = "2025-01-04";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "whonore";
       repo = "Coqtail";
-      rev = "9bd2a1818e08fd6e52d72024a60c51a983770c81";
-      sha256 = "10qvp5pikcyyrvjaa9baabkdanix506vdbwj3ylgxxg8w3r1iapb";
+      rev = "77ff3fa0b0eb0453ca52467c53004330f010e3f0";
+      sha256 = "12vifxvh0hqbccygz8bhcdchw583az74kzkjb86h0dw16f3wdmi2";
     };
     meta.homepage = "https://github.com/whonore/Coqtail/";
     meta.hydraPlatforms = [ ];
@@ -200,12 +200,12 @@ final: prev:
 
   LeaderF = buildVimPlugin {
     pname = "LeaderF";
-    version = "2025-02-06";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "Yggdroot";
       repo = "LeaderF";
-      rev = "5fec453720246f85ba5238a6f14a3649b8b41573";
-      sha256 = "1wl04yjsilxp4vhfkhqcf3hki07w29i5k5zrz15bf70163208206";
+      rev = "ce7246f7a76c3804d5b5b5e704e4acf9d67042f2";
+      sha256 = "0vsfxv8ji4q31n0pjdg73z35inbhgwl4naw8njwc18kvnww402zr";
     };
     meta.homepage = "https://github.com/Yggdroot/LeaderF/";
     meta.hydraPlatforms = [ ];
@@ -369,12 +369,12 @@ final: prev:
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "2025-02-12";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "97b08f928d355bd6d5dee595fdf667b5bfb6329f";
-      sha256 = "05fhbljc0qisy5fzzlmg4pwjzv2x8bq37k47vsn6d0a9gwslbahd";
+      rev = "9f548557c1ef2ea24a4e24940cf0011c448112ae";
+      sha256 = "1y3ay8pzjpfg3gjw4vp4c3xmwgmj49c19w0y760ivsfihcgkdd13";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.hydraPlatforms = [ ];
@@ -565,12 +565,12 @@ final: prev:
 
   actions-preview-nvim = buildVimPlugin {
     pname = "actions-preview.nvim";
-    version = "2025-02-15";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "aznhe21";
       repo = "actions-preview.nvim";
-      rev = "a778d4063676bfdb9c792d39bc9bcd7972d2b7e7";
-      sha256 = "1sdccpjn8ihnk5l29qpk7gmwr1nfh1rkhq8vch8mqiicxjdrdnki";
+      rev = "4ab7842eb6a5b6d2b004f8234dcf33382a0fdde2";
+      sha256 = "0qh9inc4vjpkihsrr2glp1izdssbyv3gj5mwk5g93n6b22i63z9h";
     };
     meta.homepage = "https://github.com/aznhe21/actions-preview.nvim/";
     meta.hydraPlatforms = [ ];
@@ -604,12 +604,12 @@ final: prev:
 
   aerial-nvim = buildVimPlugin {
     pname = "aerial.nvim";
-    version = "2025-02-14";
+    version = "2025-02-15";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "aerial.nvim";
-      rev = "4c57c5016a6553e0c6b5d93ed60e8fb3dfe69517";
-      sha256 = "1jqfadkxv1j1p23ih1fj8ypyg3ppqlhh9p8z4ns6mn6cwrrvp81b";
+      rev = "3284a2cb858ba009c79da87d5e010ccee3c99c4d";
+      sha256 = "0fsvd6ndkp3r8lzpyshqshapna5sh37nz6qabznpwpwax42ghakp";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/aerial.nvim/";
@@ -644,12 +644,12 @@ final: prev:
 
   agitator-nvim = buildVimPlugin {
     pname = "agitator.nvim";
-    version = "2025-02-13";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "emmanueltouzery";
       repo = "agitator.nvim";
-      rev = "84ce6104f2b5ed3741a847ecd37933f058a72dd0";
-      sha256 = "0vl2sa2l0r5imvy6cy5is6b06qpli7ak6y8z400zqpdmcx0vmbhs";
+      rev = "f28f7b4faeddbd95b195569544f3d6920a30d434";
+      sha256 = "160bhk374vqfvidkq78cww65wvfinmd5fvacwb7nhfnal2qrnilk";
     };
     meta.homepage = "https://github.com/emmanueltouzery/agitator.nvim/";
     meta.hydraPlatforms = [ ];
@@ -696,12 +696,12 @@ final: prev:
 
   ale = buildVimPlugin {
     pname = "ale";
-    version = "2025-02-07";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "dense-analysis";
       repo = "ale";
-      rev = "e5d6d94f71003e4d0d3b1c77cc4e2514b415e9f9";
-      sha256 = "080w241gabd1ka3iqn3piz688vi06gbaz13ln15v9cdkvfpp7izx";
+      rev = "e319d489410df7705d72708ff9e44ae730721ac8";
+      sha256 = "1ph10lz34gill3g3fwr76j1val1hx1pkkdms8wy66bx1s66rgr1l";
     };
     meta.homepage = "https://github.com/dense-analysis/ale/";
     meta.hydraPlatforms = [ ];
@@ -839,12 +839,12 @@ final: prev:
 
   astrocore = buildVimPlugin {
     pname = "astrocore";
-    version = "2025-02-14";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrocore";
-      rev = "8226d10be615ef3a0716e659b016bdadccbfd84d";
-      sha256 = "1ljd1fdgj4li9d575zs99nyfp257gii5z7cyl81f0ijra8z6w0rk";
+      rev = "44a3dc0bf1591022b2a6bc89dccdfac1be17bec9";
+      sha256 = "0sn7c91sc9zmrm3lljvj0bnwcjfa47pap9gqmp0vy0i9mwrhigm6";
     };
     meta.homepage = "https://github.com/AstroNvim/astrocore/";
     meta.hydraPlatforms = [ ];
@@ -852,12 +852,12 @@ final: prev:
 
   astrolsp = buildVimPlugin {
     pname = "astrolsp";
-    version = "2025-01-30";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrolsp";
-      rev = "292b2c9bf530182780e6f99acdf1c47efb53f656";
-      sha256 = "134n875c97grpxpg53k3v4yxsr1basz7mhd9ffw2lvszq5j6gsdj";
+      rev = "909fbe64f3f87d089ff3777751261544557117cc";
+      sha256 = "1jqcmailpj7n0nkzd1dw23342gwcf4mxs04kcvbpv06l6gaw74mr";
     };
     meta.homepage = "https://github.com/AstroNvim/astrolsp/";
     meta.hydraPlatforms = [ ];
@@ -878,12 +878,12 @@ final: prev:
 
   astroui = buildVimPlugin {
     pname = "astroui";
-    version = "2025-01-19";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astroui";
-      rev = "159839e503b8ea74cad2954cf1aa85eaa611af37";
-      sha256 = "00zkb42cd43j58gm24mxf85y2l3a0gfhiaa4pvr5n2dh9dbavwvb";
+      rev = "d7eacef8b388536390d5f91cb7cba67e52be3cfe";
+      sha256 = "0w48w0yqqq5sv1pjlv2f1fvsvg6j1fgw2qlffj4pwqqpif87dn59";
     };
     meta.homepage = "https://github.com/AstroNvim/astroui/";
     meta.hydraPlatforms = [ ];
@@ -1256,12 +1256,12 @@ final: prev:
 
   bamboo-nvim = buildVimPlugin {
     pname = "bamboo.nvim";
-    version = "2024-12-30";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "ribru17";
       repo = "bamboo.nvim";
-      rev = "0a94f81705733951be286493b8d1876d0e3d990f";
-      sha256 = "17vgvc80k51a3y7w1wpmg9a7il2lls27653ij2kryyys6x1fq7g9";
+      rev = "d100fc78184ba9365fc6a4988518652e792cf6ec";
+      sha256 = "0fqby62yki21z7c3nb5xglgkc57904lik6w0cra5s6v4j3kiqnyy";
     };
     meta.homepage = "https://github.com/ribru17/bamboo.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1295,12 +1295,12 @@ final: prev:
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "2025-02-10";
+    version = "2025-02-22";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "2fdd4e53286dbb8978699b5e1cd09835362a70f3";
-      sha256 = "17rz6v9a6mqnd43746cii9nnf6qkaz29q1cybjyksqi007dbpk8y";
+      rev = "3f13e15c53ea2aaf79c24ceab725309d87f0619c";
+      sha256 = "1z6pdf707r2rpmzi057dhcmd045695v03215asn1hdn8r294zcmg";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.hydraPlatforms = [ ];
@@ -1321,12 +1321,12 @@ final: prev:
 
   base46 = buildVimPlugin {
     pname = "base46";
-    version = "2025-02-15";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "base46";
-      rev = "e2ccd9c5c586ed0f2e83caa0061a625d1bd96a47";
-      sha256 = "1x4qi9wlcirbgmgfymq7cpc2i7aizcqnzqadfr2drx0ivzg7jn0g";
+      rev = "59566882e09a8a77dbdb33b678a93680c36ae089";
+      sha256 = "1ada1dwx0xgmhs0j9la4sd7m5pl8l72sfxn08rpwl728gsx9njdx";
     };
     meta.homepage = "https://github.com/nvchad/base46/";
     meta.hydraPlatforms = [ ];
@@ -1412,12 +1412,12 @@ final: prev:
 
   blink-cmp-copilot = buildVimPlugin {
     pname = "blink-cmp-copilot";
-    version = "2025-01-16";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "giuxtaposition";
       repo = "blink-cmp-copilot";
-      rev = "5d4ed42c5d7d144012792bb6cc4ac7899a108169";
-      sha256 = "1arlk7mq604fp210hr9i7y83iy25zcckw1n4wliz7jm9pz43sj8x";
+      rev = "439cff78780c033aa23cf061d7315314b347e3c1";
+      sha256 = "1fqmcr0f292xbr0wjwbq8xs60j0frqq4phi6ad37yl9mzrg80hf4";
     };
     meta.homepage = "https://github.com/giuxtaposition/blink-cmp-copilot/";
     meta.hydraPlatforms = [ ];
@@ -1425,12 +1425,12 @@ final: prev:
 
   blink-cmp-dictionary = buildVimPlugin {
     pname = "blink-cmp-dictionary";
-    version = "2025-02-10";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "Kaiser-Yang";
       repo = "blink-cmp-dictionary";
-      rev = "06bc48096e2c5cce57f04843ddcb59941532c2d6";
-      sha256 = "1699rshxq7rgjahd6iy9jdi2lkq26f1mhqg3l3gzx79q7abwxyj8";
+      rev = "3d49f934059fb59f657b547d90a526d00540634e";
+      sha256 = "00bz1pi5hxgj83zdyv1n9ssg99mrdn1nxy36j71q2686pzsa92ga";
     };
     meta.homepage = "https://github.com/Kaiser-Yang/blink-cmp-dictionary/";
     meta.hydraPlatforms = [ ];
@@ -1438,12 +1438,12 @@ final: prev:
 
   blink-cmp-git = buildVimPlugin {
     pname = "blink-cmp-git";
-    version = "2025-02-15";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "Kaiser-Yang";
       repo = "blink-cmp-git";
-      rev = "2d52cb8e3b74abf962dbfda66aca924dc27678a3";
-      sha256 = "1sqz62pcp5ya4syjc8lky27mcd24l80p07jmczxcy3ksl47q72pn";
+      rev = "57f698ca503aa5aeecc338a65567f74b533c0de3";
+      sha256 = "0sd4czm54vqwlpm9i3k13ldqcak4jnifhbx6mh6wi71mkfs9hbpw";
     };
     meta.homepage = "https://github.com/Kaiser-Yang/blink-cmp-git/";
     meta.hydraPlatforms = [ ];
@@ -1477,12 +1477,12 @@ final: prev:
 
   blink-copilot = buildVimPlugin {
     pname = "blink-copilot";
-    version = "2025-02-08";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "fang2hou";
       repo = "blink-copilot";
-      rev = "bcd003b946e4bdce2c9da34f0704d3cca94dd13f";
-      sha256 = "1x6w5mviz138kpphzrdxgclfqspx5gg7ar6j75r4vpsfmvw3dryz";
+      rev = "08ed48deb89a6b39fdb46fb7e6aee426ae174c09";
+      sha256 = "0hqhmycljpqsd089zlaysm8hzribbpxv693pxlxzs90n7b5yd7jp";
     };
     meta.homepage = "https://github.com/fang2hou/blink-copilot/";
     meta.hydraPlatforms = [ ];
@@ -1503,12 +1503,12 @@ final: prev:
 
   blink-ripgrep-nvim = buildVimPlugin {
     pname = "blink-ripgrep.nvim";
-    version = "2025-02-14";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "blink-ripgrep.nvim";
-      rev = "9bdbf9af7d78f20ab8a58430f11fdc1a65e9de4a";
-      sha256 = "0c13iqxvsy739fgr1dllxsc99qjcqm34l5hxpgxj4rsj76a6zsm6";
+      rev = "305e1ae5363f527abdfd71915a3fe1f42af52824";
+      sha256 = "1hcfyicgf33dlr2hhgnhhzdcxxqw1v8v1yjfbnwvlcsgw0rhjl8w";
     };
     meta.homepage = "https://github.com/mikavilpas/blink-ripgrep.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1542,12 +1542,12 @@ final: prev:
 
   bluloco-nvim = buildVimPlugin {
     pname = "bluloco.nvim";
-    version = "2025-01-21";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "uloco";
       repo = "bluloco.nvim";
-      rev = "6b014b473aac4bf9470f926a3f5568ebc2ce5f08";
-      sha256 = "100gbjpkd6mj2k9whcji82lqg6xl4nnq2vg6nxcw5zq0lhgp2lrq";
+      rev = "d1cd1b5bd8798cdf24e9fc9d5e9311742049da05";
+      sha256 = "0jwslqfawjmmqm0jz62sf7ykgwry0qsfiip9m16jcqbrg5qvmdbd";
     };
     meta.homepage = "https://github.com/uloco/bluloco.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1620,12 +1620,12 @@ final: prev:
 
   bufexplorer = buildVimPlugin {
     pname = "bufexplorer";
-    version = "2024-11-07";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "jlanzarotta";
       repo = "bufexplorer";
-      rev = "d9905ad260b8abce5b3cd1df465aba9cbca05943";
-      sha256 = "14c4rdlcg5mxqdff0cw21gy07fcy4kh3hk375bq2k6fd0rpbl909";
+      rev = "93ad8af26ddf2a1c97b0566f9954a23320144663";
+      sha256 = "092nim9wwin9girdq6vxvmiw2w86aaq85v2vp0d9i09c0h9pvmx8";
     };
     meta.homepage = "https://github.com/jlanzarotta/bufexplorer/";
     meta.hydraPlatforms = [ ];
@@ -1724,12 +1724,12 @@ final: prev:
 
   catppuccin-nvim = buildVimPlugin {
     pname = "catppuccin-nvim";
-    version = "2025-02-12";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "nvim";
-      rev = "0b2437bcc12b4021614dc41fcea9d0f136d94063";
-      sha256 = "0zai4prpvcm6s2mnsfbg96pn21nvgrd13b2li19a9676v430rk64";
+      rev = "7ab1a6ec70a664ecb95d84669efc20aaf4f4ed1b";
+      sha256 = "071p2zjblww6vjaha1lpmfj5bdf3607af08lxa9m49qmcsmncgw3";
     };
     meta.homepage = "https://github.com/catppuccin/nvim/";
     meta.hydraPlatforms = [ ];
@@ -1789,12 +1789,12 @@ final: prev:
 
   chadtree = buildVimPlugin {
     pname = "chadtree";
-    version = "2025-02-13";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "chadtree";
-      rev = "d5c3af0f6280fc005ad81cc86f9dee295160d395";
-      sha256 = "1kwd52xnwhg7kf5aha5kl4dyz9isg72dszjvvss7ml583lmqh9g7";
+      rev = "3d581529d6d19af1e6eb8467aae150def12af742";
+      sha256 = "13r39qdwdn0d5az1phhbk8g7yc4jpm7scw0r3ixxlm8lhq47zsl3";
     };
     meta.homepage = "https://github.com/ms-jpq/chadtree/";
     meta.hydraPlatforms = [ ];
@@ -1958,12 +1958,12 @@ final: prev:
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "2025-02-13";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "680a50111f6ebbbc0f126d07ad701bdbd4d1c599";
-      sha256 = "1s3c3lck6j6lb7l5zkl42iyrrzm153akf22yijvx7dagdlx5amnn";
+      rev = "1d96327bf64189110286811a2b502c8c2262d4ca";
+      sha256 = "1h2jpy5d8abldlcnzql7zqb3q8c6895xyk51x2ncqfhyjwf0a0g8";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2712,12 +2712,12 @@ final: prev:
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "2025-02-10";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "408e2506338a137b607a00dffe3bad56518a6686";
-      sha256 = "0jvj3vpkaha5ns4d1q9d5gqrid0kn7vgypkk61md76h582n2yy3n";
+      rev = "b7d75378ff80f0618b3b567993d5545f071d0219";
+      sha256 = "1fad7gszydcyl7a4xwrkv0phmakwp6vijirxxvmb2dx9kj8qnzk2";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2764,12 +2764,12 @@ final: prev:
 
   codecompanion-nvim = buildVimPlugin {
     pname = "codecompanion.nvim";
-    version = "2025-02-14";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "codecompanion.nvim";
-      rev = "a38e90af9ee544e5243b541738567944050f5904";
-      sha256 = "1iwgqcnrxyh31qm3g08fy83wff4rl2jx1vyx4jsb0ms5larhqb5y";
+      rev = "6a37fdbdf3c0fbe9c297e2b37a5598c9c08cfe9f";
+      sha256 = "0z5zqqh6fx8d1vnjgh2yslwmc15wh5yz0npl9j7fwi6csl33z476";
     };
     meta.homepage = "https://github.com/olimorris/codecompanion.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2842,12 +2842,12 @@ final: prev:
 
   colorful-menu-nvim = buildVimPlugin {
     pname = "colorful-menu.nvim";
-    version = "2025-02-17";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "xzbdmw";
       repo = "colorful-menu.nvim";
-      rev = "e1b4095e3726156e65d009f06ad1076b0d75dd3e";
-      sha256 = "0d23l2l92n7wp0am0raap7vsjxqzgv3dc60rcwpbix138fxxas96";
+      rev = "f05ca76486c051a7a6597a433a183952b37f2346";
+      sha256 = "1ivagk6rbhh9jp7fpyi6dycqlwgwy7542a71sr3zsn2izlqcn7wq";
     };
     meta.homepage = "https://github.com/xzbdmw/colorful-menu.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3050,12 +3050,12 @@ final: prev:
 
   conform-nvim = buildVimPlugin {
     pname = "conform.nvim";
-    version = "2025-02-13";
+    version = "2025-02-15";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "conform.nvim";
-      rev = "8ed162b0637d4c4f69ebe3e8e49b35662a82e137";
-      sha256 = "131rkpm2fcxhbhhy0c8y9dnz8vhsyvavdagrzp76p23miw32jnwn";
+      rev = "a6f5bdb78caa305496357d17e962bbc4c0b392e2";
+      sha256 = "1jkm8pbfnp2s9y70cc67pj2fa25a4jl1y4lx6y1k5i323f4lplhz";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/conform.nvim/";
@@ -3064,12 +3064,12 @@ final: prev:
 
   conjure = buildVimPlugin {
     pname = "conjure";
-    version = "2025-02-15";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "Olical";
       repo = "conjure";
-      rev = "c141b92252fc73939ff16e55001c836164a0418f";
-      sha256 = "1dxzrqr03hs5f1wa3irkdhf0nvqpcswrkpb8gjh8b0ij97jabr3p";
+      rev = "8a8d49510b591e7a06c06b48948913fe835b4080";
+      sha256 = "1wk1khghl1kn8cfiycw0b3lgkiiyfagjhalnppaslr3fgm0grs5w";
     };
     meta.homepage = "https://github.com/Olical/conjure/";
     meta.hydraPlatforms = [ ];
@@ -3142,12 +3142,12 @@ final: prev:
 
   copilot-vim = buildVimPlugin {
     pname = "copilot.vim";
-    version = "2024-10-08";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "github";
       repo = "copilot.vim";
-      rev = "87038123804796ca7af20d1b71c3428d858a9124";
-      sha256 = "1532h9694na7mx2lxmg0cx683df0x7w83vrrvd1gn5hwv96bhvpp";
+      rev = "cd7f01009fb7b30e22840cadc4faad88b05c6eef";
+      sha256 = "1jzq16ky63dmawmyqg6y0sara1x5sv0zff9w5g40gagrqgwh36qc";
     };
     meta.homepage = "https://github.com/github/copilot.vim/";
     meta.hydraPlatforms = [ ];
@@ -3207,12 +3207,12 @@ final: prev:
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "2025-02-05";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "9e77f1f6196c4d4c17160aae82e18ae3f4916ce6";
-      sha256 = "1bkfwk7ab66wpkaiajgwghc5g851s1gbmwxwx6gzmxy6khc47vw6";
+      rev = "c53ca04de47c5b61f4d2f1f51fc981ad9f5bd408";
+      sha256 = "0s2rdss6z06aa3prs1wb86v0m4db1fnd884drwb6gd0qp8n1az6z";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.hydraPlatforms = [ ];
@@ -3220,12 +3220,12 @@ final: prev:
 
   cornelis = buildVimPlugin {
     pname = "cornelis";
-    version = "2025-01-15";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "agda";
       repo = "cornelis";
-      rev = "fd61ff3d1849eaff5391a08447ccff7f5929443a";
-      sha256 = "0s5brh4mgpzd3qb93p5611483gwkxig2mrqz17zgz0hbzr6dnbqa";
+      rev = "dca4bda97d6718e76af3f203d688fe6b4a2e9927";
+      sha256 = "11i03s21c2rsqwzlchsv1f7ci00zzz8gfy52ly4m9kjd8da0apwr";
     };
     meta.homepage = "https://github.com/agda/cornelis/";
     meta.hydraPlatforms = [ ];
@@ -3259,12 +3259,12 @@ final: prev:
 
   crates-nvim = buildVimPlugin {
     pname = "crates.nvim";
-    version = "2025-02-20";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "saecki";
       repo = "crates.nvim";
-      rev = "1803c8b5516610ba7cdb759a4472a78414ee6cd4";
-      sha256 = "0bqcdsbhs1ab51nmqd3cx7p6nlpmrjj0a53hax9scpqzr23nvr66";
+      rev = "6bf1b4ceb62f205c903590ccc62061aafc17024a";
+      sha256 = "1qhxgn865wmf7jf0aw502lq94piigvaqc4z2h7ix8b6jlvnv6fwa";
     };
     meta.homepage = "https://github.com/saecki/crates.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3285,12 +3285,12 @@ final: prev:
 
   csharpls-extended-lsp-nvim = buildVimPlugin {
     pname = "csharpls-extended-lsp.nvim";
-    version = "2025-02-05";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "Decodetalkers";
       repo = "csharpls-extended-lsp.nvim";
-      rev = "7768c15fe901fd58bfd557034a3cad191a820cfb";
-      sha256 = "0s2jpc22c6s9nnp47kia01bv95xipyn08d0s0pax11fddv2b951f";
+      rev = "50d7a1dc539d9e0f28106fc238b7bc108cb8af16";
+      sha256 = "0wv8186wpydb38bgfn16iix3b1c9xmgim9i6gz6dyy37agr9byk8";
     };
     meta.homepage = "https://github.com/Decodetalkers/csharpls-extended-lsp.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3311,12 +3311,12 @@ final: prev:
 
   csv-vim = buildVimPlugin {
     pname = "csv.vim";
-    version = "2024-12-15";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "chrisbra";
       repo = "csv.vim";
-      rev = "44aeb7e26e8b42f7c14c328f16ac4744ae53b22c";
-      sha256 = "0caqlm4fwv1ggdwzwjqmlf7s3j20zxk1avgkh4hdpgjmf3sj7dqj";
+      rev = "b8eb7f67babce96168e7f6b93b2ba8328b72a390";
+      sha256 = "1ia1a1q0s7ayvlxfpy03k86a3f14c7vdzavl1b2v98fb86b1vs26";
     };
     meta.homepage = "https://github.com/chrisbra/csv.vim/";
     meta.hydraPlatforms = [ ];
@@ -3324,12 +3324,12 @@ final: prev:
 
   csvview-nvim = buildVimPlugin {
     pname = "csvview.nvim";
-    version = "2025-02-10";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "hat0uma";
       repo = "csvview.nvim";
-      rev = "9f9aa7e7a9f977de9cf056b2d1878edd5474be7e";
-      sha256 = "0pwbicp4jq5wzb87ljbzvnzgacsszy9ms7wsgiav9nph5ayg4h51";
+      rev = "ed446a55b4ff9297d9b94a955db3a2eca6cdb2b2";
+      sha256 = "075qxyny89xi5awcd5blp2s8qjlafmnhw7d3vifj05g8yl76zya5";
     };
     meta.homepage = "https://github.com/hat0uma/csvview.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3402,12 +3402,12 @@ final: prev:
 
   cyberdream-nvim = buildVimPlugin {
     pname = "cyberdream.nvim";
-    version = "2025-02-07";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "scottmckendry";
       repo = "cyberdream.nvim";
-      rev = "fb103ac42223db3eb1bfbe46553a620fd647eb95";
-      sha256 = "02c8gardvpb57qjcn45la6i145z3746z0nhahll1y8rrbng7q1rm";
+      rev = "b02c977aaf0283a0ec7a0184e6a459366325c93b";
+      sha256 = "14rnp66smhmc3zx2wvph2sayivmq7zdj0bi5rkk379ancj6nkvc5";
     };
     meta.homepage = "https://github.com/scottmckendry/cyberdream.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3545,12 +3545,12 @@ final: prev:
 
   ddc-ui-native = buildVimPlugin {
     pname = "ddc-ui-native";
-    version = "2025-01-09";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "ddc-ui-native";
-      rev = "44683253192c1025b3c1e0f26c83b0a5283c6c6c";
-      sha256 = "12m557lv6fkai607bh2wk6czmpy3cjizm5vypakay7nrnvqlmv82";
+      rev = "5f82917e69023d41eb8a77dd80e72836785b8a6f";
+      sha256 = "164vwnlg80cwnbika7iikqaxk08d5c8q56izgc4svbhnrzrrcvxx";
     };
     meta.homepage = "https://github.com/Shougo/ddc-ui-native/";
     meta.hydraPlatforms = [ ];
@@ -3571,12 +3571,12 @@ final: prev:
 
   ddc-vim = buildVimPlugin {
     pname = "ddc.vim";
-    version = "2025-02-05";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "ddc.vim";
-      rev = "d76b7a60578c2a4d5258cbdc5548636f037204be";
-      sha256 = "07vln37a0kjl27l7vfz6kpy4173pbpwrpp3r5qqkq9x51pzlp3qa";
+      rev = "a14a8587dc261da304ba1bf3f62c5a6a1d832ed2";
+      sha256 = "1jzfikiz7m5w25rvbyij2icrc02ppsya96vb3ing8r8cbvggszkq";
     };
     meta.homepage = "https://github.com/Shougo/ddc.vim/";
     meta.hydraPlatforms = [ ];
@@ -4106,12 +4106,12 @@ final: prev:
 
   doom-one-nvim = buildVimPlugin {
     pname = "doom-one.nvim";
-    version = "2024-09-24";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "NTBBloodbath";
       repo = "doom-one.nvim";
-      rev = "2d15798d1eccdaf12c2cb7dda571c5b0ae65a257";
-      sha256 = "1p6cn0m47l367i0qv94rgcx66y0p7sf7nnzk80qdasvyqij5rjg1";
+      rev = "2d910b0c10efb2417871157b42875832a4c626f5";
+      sha256 = "08j9g22aqxy7pg96k8rqx9g0zhaswiyq3qq1jspalvsjghwgp0rb";
     };
     meta.homepage = "https://github.com/NTBBloodbath/doom-one.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4132,12 +4132,12 @@ final: prev:
 
   dracula-nvim = buildVimPlugin {
     pname = "dracula.nvim";
-    version = "2024-12-19";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "Mofiqul";
       repo = "dracula.nvim";
-      rev = "515acae4fd294fcefa5b15237a333c2606e958d1";
-      sha256 = "1sr09v6q07q111pbcm8nc12mvgzb5f5n7bg8frrwb6dpspj4h97n";
+      rev = "96c9d19ce81b26053055ad6f688277d655b3f7d2";
+      sha256 = "0w8r0h9sk3gspahiv203wxj744cry70sra2gf230x2pfrysp09g0";
     };
     meta.homepage = "https://github.com/Mofiqul/dracula.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4171,12 +4171,12 @@ final: prev:
 
   dropbar-nvim = buildVimPlugin {
     pname = "dropbar.nvim";
-    version = "2025-02-14";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "Bekaboo";
       repo = "dropbar.nvim";
-      rev = "054665b1f0f3c72beeee60ba044d92694bc3278f";
-      sha256 = "1yypkqwj0wnf6iy8awy1fm5kbyxigy8rr5v19f0620fb9ngydjhv";
+      rev = "807ddc72457907a4d7e385cec0aa25648ee60a58";
+      sha256 = "1lsi9d39202xai9fgn2wwga5pd83sjnh5rrvig77z5r7wqp2baq3";
     };
     meta.homepage = "https://github.com/Bekaboo/dropbar.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4197,12 +4197,12 @@ final: prev:
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "2025-02-10";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "a94929c7e2789c23bbb0dc5886b599afab85f950";
-      sha256 = "1hi4qp98dkavfa232b9c2jf0q1q9bcwgc3hkvc9dqdlkkqnns3m7";
+      rev = "3ef5d5a2043a85ec5e3d9ab1d6945de90f825e38";
+      sha256 = "1d8si6lihn7jkbqv96g0v1ml27b6cg84xhvn2g0k3ij9k8n55vvb";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4223,12 +4223,12 @@ final: prev:
 
   edge = buildVimPlugin {
     pname = "edge";
-    version = "2025-02-08";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "edge";
-      rev = "8dc187c5bbfd0127eb0ebc3b4f0968bba6716264";
-      sha256 = "0561d42p653g77grh6da83rch1j03g2hdsm7calz43rcb576dz7m";
+      rev = "04b2e25fa08b81e071ad512bdec6e5af114b01b3";
+      sha256 = "0mz0k0fx27dvnyim22fr48slqdqpzcaxcljfysx07b5ladn0jhzz";
     };
     meta.homepage = "https://github.com/sainnhe/edge/";
     meta.hydraPlatforms = [ ];
@@ -4238,12 +4238,12 @@ final: prev:
     pname = "edgedb-vim";
     version = "2023-05-26";
     src = fetchFromGitHub {
-      owner = "edgedb";
+      owner = "geldata";
       repo = "edgedb-vim";
       rev = "7f2516bec3a5ad137347fb703d0b2c88f1478f5b";
       sha256 = "1hza70b8acivg7hl7gr3r6cg575yh9r21qp74x2f26g88z8vyzna";
     };
-    meta.homepage = "https://github.com/edgedb/edgedb-vim/";
+    meta.homepage = "https://github.com/geldata/edgedb-vim/";
     meta.hydraPlatforms = [ ];
   };
 
@@ -4289,12 +4289,12 @@ final: prev:
 
   efmls-configs-nvim = buildVimPlugin {
     pname = "efmls-configs-nvim";
-    version = "2025-02-09";
+    version = "2025-02-16";
     src = fetchFromGitHub {
       owner = "creativenull";
       repo = "efmls-configs-nvim";
-      rev = "1fd166a0932dea1fe0580822ad9331f38abf5ba7";
-      sha256 = "0hwld460wx74yw26xyllnwbgmkz7hxnrxa1p66ihw6bj0jgcfgk8";
+      rev = "f769e051831782732b392da412892cd2eb9c104d";
+      sha256 = "0jm6qld1zr1s6ndb0800hzq6ddrnhg9s6dbci62smzqancpgb3k3";
     };
     meta.homepage = "https://github.com/creativenull/efmls-configs-nvim/";
     meta.hydraPlatforms = [ ];
@@ -4407,12 +4407,12 @@ final: prev:
 
   everforest = buildVimPlugin {
     pname = "everforest";
-    version = "2025-02-08";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "everforest";
-      rev = "c3b375b5fb2a07c3b75f24fefb8a7031015d8231";
-      sha256 = "0n7i4060qj86279lyvndyf5pzzx93w82bwjww2f2lv4ndsfpxzfv";
+      rev = "29d1f4f8b63dc91db277e977068f912939c8cae8";
+      sha256 = "1p946h4zq7qvkkb3y74bh3r4hbx4qykg4zzn088hvkki4ln7xaac";
     };
     meta.homepage = "https://github.com/sainnhe/everforest/";
     meta.hydraPlatforms = [ ];
@@ -4550,12 +4550,12 @@ final: prev:
 
   ferret = buildVimPlugin {
     pname = "ferret";
-    version = "2024-12-09";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "wincent";
       repo = "ferret";
-      rev = "b865a2ede6379e3a32924c3b986481e2ec5cd7bc";
-      sha256 = "07vw05h1jpz2w6z8vgk5ii98xl7r2mwiydabdypk0hbccs4w8hm3";
+      rev = "80a1c6f2f6e18952fa6eb85000446650216987fd";
+      sha256 = "0f1bjxn3vlyq8g7fhycdz7k7hxqrwbi89q8kfsfqk63gylahzmgd";
     };
     meta.homepage = "https://github.com/wincent/ferret/";
     meta.hydraPlatforms = [ ];
@@ -4707,12 +4707,12 @@ final: prev:
 
   flutter-tools-nvim = buildVimPlugin {
     pname = "flutter-tools.nvim";
-    version = "2025-02-12";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "nvim-flutter";
       repo = "flutter-tools.nvim";
-      rev = "b2ec4e0e1cc8df188c9ae9d4a0332acb020508dd";
-      sha256 = "0s98pbs5l88frvmsb8rns0w6sa4qmjdmmf9hiwsqwa28r1y63j04";
+      rev = "d135e1d02f6a3a8808efc2b58950ab1fdd49d000";
+      sha256 = "06hiiwzb00lc7qalq74lyydks8v007fnsbpkgpkfm7zki0dg22m7";
     };
     meta.homepage = "https://github.com/nvim-flutter/flutter-tools.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4929,12 +4929,12 @@ final: prev:
 
   fzf-vim = buildVimPlugin {
     pname = "fzf.vim";
-    version = "2025-02-02";
+    version = "2025-02-22";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "fzf.vim";
-      rev = "6cda389bdea953c9c66a3cfe57e40463ffd61ae9";
-      sha256 = "0w53ipgrp2l07fcj5qb7z71nf154z77gvkn74pn1350308c837sb";
+      rev = "f06bd1e69b7e5c77dbdef40ca8d31292fc926d3c";
+      sha256 = "0cpqq2xs757nxw6q754zinag44x8qhkjdx3pzlgz0s96yyppfi6l";
     };
     meta.homepage = "https://github.com/junegunn/fzf.vim/";
     meta.hydraPlatforms = [ ];
@@ -5150,12 +5150,12 @@ final: prev:
 
   glance-nvim = buildVimPlugin {
     pname = "glance.nvim";
-    version = "2025-01-05";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "DNLHC";
       repo = "glance.nvim";
-      rev = "1a08824835d7582457b67acbe23ca33487912a5e";
-      sha256 = "1bqdi1mk35ycl1gzg53iah0fhj9pcys6njgrvacz6256spysl1a8";
+      rev = "cb19b86349cbe634eec0ea768b9a27fdd6d24f34";
+      sha256 = "1bi0lf33wjxack0b0frjlsvr2icn0605sz3hrla62s126qld6g1w";
     };
     meta.homepage = "https://github.com/DNLHC/glance.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5189,12 +5189,12 @@ final: prev:
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "2025-02-15";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "d37c188ad9e38050ea84cb6f726edceb9a203f6b";
-      sha256 = "172wz2q6ha7j98d0axgaf3spwmbqq7g3kcjj9arsfizx4k6va5fw";
+      rev = "6ad080424f4b96a584cf591721e8e13c102cce4e";
+      sha256 = "1z1lln8nv0xh9jprx01hx5k2i7nwndwj9dj7ak2yd05v8v2s7yf9";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5241,12 +5241,12 @@ final: prev:
 
   goto-preview = buildVimPlugin {
     pname = "goto-preview";
-    version = "2024-12-06";
+    version = "2025-02-16";
     src = fetchFromGitHub {
       owner = "rmagatti";
       repo = "goto-preview";
-      rev = "4972fcd01c568c2ae981f3f48182e7832ed544ec";
-      sha256 = "02q1dnks271mp3jxahdb1hri2pabr55qmdjzqh1585rwdwybx6sp";
+      rev = "4751e70a6ebce4fb78327b097cb8fdff55f38f3a";
+      sha256 = "0ph7hcl1343gs9pch78j3843rgp8pab69yxbfav0nlcc7kxbqz4q";
     };
     meta.homepage = "https://github.com/rmagatti/goto-preview/";
     meta.hydraPlatforms = [ ];
@@ -5319,12 +5319,12 @@ final: prev:
 
   grug-far-nvim = buildVimPlugin {
     pname = "grug-far.nvim";
-    version = "2025-02-01";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "MagicDuck";
       repo = "grug-far.nvim";
-      rev = "3a8690461afac34c0e5bacb0f7b4bc3066aab665";
-      sha256 = "14cykf35ryg9c4nfvd4hl57xsprsvmw87gph31k42q4cf6z0fm6l";
+      rev = "309ecac6e6240d37c0be3c567d9f7cc95f63d255";
+      sha256 = "139zq2pn7d3v8xr2lvn3v1g05jla77bx6ryrby2vh0chxhh85ljr";
     };
     meta.homepage = "https://github.com/MagicDuck/grug-far.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5384,12 +5384,12 @@ final: prev:
 
   gruvbox-material = buildVimPlugin {
     pname = "gruvbox-material";
-    version = "2025-02-08";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "gruvbox-material";
-      rev = "1aa1842d80a8845842b9340df2d93683d667247b";
-      sha256 = "0gsjm46q5fc178g6fjixvhfcznarlgwsa4hm8r9fiky19z8z8jnw";
+      rev = "146f40fd42cbef30fed69b4ef51329aeeaceb909";
+      sha256 = "0bgxfflssqhmlq9v613xw017niyram12vnshd3znlgbsblxa5frx";
     };
     meta.homepage = "https://github.com/sainnhe/gruvbox-material/";
     meta.hydraPlatforms = [ ];
@@ -5423,12 +5423,12 @@ final: prev:
 
   guard-collection = buildVimPlugin {
     pname = "guard-collection";
-    version = "2024-12-10";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "guard-collection";
-      rev = "5bfccbcebec042512a44fc1371927472254fa148";
-      sha256 = "0z00jx4yafk57dp3m5hx63bsk1350gdfhzfi4d3m6i243fmnjrf9";
+      rev = "83d6842325a7114db0e8182043a6b81ccad268c9";
+      sha256 = "094xskm7nvwy17xy5m5whma6b35h36rn32n34dkmb4d0lfknhczv";
     };
     meta.homepage = "https://github.com/nvimdev/guard-collection/";
     meta.hydraPlatforms = [ ];
@@ -5436,12 +5436,12 @@ final: prev:
 
   guard-nvim = buildVimPlugin {
     pname = "guard.nvim";
-    version = "2025-01-19";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "guard.nvim";
-      rev = "6c7f7b5e5b2abfa48d1cc28289d780a879f8df21";
-      sha256 = "1l3gg6wy8v72cylsmn9vd5ybw6gsbnx3rbyjq902rw5wc2iki77z";
+      rev = "db5bbcd9025a59c655bf7c9301fdf921b1530453";
+      sha256 = "0rq2sp9c74gi653q6gc5mdzl4vnfazdyhykgi1hsimp8ncjsy7lb";
     };
     meta.homepage = "https://github.com/nvimdev/guard.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5515,12 +5515,12 @@ final: prev:
 
   hardtime-nvim = buildVimPlugin {
     pname = "hardtime.nvim";
-    version = "2025-02-13";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "m4xshen";
       repo = "hardtime.nvim";
-      rev = "c6a8ff9fe8fb231ba12eca7ed88b8daaf0ba5420";
-      sha256 = "0vwgw1m1krdr8b310ffg80mshjg0gxskmi47p3j6hy92dlx74gbr";
+      rev = "48689c55f1204427206afc4ea1b9461a587d4558";
+      sha256 = "0bgd7d5336kc9sz19x6wdq9kvcfc1i0sdiy84r4phckl6s6mg6i2";
     };
     meta.homepage = "https://github.com/m4xshen/hardtime.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5645,12 +5645,12 @@ final: prev:
 
   helpview-nvim = buildVimPlugin {
     pname = "helpview.nvim";
-    version = "2025-02-07";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "OXY2DEV";
       repo = "helpview.nvim";
-      rev = "30d3104fc44ea0dc50ccc4a68e7e65e70c34a2a4";
-      sha256 = "0nrgrj4rxr7djkikkv8g3icminmzh3zfmmpdwbv7hmv43d4dzcxy";
+      rev = "2bc021a2cf1e6ce103f95ceffc172cfefbbf9cfc";
+      sha256 = "0z73gk3mp9fv20wcyqwcfw7dw0x5zc3bzy0cnfplaimszwp1xv1j";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/OXY2DEV/helpview.nvim/";
@@ -5776,12 +5776,12 @@ final: prev:
 
   hop-nvim = buildVimPlugin {
     pname = "hop.nvim";
-    version = "2024-12-05";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "smoka7";
       repo = "hop.nvim";
-      rev = "efe58182f71fbe592f82fb211ab026f2819e855d";
-      sha256 = "1s22i0x84rbkpmac87jjchbyf0mywhmhk7fnyis7xi9jpbfhga42";
+      rev = "9c6a1dd9afb53a112b128877ccd583a1faa0b8b6";
+      sha256 = "0xzxl1mkdp1zyg9m97h2mhvb98fwwd21h5ki7jlhkb8cl294lx40";
     };
     meta.homepage = "https://github.com/smoka7/hop.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5789,12 +5789,12 @@ final: prev:
 
   hotpot-nvim = buildVimPlugin {
     pname = "hotpot.nvim";
-    version = "2024-09-19";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "rktjmp";
       repo = "hotpot.nvim";
-      rev = "8ffe314cc7d762983dc3690d8dab30342483548a";
-      sha256 = "1azkh04zs6g6n0fpxb6qydk45iqllkngvxn2xkyxbjyk3zb5jls0";
+      rev = "c6026bedbc593ce5c00399ccfb1cf964180f529b";
+      sha256 = "09rw3d5hjni0ma87llww02hcxmfrm2bciskpn89va9jgwjpwzkbc";
     };
     meta.homepage = "https://github.com/rktjmp/hotpot.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5919,12 +5919,12 @@ final: prev:
 
   img-clip-nvim = buildVimPlugin {
     pname = "img-clip.nvim";
-    version = "2025-01-30";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "HakonHarnes";
       repo = "img-clip.nvim";
-      rev = "5ded6f468d633ccfb315905fe8901d6c95ae8f29";
-      sha256 = "1vy24pw0llyfr7qmksal4bxwd1mzl66j4372gz97z1wjkvgnnbzr";
+      rev = "11f068e3deea5643330146bdda2e852779dcd19c";
+      sha256 = "1wa9q3ancvn07kldvi9hs82v4znbixkr2xica5yg6rjmfrrkm2pm";
     };
     meta.homepage = "https://github.com/HakonHarnes/img-clip.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6299,12 +6299,12 @@ final: prev:
 
   kanagawa-nvim = buildVimPlugin {
     pname = "kanagawa.nvim";
-    version = "2025-02-14";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "rebelot";
       repo = "kanagawa.nvim";
-      rev = "2de175482f215c69a1d12ab10a8bf2a7a2e44ff2";
-      sha256 = "14jfly9bggmahqrhcxbl8r7fpyhfbccb5ssc2yv0y26wli7bkrz5";
+      rev = "cfd67b0e1eeaa04302b8c7eb072253d24bf22d84";
+      sha256 = "1qhmqn41vr496flcrji20wq6kjgsbxpzdwi8v34kd95v7b11h2d1";
     };
     meta.homepage = "https://github.com/rebelot/kanagawa.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6390,12 +6390,12 @@ final: prev:
 
   kulala-nvim = buildVimPlugin {
     pname = "kulala.nvim";
-    version = "2025-02-15";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "mistweaverco";
       repo = "kulala.nvim";
-      rev = "d9be590a8770853c916523c1ab6b9dd677c1df10";
-      sha256 = "1r36n7lcxwvilcfv6gdf8y1zckd76w3jmhkmzxl09agqmh825zpd";
+      rev = "13521c0ff302cbd2e5258c5d079b867ea96bc432";
+      sha256 = "1kk9jvqd04sy1sqj66rjhn36qs7y33qdyjg7sab50aqq5pwr5a4p";
     };
     meta.homepage = "https://github.com/mistweaverco/kulala.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6455,12 +6455,12 @@ final: prev:
 
   lazy-lsp-nvim = buildVimPlugin {
     pname = "lazy-lsp.nvim";
-    version = "2024-12-06";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "dundalek";
       repo = "lazy-lsp.nvim";
-      rev = "91146e303717f55561c281d541e32f75de931a0d";
-      sha256 = "08x6n8nh7frcqzqfg7725zix1wjrv31x59xzapkmbjr6wwj4g65k";
+      rev = "9b7c6f4b9e8c42cde90907cf6f54d3b87416a6ea";
+      sha256 = "1gg6c572r9sjm6fll2f2vzxjzmn7hfh96f0qv6vh0ynj5756igc8";
     };
     meta.homepage = "https://github.com/dundalek/lazy-lsp.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6468,12 +6468,12 @@ final: prev:
 
   lazy-nvim = buildVimPlugin {
     pname = "lazy.nvim";
-    version = "2025-02-15";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lazy.nvim";
-      rev = "ac21a639c7ecfc8b822dcc9455deceea3778f839";
-      sha256 = "0hf0lnbfh4mzbra8d44psc6d01v63f37w64ysg5d48cyn71pvxr5";
+      rev = "6c3bda4aca61a13a9c63f1c1d1b16b9d3be90d7a";
+      sha256 = "0nz6w4h863g3vq90q3bgcmrk1yz88gjqmmbacwx3hxyks13hy3wx";
     };
     meta.homepage = "https://github.com/folke/lazy.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6481,12 +6481,12 @@ final: prev:
 
   lazydev-nvim = buildVimPlugin {
     pname = "lazydev.nvim";
-    version = "2025-01-23";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lazydev.nvim";
-      rev = "a1b78b2ac6f978c72e76ea90ae92a94edf380cfc";
-      sha256 = "1ch75kwgyzpplvlp04h6aa4yymkjcwsfkwgzwicnqpsxylsw6z9r";
+      rev = "2367a6c0a01eb9edb0464731cc0fb61ed9ab9d2c";
+      sha256 = "1v4m18j270rfbjrcn99fkbiwhlmmr9bm9lcbagp533kx4n57731f";
     };
     meta.homepage = "https://github.com/folke/lazydev.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6494,12 +6494,12 @@ final: prev:
 
   lazygit-nvim = buildVimPlugin {
     pname = "lazygit.nvim";
-    version = "2025-02-03";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "kdheepak";
       repo = "lazygit.nvim";
-      rev = "adc37c5a6d7d6e8d0a039f08f3c7837971a1c77a";
-      sha256 = "0xaf4mrqmq9486ibmwq5jf0aakyblhaviv6w1a8fkyvay99p853k";
+      rev = "b9eae3badab982e71abab96d3ee1d258f0c07961";
+      sha256 = "05vv6np9vva8hz5hq3la4myvhvv7fmm1ijy3p15z1n1c5n37yz9h";
     };
     meta.homepage = "https://github.com/kdheepak/lazygit.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6507,12 +6507,12 @@ final: prev:
 
   lean-nvim = buildVimPlugin {
     pname = "lean.nvim";
-    version = "2025-02-13";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "Julian";
       repo = "lean.nvim";
-      rev = "013f202503a347c90630a1fc42ac827b4cb7bc4a";
-      sha256 = "1g23rhwi9qm4815q0g3xfrlmv35nqnv8fy2q0k3685qsvwbqkmld";
+      rev = "d2e2e041935ab6ab6259353fa72a0ec186d0ee69";
+      sha256 = "18s78djn7l43aaa5si1vdsxkbk43rsfdll0blxf0zhbzn5vfkk5j";
     };
     meta.homepage = "https://github.com/Julian/lean.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6572,12 +6572,12 @@ final: prev:
 
   legendary-nvim = buildVimPlugin {
     pname = "legendary.nvim";
-    version = "2025-02-14";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "mrjones2014";
       repo = "legendary.nvim";
-      rev = "2f4f90e07b6696a3d3021141f12fd8d1c60c00a2";
-      sha256 = "0f9nmdwq25a68zr5qs7qa63nh9y6bjaxrz0lkn7m1dk5qbf7sgpz";
+      rev = "e46f01cf32a75e3d3d67512b5526482c922079a0";
+      sha256 = "0rpzy80gisndl05z8g8x6dlvm4imidz7i32n7alfnb05kkjq3ryb";
     };
     meta.homepage = "https://github.com/mrjones2014/legendary.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6871,12 +6871,12 @@ final: prev:
 
   llama-vim = buildVimPlugin {
     pname = "llama.vim";
-    version = "2025-02-13";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "ggml-org";
       repo = "llama.vim";
-      rev = "72c2ee2b52d7c9dab8153c7a776d5d0b299f5f6b";
-      sha256 = "0nnwvjvjxirdrx9mlghpas70bpc3hkz8aa8sp4vrsjs2hr9whi75";
+      rev = "8911be76d2313310f86acaa7957da5f11875c4f9";
+      sha256 = "1vrlyx375yma1d30gq4p42cjjardv8574x50lggzwfxq65fvwjq4";
     };
     meta.homepage = "https://github.com/ggml-org/llama.vim/";
     meta.hydraPlatforms = [ ];
@@ -7001,12 +7001,12 @@ final: prev:
 
   lsp_signature-nvim = buildVimPlugin {
     pname = "lsp_signature.nvim";
-    version = "2025-01-10";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "lsp_signature.nvim";
-      rev = "5b64964ed02098c85613ee3d20f96bed1dfb64cc";
-      sha256 = "0jd7n21d5pcxahif76cjvp96gq7iq3nq18gzc4ww5lp53w2izbiz";
+      rev = "02a2784275e05fba89395e1d5e147d7a2b4877d2";
+      sha256 = "088hq6n76mlqcwp0rcp76hns1sziwmakp1mvkrd3awx1hjd32mxv";
     };
     meta.homepage = "https://github.com/ray-x/lsp_signature.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7027,12 +7027,12 @@ final: prev:
 
   lspecho-nvim = buildVimPlugin {
     pname = "lspecho.nvim";
-    version = "2025-02-04";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "deathbeam";
       repo = "lspecho.nvim";
-      rev = "7628140b021cc2512e75c8f371fc9f07e6158d78";
-      sha256 = "0fcm7j5ic77sxr0ahmq743ag2q641lsljiv8xghahjlkhxcral44";
+      rev = "19bea4e33e24d67cb9bdb3509e760005a11c8389";
+      sha256 = "0fy8jq27wc2d9crkb7n25xvm7rhiny7iwvg112r9zkfgkcj4afj1";
     };
     meta.homepage = "https://github.com/deathbeam/lspecho.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7053,12 +7053,12 @@ final: prev:
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "2025-01-28";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "da8a66c53241876bba140980469876db3a183604";
-      sha256 = "0rlkrmmlz64baypi4cbrymij5migr9if5qfsp4xjjgc95czsp5rb";
+      rev = "6063935cf68de9aa6dd79f8e1caf5df0a9385de3";
+      sha256 = "1pqasjg2f2yd3ci8hyxfqqs7xnkmwdc411dlm6qg1agiv1h8v205";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7235,12 +7235,12 @@ final: prev:
 
   markview-nvim = buildVimPlugin {
     pname = "markview.nvim";
-    version = "2025-02-14";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "OXY2DEV";
       repo = "markview.nvim";
-      rev = "f1e2a57388b61fff8e9d7519ce05cee27a59a57e";
-      sha256 = "0kbxcn6m02hn9r4419c9s061ii0xjali31i6jm4mdsxvxdx493s9";
+      rev = "386a98e88e021a79df7f0494d8eb4145a78f59ae";
+      sha256 = "1pfzmwrx6q1avh8w3pydf9ppzc1apkd19272bn8cg47dysrc1xqz";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/OXY2DEV/markview.nvim/";
@@ -7249,12 +7249,12 @@ final: prev:
 
   mason-lspconfig-nvim = buildVimPlugin {
     pname = "mason-lspconfig.nvim";
-    version = "2025-02-14";
+    version = "2025-02-15";
     src = fetchFromGitHub {
       owner = "williamboman";
       repo = "mason-lspconfig.nvim";
-      rev = "a8e6efcf623b86bae6d2223eede7c43883329f80";
-      sha256 = "05yc5iz2a2w13yzc61q87v3kb0vnsx0539j7k0mp3sxhjx0rrl4j";
+      rev = "1a31f824b9cd5bc6f342fc29e9a53b60d74af245";
+      sha256 = "0rjhdyip5flkjn0sd67fn30s82d6173q941s00ch9ngp87fy467r";
     };
     meta.homepage = "https://github.com/williamboman/mason-lspconfig.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7275,12 +7275,12 @@ final: prev:
 
   mason-nvim = buildVimPlugin {
     pname = "mason.nvim";
-    version = "2024-07-16";
+    version = "2025-02-15";
     src = fetchFromGitHub {
       owner = "williamboman";
       repo = "mason.nvim";
-      rev = "e2f7f9044ec30067bc11800a9e266664b88cda22";
-      sha256 = "0rnscicsvlcxcp5i3pzym8wqg0qv664j15b4vnm1rlhbq2bsqjhp";
+      rev = "fc98833b6da5de5a9c5b1446ac541577059555be";
+      sha256 = "1g71cf5azll92ygvlcw7i08f9fyrxc6s9rx57wfpnb9dvv076yg5";
     };
     meta.homepage = "https://github.com/williamboman/mason.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7288,12 +7288,12 @@ final: prev:
 
   mason-nvim-dap-nvim = buildVimPlugin {
     pname = "mason-nvim-dap.nvim";
-    version = "2025-02-08";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "jay-babu";
       repo = "mason-nvim-dap.nvim";
-      rev = "26ea08fd5c7028ea54a3347ac139fc916baf1aa9";
-      sha256 = "1fa9bznsi4h0hi8kka6p506zsxv27x1cp98ghvl7n5wy7625kn11";
+      rev = "09220b99d63d5363f219daa2785242ee5fddba7f";
+      sha256 = "0csay0rb2wyzx233d9ai5v38vwbqcg713rns7ldq1h63bcndsdfg";
     };
     meta.homepage = "https://github.com/jay-babu/mason-nvim-dap.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7301,12 +7301,12 @@ final: prev:
 
   mason-tool-installer-nvim = buildVimPlugin {
     pname = "mason-tool-installer.nvim";
-    version = "2025-01-30";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "WhoIsSethDaniel";
       repo = "mason-tool-installer.nvim";
-      rev = "374c78d3ebb5c53f43ea6bd906b6587b5e899b9e";
-      sha256 = "1wyywx524pd333a0q80w7wficndhk22cd7w1c6nll0hbya9hbw3p";
+      rev = "5639d58a3d11ff7c05c8e31e159bfedae55d7961";
+      sha256 = "049gd6ccijdm1w80r0678h2wv99ij3g3hpyqxlvmrivpd1pg8i99";
     };
     meta.homepage = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7483,12 +7483,12 @@ final: prev:
 
   mini-animate = buildVimPlugin {
     pname = "mini.animate";
-    version = "2025-01-31";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.animate";
-      rev = "05570aaf8ad64fc1aa39ea0d52597da0da19881b";
-      sha256 = "06ala82nwgp3g6nv26g4in0bra9hw0v69m56qml4yvfl2b1mrdqz";
+      rev = "13e170c13030b043aa8ad4311012ec0eaba0d5c7";
+      sha256 = "153hrx7i0kn65lz4yjgkaxkvj0xvqamm3mi6ciq9b0q3c2ngh7rj";
     };
     meta.homepage = "https://github.com/echasnovski/mini.animate/";
     meta.hydraPlatforms = [ ];
@@ -7496,12 +7496,12 @@ final: prev:
 
   mini-base16 = buildVimPlugin {
     pname = "mini.base16";
-    version = "2025-02-11";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.base16";
-      rev = "d64302f57a692a2ff2c9a4556935780133f821f9";
-      sha256 = "1vkhhqb9785ypmp7bzqljxfdjg5gz5jxkxp0wl6iacjvwwf18dq7";
+      rev = "44240f11871c15aba8fc49959ebd27c0b4768a40";
+      sha256 = "0z4vvsm2hc1cab5qqd28x6jzyzh23cdijrrs1hkkkj0nj3si3zkn";
     };
     meta.homepage = "https://github.com/echasnovski/mini.base16/";
     meta.hydraPlatforms = [ ];
@@ -7522,12 +7522,12 @@ final: prev:
 
   mini-bracketed = buildVimPlugin {
     pname = "mini.bracketed";
-    version = "2025-01-31";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.bracketed";
-      rev = "95e1023c1734c805ad3b9da364fc3518e0881c70";
-      sha256 = "0is5mk998v3givmlfq5c09pdww7bm1nmrwm5iijhvjgc2rlxxlc4";
+      rev = "0ec65567ffde0ad4d94d794d55f3b627203b496a";
+      sha256 = "05xg63hw83n99al5sylysbq1xpschlj547s3j484jjs7wsbzzp6c";
     };
     meta.homepage = "https://github.com/echasnovski/mini.bracketed/";
     meta.hydraPlatforms = [ ];
@@ -7548,12 +7548,12 @@ final: prev:
 
   mini-clue = buildVimPlugin {
     pname = "mini.clue";
-    version = "2025-01-31";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.clue";
-      rev = "8fc0676abb993c85434655353c72f1dcb6b46fb7";
-      sha256 = "0nq040bvb25aww7hywjhn7nm82zkazxckz8qfrazwi8f9ml5jq7f";
+      rev = "3ba5f3ff9afbf8c962bf69a483a890e414ba4697";
+      sha256 = "0j9l26kzvsc0p7xssav97r28cnqbr5av6k64nz83n3xx5xlndnp0";
     };
     meta.homepage = "https://github.com/echasnovski/mini.clue/";
     meta.hydraPlatforms = [ ];
@@ -7587,12 +7587,12 @@ final: prev:
 
   mini-completion = buildVimPlugin {
     pname = "mini.completion";
-    version = "2025-02-08";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.completion";
-      rev = "089f581c6bd7bca606a311a013843ad32ee6fa35";
-      sha256 = "0z6a86fwyskq2ba51mfni6zcyajxljsd5a04whgkda64jkcaiz2v";
+      rev = "dd457bfecf68fb67107f8668b46f745a219c045a";
+      sha256 = "1aharapzl1ll2fpyhl88n47ni12p0mndgpgi34jn57k3mhj0pcgy";
     };
     meta.homepage = "https://github.com/echasnovski/mini.completion/";
     meta.hydraPlatforms = [ ];
@@ -7613,12 +7613,12 @@ final: prev:
 
   mini-deps = buildVimPlugin {
     pname = "mini.deps";
-    version = "2025-02-14";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.deps";
-      rev = "92cee41eb5e9f195f132423ea32bd4ae6f0c0ec5";
-      sha256 = "1ppil5xppaza9xm2d5d169vi8159601giy589qvj84j1y8fr8zq2";
+      rev = "8391f6d9abbbeb597168c141ca7ec93b4f0b9fcc";
+      sha256 = "1hj79f0ip3p8vc2bs1bl3xfis5rgqarikxynyr5hcmw5slqvlg80";
     };
     meta.homepage = "https://github.com/echasnovski/mini.deps/";
     meta.hydraPlatforms = [ ];
@@ -7639,12 +7639,12 @@ final: prev:
 
   mini-doc = buildVimPlugin {
     pname = "mini.doc";
-    version = "2025-02-15";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.doc";
-      rev = "28d1d8172a463460131c3ae929498abe78937382";
-      sha256 = "0cbfhjzpxjjs49nb1slr4zmcg49sqwkfs6dmdy7ianm09x479clw";
+      rev = "466c340917b76d16a79fcbb2545c397fc49b110e";
+      sha256 = "16aglk95hw9wbgz4vzpv3bf3hqzqa2qrrzsxqjva2smg9f59c7rl";
     };
     meta.homepage = "https://github.com/echasnovski/mini.doc/";
     meta.hydraPlatforms = [ ];
@@ -7665,12 +7665,12 @@ final: prev:
 
   mini-files = buildVimPlugin {
     pname = "mini.files";
-    version = "2025-01-31";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.files";
-      rev = "0db8f49088bcefff23c5cb8498a6c94e46a45a8e";
-      sha256 = "02almpfv1f43nra0r910sayhgah4p0xa4648fyxrfrzyhk70f8i5";
+      rev = "3f148da1d0078794c5e4d2a02df6d9831f6e532f";
+      sha256 = "0ycqf5c353ybqjv38aznlrhndn0v28crmp80nkpwlp50akykfasw";
     };
     meta.homepage = "https://github.com/echasnovski/mini.files/";
     meta.hydraPlatforms = [ ];
@@ -7717,12 +7717,12 @@ final: prev:
 
   mini-hues = buildVimPlugin {
     pname = "mini.hues";
-    version = "2025-02-11";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.hues";
-      rev = "6b039a95f8fbc002ea79086b8617a1022a5aea5b";
-      sha256 = "1cyk4abrkd6y5hkkh05cywvhg8116aiv7p8yihfcjwgrcjwkwsan";
+      rev = "7a88e67dfb953820718106d8fc83d0f97c4d9173";
+      sha256 = "1kgjkx9bqycmm077i4jk0fnyl47fkmmd2vv0qf6lqsnnliivqxqw";
     };
     meta.homepage = "https://github.com/echasnovski/mini.hues/";
     meta.hydraPlatforms = [ ];
@@ -7795,12 +7795,12 @@ final: prev:
 
   mini-misc = buildVimPlugin {
     pname = "mini.misc";
-    version = "2025-01-31";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.misc";
-      rev = "5e0cf5fad860200f2ec702ab6c99d1128c87c2ae";
-      sha256 = "1jdannrafrg8cyb7w4z5533l64w8d8y098kval4s0jvjqb63zls2";
+      rev = "bfd8ee265d9cb1f9fcba7a8ae0899fbf84e33d5e";
+      sha256 = "1fd3ah7gsm8zyagl3mk09aqrj8s2m0gxrx225nwbvb8i2pi0g1c1";
     };
     meta.homepage = "https://github.com/echasnovski/mini.misc/";
     meta.hydraPlatforms = [ ];
@@ -7821,12 +7821,12 @@ final: prev:
 
   mini-notify = buildVimPlugin {
     pname = "mini.notify";
-    version = "2025-01-31";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.notify";
-      rev = "70b52699306e67bdacbd9d718148d40f8ac6df20";
-      sha256 = "1sagprr53yy5lz0ribx0c91m2q9ghv6xv105sr3jvymvkrlsav5l";
+      rev = "ed6993f3e1078663050dec73f80f25ea6dd38dab";
+      sha256 = "1vq06xjmzv7zp1b4rqqvby6z00j6n3cc9xw58xhz82ipggg9v0rx";
     };
     meta.homepage = "https://github.com/echasnovski/mini.notify/";
     meta.hydraPlatforms = [ ];
@@ -7834,12 +7834,12 @@ final: prev:
 
   mini-nvim = buildVimPlugin {
     pname = "mini.nvim";
-    version = "2025-02-15";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.nvim";
-      rev = "4dd209e4f03bacd46d6d87408b2529a8823112fb";
-      sha256 = "01nz5n9hmg7kfdm7ydsn4d31yppijqwfjbkwypayy12jhvm20ix9";
+      rev = "3a354c754656538ad76d1add93ca21e75b7f3181";
+      sha256 = "0h7apm2snx5j4jbmlwwk3qw0n1ng1nxcwdgc4i7fawz0a2jg8c5i";
     };
     meta.homepage = "https://github.com/echasnovski/mini.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7873,12 +7873,12 @@ final: prev:
 
   mini-pick = buildVimPlugin {
     pname = "mini.pick";
-    version = "2025-02-04";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.pick";
-      rev = "93a9975d94b39b287183f95191431db13ae82c44";
-      sha256 = "035s80xzf5z4k15sj2whwj6x0ap34rl5qxh6d5dqanq6rqd4zpsc";
+      rev = "f9ca3bbe3dfd3162a21691e0037a3bc484b9e8fe";
+      sha256 = "19w49bda0jr5fq9qznx3yjfvjfba5a5msxj5kpm3cccqs0pri8wj";
     };
     meta.homepage = "https://github.com/echasnovski/mini.pick/";
     meta.hydraPlatforms = [ ];
@@ -7899,12 +7899,12 @@ final: prev:
 
   mini-snippets = buildVimPlugin {
     pname = "mini.snippets";
-    version = "2025-02-13";
+    version = "2025-02-22";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.snippets";
-      rev = "c9fc2dac03fa86e976b95b62724145d7cf4d9721";
-      sha256 = "0849mvjsy6ycv8a2ipy4v51dwq705l4cbpa1pgy6lkgyzawgnafq";
+      rev = "04e1c0f8538a4ee0ddc054e30e92a93cb4c1b568";
+      sha256 = "17fqgsr7id11f1wp6wri1zi67m2vh6i9hdrwj9bgjy4528x7gi6f";
     };
     meta.homepage = "https://github.com/echasnovski/mini.snippets/";
     meta.hydraPlatforms = [ ];
@@ -7925,12 +7925,12 @@ final: prev:
 
   mini-starter = buildVimPlugin {
     pname = "mini.starter";
-    version = "2025-01-31";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.starter";
-      rev = "4f46dc11e1dd9f62310794121405853be8d6b13f";
-      sha256 = "1iic2f3d93fjiqrk0q1iq3sb6ycbw4vag4c01wk5wj1jc58k3iz5";
+      rev = "736c5177bd90cc852c05d903f662f0fc395a4b4b";
+      sha256 = "0w2awkcrabbsybvv2hlzjlqgcr53480pg5p3fhaaparrhd90c7na";
     };
     meta.homepage = "https://github.com/echasnovski/mini.starter/";
     meta.hydraPlatforms = [ ];
@@ -7977,12 +7977,12 @@ final: prev:
 
   mini-test = buildVimPlugin {
     pname = "mini.test";
-    version = "2025-02-15";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.test";
-      rev = "5b319ef8e6b368970f51119663943f7b75385b83";
-      sha256 = "1sx9gm8w45c9gc3ifrrc9bxpsshkgbb5fb317a8l70ac4mkgm798";
+      rev = "82ae4d87a23faa27e7e4119d4a5cf5897cbf1b70";
+      sha256 = "0n3n7j8lkxp6mc0wf80ysnwxfw29zjqyfs3ghjl518xbsvjbgcz6";
     };
     meta.homepage = "https://github.com/echasnovski/mini.test/";
     meta.hydraPlatforms = [ ];
@@ -8003,12 +8003,12 @@ final: prev:
 
   mini-visits = buildVimPlugin {
     pname = "mini.visits";
-    version = "2025-01-31";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.visits";
-      rev = "8a2b551a86c556c8a26ce8d6402d03ded1cc7aec";
-      sha256 = "1jwpvxlsr8wd5wakd22ah7h127hsxj6ds7jp5m99w2gnlymhsq41";
+      rev = "46e7a4074032d0340308c3379bc3650626c85da8";
+      sha256 = "1776i3xn9dpccjjamy5ys5acc3nxd3zph4a77sbw2dipfd8zpasi";
     };
     meta.homepage = "https://github.com/echasnovski/mini.visits/";
     meta.hydraPlatforms = [ ];
@@ -8029,12 +8029,12 @@ final: prev:
 
   minuet-ai-nvim = buildVimPlugin {
     pname = "minuet-ai.nvim";
-    version = "2025-02-15";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "milanglacier";
       repo = "minuet-ai.nvim";
-      rev = "fbc9fe60f9dabc87363496856b9dddbd3cb80e14";
-      sha256 = "0761yglhkzzarljyc0zyiz9xfhm60g3vx8is126ayppl7r5zlvs2";
+      rev = "4aee07d162e494334618a38f1f2a9f32dbe39e51";
+      sha256 = "06c32dgsf8r4z2jx8vla74jk0lif00fh4d2gd9kf0h5nw3m4ryx0";
     };
     meta.homepage = "https://github.com/milanglacier/minuet-ai.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8120,12 +8120,12 @@ final: prev:
 
   molten-nvim = buildVimPlugin {
     pname = "molten-nvim";
-    version = "2025-01-28";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "benlubas";
       repo = "molten-nvim";
-      rev = "a286aa914d9a154bc359131aab788b5a077a5a99";
-      sha256 = "15hckl6vyf015rdj6ivhv0zqi8vsvys2jj7wdf7bli77w6wxbwkx";
+      rev = "e6847d01b5540750f39543d30262da5454d373d1";
+      sha256 = "0p3xydp03y4agzma1dpyr41lzrnsn41i7q35qps6nl0lrjhwlrk9";
     };
     meta.homepage = "https://github.com/benlubas/molten-nvim/";
     meta.hydraPlatforms = [ ];
@@ -8146,12 +8146,12 @@ final: prev:
 
   monokai-pro-nvim = buildVimPlugin {
     pname = "monokai-pro.nvim";
-    version = "2024-12-16";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "loctvl842";
       repo = "monokai-pro.nvim";
-      rev = "6c15e36834a624a32f46c6db8f9fc063995b24b6";
-      sha256 = "16zhqymbdj70h7j3b14ygl6mzcsnkynxig15g7fi1zf5liwr1px8";
+      rev = "872f774303f79416000e8049630052f4124d9534";
+      sha256 = "0j2m7mb17ivc8vznr4f1ykjj85cx0gg2zcxxg0njnslxfd4pj5xa";
     };
     meta.homepage = "https://github.com/loctvl842/monokai-pro.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8185,12 +8185,12 @@ final: prev:
 
   multicursors-nvim = buildVimPlugin {
     pname = "multicursors.nvim";
-    version = "2024-08-08";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "smoka7";
       repo = "multicursors.nvim";
-      rev = "562809aaf203b4c65482a75199166d360f2b9298";
-      sha256 = "1jxjksd341gs64kvsac0ir9n7idhfvy69s3nx0agpm3i0hzlm4dp";
+      rev = "72225ea9e4443c3f4b9df91d0193e07c4ee8d382";
+      sha256 = "114b6i9gmf4cbxq6dk062fix35jnkz76q09wkp9il9sg4nxx1dcl";
     };
     meta.homepage = "https://github.com/smoka7/multicursors.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8484,12 +8484,12 @@ final: prev:
 
   neo-tree-nvim = buildVimPlugin {
     pname = "neo-tree.nvim";
-    version = "2025-02-12";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "nvim-neo-tree";
       repo = "neo-tree.nvim";
-      rev = "e96fd85bf18bc345dab332b345098fa5460dffac";
-      sha256 = "0l56rh9gfhcvkg9p3f35l2pvgw2pd21ylpmx8isd1pcj9hy0fwhg";
+      rev = "1655119b2057838691467f8a640070462c9b7048";
+      sha256 = "0r611phsnhdd6pkdxqdafgyiiypml44gwvv5cx1368zlcrznxhh9";
     };
     meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8510,12 +8510,12 @@ final: prev:
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "2025-02-15";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "05c75995d047d0de50a2bb36ba181068a7805a57";
-      sha256 = "0rh59d1dp81f1dl64bvvi4waw9y903in6fglnw34a7d8xahhlayz";
+      rev = "21483cfdde74fdbd6493b0f7b3b01cfd174199a4";
+      sha256 = "0g936m9b4hz3z2h170rw8k7bha5i8mjwklkk29617vbr0kq23idm";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8562,12 +8562,12 @@ final: prev:
 
   neoformat = buildVimPlugin {
     pname = "neoformat";
-    version = "2025-02-07";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "sbdchd";
       repo = "neoformat";
-      rev = "719b79b2d29067b955cd3417b88fbb0125453550";
-      sha256 = "109lf9fasdg1x5z94j9zrc6iaw28q79aplv64aqi1xr0fr9hhy6r";
+      rev = "6a0dc851893c8bf9c932a69c4277e82b88120009";
+      sha256 = "1w6bdan4hixzm26jgr9ixhvmsal5nyaa8x6rbi87j64pxrm6i0pw";
     };
     meta.homepage = "https://github.com/sbdchd/neoformat/";
     meta.hydraPlatforms = [ ];
@@ -8575,12 +8575,12 @@ final: prev:
 
   neogen = buildVimPlugin {
     pname = "neogen";
-    version = "2025-02-08";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "danymat";
       repo = "neogen";
-      rev = "d633d2ef572479792f6a09665fe5e897ed49f85c";
-      sha256 = "09j1jm6kp5byb45sc0xprrz2vnq09nvhxyaa1y2si4lnn1m2j3si";
+      rev = "05d754004da8c89115b291f2a23ca530a8cac8fd";
+      sha256 = "0r7sd6hav0aqvg7ajz7nni0mmzasdda4ks56rw38wi0m7df19dkr";
     };
     meta.homepage = "https://github.com/danymat/neogen/";
     meta.hydraPlatforms = [ ];
@@ -8588,12 +8588,12 @@ final: prev:
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "2025-01-21";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "63124cf520ff24d09deb3b850e053908ab0fc66a";
-      sha256 = "1qmwl9rfkf6aydk0sd9xmmd59f2wyw020j318gm56lhav2yg03cs";
+      rev = "12f78aaabb37b4946254dd5e47cf7b552904937a";
+      sha256 = "0gkns098spzn5f92vnv75i9lipzgw04c69m2hjg91icl4wmkfzkg";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.hydraPlatforms = [ ];
@@ -8745,12 +8745,12 @@ final: prev:
 
   neotest-dart = buildVimPlugin {
     pname = "neotest-dart";
-    version = "2024-10-30";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "sidlatau";
       repo = "neotest-dart";
-      rev = "8b4f68217e8fb072bee62544b7f834cf76cc38ca";
-      sha256 = "0jzs7iq1wshk0b5096l7dn9fb6n74y7i8wc4bblfg6jdr35n33fj";
+      rev = "ec1cecdfd44c82632f5fbdcad3dc77622fe4ee67";
+      sha256 = "1nxswiijd2fpz5ilvi5jf924p0krkhbjmgmn6kp9gjl0f6dp1al4";
     };
     meta.homepage = "https://github.com/sidlatau/neotest-dart/";
     meta.hydraPlatforms = [ ];
@@ -8824,12 +8824,12 @@ final: prev:
 
   neotest-golang = buildVimPlugin {
     pname = "neotest-golang";
-    version = "2025-02-13";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "fredrikaverpil";
       repo = "neotest-golang";
-      rev = "3cb12b40f1b119ed36d33eeea25670fee701cc9b";
-      sha256 = "1p4g31ccvpbckrbxjdjxgk025394mqjrj1xmhgv6099maxzjwrpf";
+      rev = "310a015215fc02ba8b12c3098b75d4805e970b3f";
+      sha256 = "19qq70x2dwaw4sjgr08xz7zzhqsng9nl74jnqyngw1bdrkkkz7ik";
     };
     meta.homepage = "https://github.com/fredrikaverpil/neotest-golang/";
     meta.hydraPlatforms = [ ];
@@ -8864,12 +8864,12 @@ final: prev:
 
   neotest-haskell = buildVimPlugin {
     pname = "neotest-haskell";
-    version = "2025-02-02";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "MrcJkb";
       repo = "neotest-haskell";
-      rev = "0a487915ef5fa317e620766f3505d900d2bdd07f";
-      sha256 = "0z8m2rjbxbg4902h5y6jakaw8g31406s373hh0pprpg0pacwcv41";
+      rev = "e5e0c521c1cbbf67b3cc5452d3c61b76e05c5a47";
+      sha256 = "1igybmm9l2vk9lp2nk9vc58cf4483dp1xanjy7hin3z72dz38ldz";
     };
     meta.homepage = "https://github.com/MrcJkb/neotest-haskell/";
     meta.hydraPlatforms = [ ];
@@ -9215,12 +9215,12 @@ final: prev:
 
   nfnl = buildVimPlugin {
     pname = "nfnl";
-    version = "2025-02-14";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "Olical";
       repo = "nfnl";
-      rev = "e77254a6b7781b8ba89001b8878cfa8991e5a23f";
-      sha256 = "0pairw7pi5insv4xakhv278ga97dx0k3knhyww76nqf1axzn84gv";
+      rev = "2358f508932d5cc3d22e1999519020eb86956383";
+      sha256 = "1a1r10cvnhxjhmcdlqkfa7c4grnc3vmldqdpa9vrnx43hjjbz6dp";
     };
     meta.homepage = "https://github.com/Olical/nfnl/";
     meta.hydraPlatforms = [ ];
@@ -9254,12 +9254,12 @@ final: prev:
 
   nightfly = buildVimPlugin {
     pname = "nightfly";
-    version = "2025-02-09";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "bluz71";
       repo = "vim-nightfly-colors";
-      rev = "a82a4c45bc134382f739beccfea415a8cf89e692";
-      sha256 = "1kb23ijvrjzjc0a1sdsddxyz5caz4dynh7zd4hngws8zpn0psnyq";
+      rev = "e4fd65b08c5ae590511d77c2ad26c59c353fc64a";
+      sha256 = "096vq36wgzsgx93i1kdmn8yhz0h2kkw42y85lahcwa4k98d1waxk";
     };
     meta.homepage = "https://github.com/bluz71/vim-nightfly-colors/";
     meta.hydraPlatforms = [ ];
@@ -9319,12 +9319,12 @@ final: prev:
 
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
-    version = "2025-02-12";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "tamago324";
       repo = "nlsp-settings.nvim";
-      rev = "62e2aa1beb76d90c9829137d2df95de735627635";
-      sha256 = "0p3wkdaysy20l8mbq7s9695lyr83a3zzc3ddc9awmh0rzqci3cvs";
+      rev = "210b06d9f50cd88fbfe41ae2e16a139c27cff136";
+      sha256 = "0lcgi10fh8bd8mjnvl75212553s6i2z3d3a3vvbq2glyzws8n0m0";
     };
     meta.homepage = "https://github.com/tamago324/nlsp-settings.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9397,12 +9397,12 @@ final: prev:
 
   none-ls-nvim = buildVimPlugin {
     pname = "none-ls.nvim";
-    version = "2025-02-10";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "none-ls.nvim";
-      rev = "02f5275d8a5546092f01306f162c00c71d6e0281";
-      sha256 = "17f5qv9rrl3scmxa034a34jpyygvp0s76wcfvidb35j24nrrxc7k";
+      rev = "a66b5b9ad8d6a3f3dd8c0677a80eb27412fa5056";
+      sha256 = "1gigpylm05kgm91zfaxchnbwwl54aiqwiqj720ww40hk5k0zxin4";
     };
     meta.homepage = "https://github.com/nvimtools/none-ls.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9514,12 +9514,12 @@ final: prev:
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "2025-02-15";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "f5576f0499d0a7bf053991cba4564d73a55af875";
-      sha256 = "0gx0538zb7fxx6bhmy6wfr01v00afvvkq6w30qmw4ykjzrmy9gz1";
+      rev = "8fc9f2502bf580f9a9b83f77f7a2e0b8f6f24191";
+      sha256 = "04dn3l57wzbxarizw6911p35h0bk7nnp1ss42z7cvkwvsp6wiara";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.hydraPlatforms = [ ];
@@ -9670,12 +9670,12 @@ final: prev:
 
   nvim-colorizer-lua = buildVimPlugin {
     pname = "nvim-colorizer.lua";
-    version = "2025-01-30";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "catgoose";
       repo = "nvim-colorizer.lua";
-      rev = "9b5fe0450bfb2521c6cea29391e5ec571f129136";
-      sha256 = "0q5qksxzh5jigdb71w7sk0lv4nwylkidg5c7cx578d8yhnf1jj10";
+      rev = "943be69156b94fbc96064f4913d653f0c7fb299f";
+      sha256 = "0fb973i0h0dq02zr7c9ivm9vk64w6h3px9db2gqb6rzrm2inf0m1";
     };
     meta.homepage = "https://github.com/catgoose/nvim-colorizer.lua/";
     meta.hydraPlatforms = [ ];
@@ -9748,12 +9748,12 @@ final: prev:
 
   nvim-dap = buildVimPlugin {
     pname = "nvim-dap";
-    version = "2025-02-06";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "mfussenegger";
       repo = "nvim-dap";
-      rev = "52302f02fea3a490e55475de52fa4deb8af2eb11";
-      sha256 = "1hr0km6mh9ahc4ig31ymsaidp7vbcliaf11cma8fb3cgmicjz3n3";
+      rev = "379cf26e9c457b66a0152cd5d018418c03720d47";
+      sha256 = "085sacs3frab9hqd5y1n65r7pixg4v85bk10iik65vvsbgff1a1z";
     };
     meta.homepage = "https://github.com/mfussenegger/nvim-dap/";
     meta.hydraPlatforms = [ ];
@@ -9774,12 +9774,12 @@ final: prev:
 
   nvim-dap-go = buildVimPlugin {
     pname = "nvim-dap-go";
-    version = "2025-02-03";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "leoluz";
       repo = "nvim-dap-go";
-      rev = "07739481317d36ddb3e3e8fbdfcd8f90b4167d73";
-      sha256 = "0pq52zs0wd8cl4z45f3rw8qwi2qcqdi316lj6xv4aplnz6jm1jll";
+      rev = "8763ced35b19c8dc526e04a70ab07c34e11ad064";
+      sha256 = "1s4vkq2ni9a5df455qn6qbj44r82rcghkcbkifxdcmz2kvmq3wmn";
     };
     meta.homepage = "https://github.com/leoluz/nvim-dap-go/";
     meta.hydraPlatforms = [ ];
@@ -9969,12 +9969,12 @@ final: prev:
 
   nvim-highlight-colors = buildVimPlugin {
     pname = "nvim-highlight-colors";
-    version = "2025-02-15";
+    version = "2025-02-16";
     src = fetchFromGitHub {
       owner = "brenoprata10";
       repo = "nvim-highlight-colors";
-      rev = "19061e8f964716fd72a3b7799f3596de42c49bcc";
-      sha256 = "1hnji4w8gnskr9k23sqrfw9vmi2fss7nvhql5kh1215a5cbpjbb5";
+      rev = "a770df5fbd98abbb0fc1a95d9a3f2bb1e51e3e2c";
+      sha256 = "1py2ljbwhdff4vhgwpzm94v0c2vh5xyzk03y87lx43780wzv36b9";
     };
     meta.homepage = "https://github.com/brenoprata10/nvim-highlight-colors/";
     meta.hydraPlatforms = [ ];
@@ -10034,12 +10034,12 @@ final: prev:
 
   nvim-java = buildVimPlugin {
     pname = "nvim-java";
-    version = "2025-01-26";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "nvim-java";
-      rev = "04e3a41afce7357ad7c8d9c6676f0f3b5f5634e6";
-      sha256 = "07nr0ym37xr19a9wbca11yr3fa8crplki913725yixm4njfnavma";
+      rev = "e552f06d86752edd77aedf50b9b49e59f6de1b65";
+      sha256 = "0wdr9iwi9vvm6kbcgx10rnw5qr9c01m31xihzm88x7lk9m930z7c";
     };
     meta.homepage = "https://github.com/nvim-java/nvim-java/";
     meta.hydraPlatforms = [ ];
@@ -10229,12 +10229,12 @@ final: prev:
 
   nvim-lspconfig = buildVimPlugin {
     pname = "nvim-lspconfig";
-    version = "2025-02-14";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "nvim-lspconfig";
-      rev = "7af2c37192deae28d1305ae9e68544f7fb5408e1";
-      sha256 = "1agxd3n38g81irdkcwkzzdsdfnlip5fa8413b98ql8g1whavr3hx";
+      rev = "62c5fac4c59be9e41b92ef62f3bb0fbdae3e2d9e";
+      sha256 = "14ymm26qbrsxbz7fbzccpwrr6cx59d43qa7bn0p80wpvn4rxg0sx";
     };
     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
     meta.hydraPlatforms = [ ];
@@ -10294,12 +10294,12 @@ final: prev:
 
   nvim-metals = buildVimPlugin {
     pname = "nvim-metals";
-    version = "2025-02-03";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "scalameta";
       repo = "nvim-metals";
-      rev = "ef6e9957aae0ade96eb64d30eaf5d5b638a55703";
-      sha256 = "0qxfi2kba7jhgrawwacrgkg53ngpn35497f79jyg2znri8ag9kdk";
+      rev = "344b74b2109f3bd3771cb8dee5274dcd9042aab5";
+      sha256 = "0ayn8npywhr9j1rlhvq5kij0s3751hh89fd5qqp1iqjqr9mg4ns8";
     };
     meta.homepage = "https://github.com/scalameta/nvim-metals/";
     meta.hydraPlatforms = [ ];
@@ -10541,12 +10541,12 @@ final: prev:
 
   nvim-scrollview = buildVimPlugin {
     pname = "nvim-scrollview";
-    version = "2025-01-21";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "dstein64";
       repo = "nvim-scrollview";
-      rev = "e8ad0e0f9c38c1bf3b03e3266cb6ecf3967d6e47";
-      sha256 = "0yx7n27fbmdrz7s5ka598kfy1k1qgqfy2vv7xiqcr0vdcwgjrwwc";
+      rev = "4daaf0706f24983ab1f1f338a214c2c42ba1842f";
+      sha256 = "1wxkhn379ghv278pfw1fawszvdkgxqxmlaq8w8xqj0z6rr90f7d4";
     };
     meta.homepage = "https://github.com/dstein64/nvim-scrollview/";
     meta.hydraPlatforms = [ ];
@@ -10684,12 +10684,12 @@ final: prev:
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "2025-02-09";
+    version = "2025-02-22";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
-      rev = "80523101f0ae48b7f1990e907b685a3d79776c01";
-      sha256 = "187qd21cc1vqk8a79l5sc392a9gkz6vmc7hizajvswipfrif76hj";
+      rev = "6709463b2d18e77f7a946027917aa00d4aaed6f4";
+      sha256 = "1m26fvvsj4lxlwdinvnz8nz968n6x59w8n7zj7vsqm5i8yi84fr6";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-tree.lua/";
     meta.hydraPlatforms = [ ];
@@ -10697,12 +10697,12 @@ final: prev:
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "2025-02-15";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "00a513f87ee3c339c2024b08db3eb63ba7736ed6";
-      sha256 = "078jbpgj8abahycz775s0nng2v82gd1rxj6nrybkg9r0ah0b5zrk";
+      rev = "99487eb34a397befce8182ff63347a21c5f4b881";
+      sha256 = "0y8r0krlny0xwbsl65q7rw70w116dm5iszq2yq762n4k0mwj51cf";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.hydraPlatforms = [ ];
@@ -10710,12 +10710,12 @@ final: prev:
 
   nvim-treesitter-context = buildVimPlugin {
     pname = "nvim-treesitter-context";
-    version = "2025-02-07";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-context";
-      rev = "03f382ef224c27a8508cdab2d0b463dcb8ca12a6";
-      sha256 = "02zgd49i1gvk8nv4a29lc34bq21cs4qnfahm4swq20r3gp6fwc54";
+      rev = "198720b4016af04c9590f375d714d5bf8afecc1a";
+      sha256 = "13msw9i509ncysbgkqbl2wr1c23iw3f4mxkw30sc1yk9x9nx49ri";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-context/";
     meta.hydraPlatforms = [ ];
@@ -10788,12 +10788,12 @@ final: prev:
 
   nvim-treesitter-textobjects = buildVimPlugin {
     pname = "nvim-treesitter-textobjects";
-    version = "2024-11-22";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-textobjects";
-      rev = "ad8f0a472148c3e0ae9851e26a722ee4e29b1595";
-      sha256 = "08vlvi9iwhl5qy924s6dmxaczg1yg096vdchp7za5p7wnb7w3zkg";
+      rev = "88fce4e6496950dab867a7c63a819df0ead56751";
+      sha256 = "13rxfmc8w10lv3z0yljgv2ld45v7vwy6ccdr76d43x08d96wcxm9";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
     meta.hydraPlatforms = [ ];
@@ -10801,12 +10801,12 @@ final: prev:
 
   nvim-treesitter-textsubjects = buildVimPlugin {
     pname = "nvim-treesitter-textsubjects";
-    version = "2025-02-09";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "nvim-treesitter-textsubjects";
-      rev = "9de6c64c41dff29d353ebbedefd033996f29d349";
-      sha256 = "19ki8mdllljwgndclsjnmy8m3wbjgrpbpj88x2aazvc90n3w8gg6";
+      rev = "abcbb0e537c9c24800b03b9ca33bee5806604629";
+      sha256 = "06j00gv4l4hr6fisrl74jgvmqzmbkqrhzhfh2k15w6xf54jb6fnv";
     };
     meta.homepage = "https://github.com/RRethy/nvim-treesitter-textsubjects/";
     meta.hydraPlatforms = [ ];
@@ -10827,12 +10827,12 @@ final: prev:
 
   nvim-ts-autotag = buildVimPlugin {
     pname = "nvim-ts-autotag";
-    version = "2025-02-15";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "windwp";
       repo = "nvim-ts-autotag";
-      rev = "4c00b86bd1246ba9c4cd50a823d8296cd2eb9663";
-      sha256 = "0zh4rawk62fmw326b37dwh3ca99b5kfpq89h4kzxl4b2lfgl11mk";
+      rev = "a1d526af391f6aebb25a8795cbc05351ed3620b5";
+      sha256 = "1wl30qr6xs6xwx0s3yjkprxp802dhg45rzdiwpr9v6mwbsm5qw3b";
     };
     meta.homepage = "https://github.com/windwp/nvim-ts-autotag/";
     meta.hydraPlatforms = [ ];
@@ -10879,12 +10879,12 @@ final: prev:
 
   nvim-various-textobjs = buildVimPlugin {
     pname = "nvim-various-textobjs";
-    version = "2025-02-01";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-various-textobjs";
-      rev = "05cedb32194e1fd8e2a3c7b678d68dee7e410cdf";
-      sha256 = "0jrcpzicbv7xrlhw0j9jcfirpdhyqzs7kl1gr9iy3k0099sld7b6";
+      rev = "ea78fbdac4a2ca10e2922721233a769770afb45b";
+      sha256 = "0w67k4jxp10nmkxf9b313r73j5clcpm45xqg2512lv0br6478llk";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-various-textobjs/";
     meta.hydraPlatforms = [ ];
@@ -10905,12 +10905,12 @@ final: prev:
 
   nvim-window-picker = buildVimPlugin {
     pname = "nvim-window-picker";
-    version = "2025-01-24";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "s1n7ax";
       repo = "nvim-window-picker";
-      rev = "0dfef64eaf063e1cd27983ab11a30e7bc5b74fac";
-      sha256 = "1cxir4yd913f6rxvan535badqfp43m7djadac95rdcbvypdg0iqj";
+      rev = "6382540b2ae5de6c793d4aa2e3fe6dbb518505ec";
+      sha256 = "0zlr1plqsfqc2imzainahhg1d91pfyd2ambj4mlj8b8pjhzciav5";
     };
     meta.homepage = "https://github.com/s1n7ax/nvim-window-picker/";
     meta.hydraPlatforms = [ ];
@@ -10983,12 +10983,12 @@ final: prev:
 
   nvzone-minty = buildVimPlugin {
     pname = "nvzone-minty";
-    version = "2024-11-30";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "nvzone";
       repo = "minty";
-      rev = "6dce9f097667862537823d515a0250ce58faab05";
-      sha256 = "0wkp6wjc630mh3i0xd41x5shdkyzwh7n53y7rl304smmz0bk38jk";
+      rev = "aafc9e8e0afe6bf57580858a2849578d8d8db9e0";
+      sha256 = "1s5wkrsdybqdc0fwr0x3km6k5n1bdivwdbjhqhfm3kvf3mqz9p4d";
     };
     meta.homepage = "https://github.com/nvzone/minty/";
     meta.hydraPlatforms = [ ];
@@ -10996,12 +10996,12 @@ final: prev:
 
   nvzone-typr = buildVimPlugin {
     pname = "nvzone-typr";
-    version = "2025-02-02";
+    version = "2025-02-22";
     src = fetchFromGitHub {
       owner = "nvzone";
       repo = "typr";
-      rev = "1d5b147bde0d92d4c25529aff9904d9ca921641b";
-      sha256 = "083jp437s59xzyh5ljsaps6l22hanc4slfpzj3bi4qsc86j0zvw3";
+      rev = "bd71e4f2dbf3c2912b475b72a0a02cb9b34edb45";
+      sha256 = "1nnc2lrf2irrwbpknf5p68jjlgfll156dlsj0vwqpm056ncqrzdz";
     };
     meta.homepage = "https://github.com/nvzone/typr/";
     meta.hydraPlatforms = [ ];
@@ -11009,12 +11009,12 @@ final: prev:
 
   nvzone-volt = buildVimPlugin {
     pname = "nvzone-volt";
-    version = "2025-01-29";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "nvzone";
       repo = "volt";
-      rev = "3bedb1576db574af160643eea7df3b09dbe5ee9c";
-      sha256 = "0x696qsia05hfm86rwb26iajgyihhv15n3hwmz9c78k5zd92rz48";
+      rev = "21a2351697abfed26d4469b88d3ab124d55a1b3f";
+      sha256 = "0lmmjfvxnkh4bslwm43h70sqpnw0s230wi10360cinxaz8jly4xs";
     };
     meta.homepage = "https://github.com/nvzone/volt/";
     meta.hydraPlatforms = [ ];
@@ -11061,12 +11061,12 @@ final: prev:
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "2025-02-07";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "940d7af617015fd5c65f707a267d3daa29be480e";
-      sha256 = "01ymvhlych3ymqmf1afmyzr653fx0nviimzg2gwjc4g8h0vk2c5d";
+      rev = "b96d0c02e6b670f4f343903baa120d3c4b200d57";
+      sha256 = "1dg3dky0qcsrnldapxqmac5bgn20l63v330qha10jm0npx52djy1";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11178,12 +11178,12 @@ final: prev:
 
   onedarkpro-nvim = buildVimPlugin {
     pname = "onedarkpro.nvim";
-    version = "2025-02-15";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "onedarkpro.nvim";
-      rev = "992780fb5b28abcef125271c8c2c41e302c2df26";
-      sha256 = "1z101bxqnl2snzsb3d3w77pir56f4s2d3hm7wgx0iv7mzidf64lk";
+      rev = "b2712b3163f2b531cc26d1af07f49f683460e5a3";
+      sha256 = "1v5ggc7bl0zmz241wsb2ikbhgj9f9f1lkcbwwp2qpnl9hgq5bvyr";
     };
     meta.homepage = "https://github.com/olimorris/onedarkpro.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11282,12 +11282,12 @@ final: prev:
 
   otter-nvim = buildVimPlugin {
     pname = "otter.nvim";
-    version = "2025-02-15";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "jmbuhr";
       repo = "otter.nvim";
-      rev = "21f042f4d1a9ff4788634ad76a10033eed13c7f2";
-      sha256 = "1gi603ckyxljbhkg8jhwh2pf5kvgb676ykw3sv9gvi0c2s4fb55r";
+      rev = "213d1f7a47be788f430099a110456a06167ab0f4";
+      sha256 = "0kbszfrdpv7dxdk91jj6yydbvdhvy498qypr0jkgr4x50jwh504y";
     };
     meta.homepage = "https://github.com/jmbuhr/otter.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11295,12 +11295,12 @@ final: prev:
 
   outline-nvim = buildVimPlugin {
     pname = "outline.nvim";
-    version = "2025-02-05";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "hedyhli";
       repo = "outline.nvim";
-      rev = "f01eae624e6170656b6fadd6d7b8717636078bd6";
-      sha256 = "037hblysislq8pisrczpdkc2sdp7c0r55l5cy25lp1cx8r8qhl5s";
+      rev = "ae473fb51b7b6086de0876328c81a63f9c3ecfef";
+      sha256 = "12dayhk8m3d34xip6v8hcmb65jvnp5yp2967mk2693i1kakxc8sy";
     };
     meta.homepage = "https://github.com/hedyhli/outline.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11308,12 +11308,12 @@ final: prev:
 
   overseer-nvim = buildVimPlugin {
     pname = "overseer.nvim";
-    version = "2025-02-13";
+    version = "2025-02-15";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "overseer.nvim";
-      rev = "5a55357952e9b6d09540cc6057dccc923260f21c";
-      sha256 = "032mjs97qy8bi2r6hqx4y0zkpjqk8cfccxwc52ypp6f0a70n0728";
+      rev = "2c23513a4fd3a3be0459b3b62996fb0732c2fd7e";
+      sha256 = "0j6z7wzs5wxakfnqwc65wsiyqqx97ashda368rx13y4g5blh2wvx";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/overseer.nvim/";
@@ -11465,12 +11465,12 @@ final: prev:
 
   persistence-nvim = buildVimPlugin {
     pname = "persistence.nvim";
-    version = "2024-07-22";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "persistence.nvim";
-      rev = "f6aad7dde7fcf54148ccfc5f622c6d5badd0cc3d";
-      sha256 = "01sm0dyq3k939qf91hx8nldpj9kik4s6s2z6mahmqjh5ghday6a1";
+      rev = "166a79a55bfa7a4db3e26fc031b4d92af71d0b51";
+      sha256 = "0hsfp3z93fg7vfs3ak5bixsw4d091nd21zg2pbxa414bqh6jmdca";
     };
     meta.homepage = "https://github.com/folke/persistence.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11765,12 +11765,12 @@ final: prev:
 
   pum-vim = buildVimPlugin {
     pname = "pum.vim";
-    version = "2025-02-05";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "pum.vim";
-      rev = "024a6410eec31ee457ba4eebbd526faa6b351331";
-      sha256 = "1d9lbb3rfrw8w5jmxw1vzrq052s46pq3lymvpmldkipw1rkw6j2m";
+      rev = "2c76e582e7f180da6ee3ba2be1787bec3ffead3d";
+      sha256 = "1iqi9zi557gi1s5zc24bhnjc2avp3ymvb0jyp2jds62a33fl5dxq";
     };
     meta.homepage = "https://github.com/Shougo/pum.vim/";
     meta.hydraPlatforms = [ ];
@@ -11857,12 +11857,12 @@ final: prev:
 
   quarto-nvim = buildVimPlugin {
     pname = "quarto-nvim";
-    version = "2025-02-03";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "quarto-dev";
       repo = "quarto-nvim";
-      rev = "abc417c7e7422033f1090c0da5f30ef3ecb0c7ca";
-      sha256 = "01i3sq2nal1bn9incikz1nfd89kglsv6j0nzga6zwjqf41k7j4gr";
+      rev = "93b1f5a1abc1b1da653f353947f62b294574759c";
+      sha256 = "05jk3m4xxyvx90wls442fp949hij6095n8vr93dx4yyzrcghk217";
     };
     meta.homepage = "https://github.com/quarto-dev/quarto-nvim/";
     meta.hydraPlatforms = [ ];
@@ -11883,12 +11883,12 @@ final: prev:
 
   quicker-nvim = buildVimPlugin {
     pname = "quicker.nvim";
-    version = "2025-02-12";
+    version = "2025-02-15";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "quicker.nvim";
-      rev = "5e272a7b88892c4313f25b09a11e2ae5ebc68ba5";
-      sha256 = "10lkdns6kpanw3zrwqn64533ya3mv3pbmmw29ca8h51cgvwipv3c";
+      rev = "76bfadd8f29895e79429fe0d30f0b3df82cd466a";
+      sha256 = "1zq4b88kv6yfbbrmrxr2l42vv1h2ghsyx2sz44dwxy478xywcjig";
     };
     meta.homepage = "https://github.com/stevearc/quicker.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12039,12 +12039,12 @@ final: prev:
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "2024-11-20";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "2db6d378e873de31d18ade549c2edba64ff1c2e3";
-      sha256 = "1q79i3x21vv8kz0b456w6v5zda6jc6k4z0jbfijls8h4hvkj7j39";
+      rev = "eaa096df3f3a8ce879f841faea750c7c3fb2bf1c";
+      sha256 = "03mzkqsxmmp51bhnw5cc932k3j327f4s2psdxjw594pazphy9y3l";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12078,12 +12078,12 @@ final: prev:
 
   remote-nvim-nvim = buildVimPlugin {
     pname = "remote-nvim.nvim";
-    version = "2024-08-04";
+    version = "2025-02-23";
     src = fetchFromGitHub {
       owner = "amitds1997";
       repo = "remote-nvim.nvim";
-      rev = "ffbf91f6132289a8c43162aba12c7365c28d601c";
-      sha256 = "00phk7jgg1hrr3vrr5k19kx1a23srwxiqf3nl6gn4v9f7kn900pj";
+      rev = "bc39422f544e6f7b6b6cdeb0cc0e9aaa20398f5a";
+      sha256 = "0ghx8aid0bg63fwvjfv11yiqig4qwi8d3zva5q8fmrj4497vkm59";
     };
     meta.homepage = "https://github.com/amitds1997/remote-nvim.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12117,12 +12117,12 @@ final: prev:
 
   render-markdown-nvim = buildVimPlugin {
     pname = "render-markdown.nvim";
-    version = "2025-02-12";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "MeanderingProgrammer";
       repo = "render-markdown.nvim";
-      rev = "e05a9f22f31c088ece3fa5928daf546a015b66ee";
-      sha256 = "08mk5a16lyjxh29rmxarwd47miwv10ab23jqxgl91xi541224vvk";
+      rev = "b57d51d760f5e4f520414dbeb6dee3ec1ae07a83";
+      sha256 = "1rlzmw1m5k593k1mmw64rxa6rfmxdmm8299r1qdsfchbz7nlccg1";
     };
     meta.homepage = "https://github.com/MeanderingProgrammer/render-markdown.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12235,12 +12235,12 @@ final: prev:
 
   rose-pine = buildVimPlugin {
     pname = "rose-pine";
-    version = "2025-02-06";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "rose-pine";
       repo = "neovim";
-      rev = "20c7940da844aa4f162a64e552ae3c7e9fdc3b93";
-      sha256 = "0dyqf1wb1r0341j69gpj5x92g540s2frxf62vmjdxrin50x2kcyi";
+      rev = "7718965bdd1526b233f082da17e88b8bde7a7e6e";
+      sha256 = "15drkzckp7cmj34pz8dagi1xyavw3z9vw6dxw5m3p1bkhi99h0hi";
     };
     meta.homepage = "https://github.com/rose-pine/neovim/";
     meta.hydraPlatforms = [ ];
@@ -12248,12 +12248,12 @@ final: prev:
 
   roslyn-nvim = buildVimPlugin {
     pname = "roslyn.nvim";
-    version = "2025-02-14";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "seblyng";
       repo = "roslyn.nvim";
-      rev = "63b0c30bb6b82b1f5b100cde3a212a5a3a677869";
-      sha256 = "1q8pl244dkp498llar8v4808v3hr1w79khxq3rihwf4v2984nn9c";
+      rev = "633a61c30801a854cf52f4492ec8702a8c4ec0e9";
+      sha256 = "0kwwv1760vldadwn74r71qmg1n3c55vfczkcrsv8vza567qjnz9x";
     };
     meta.homepage = "https://github.com/seblyng/roslyn.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12313,12 +12313,12 @@ final: prev:
 
   rzls-nvim = buildVimPlugin {
     pname = "rzls.nvim";
-    version = "2025-02-05";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "tris203";
       repo = "rzls.nvim";
-      rev = "f521bb17bc3be1065bc1c82b4d98ef3c473374fe";
-      sha256 = "17fb4bkk1hbkmj0f16k96f7qas8sfq8wn26lskbx72w01c4vb2xx";
+      rev = "93130e44cbc16c592081716d59905353c6a9ad10";
+      sha256 = "1hj7vsxg4l5mj6395rwnkdwrfgv0vk32sg9gwi23v2xgsf4my0fa";
     };
     meta.homepage = "https://github.com/tris203/rzls.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12391,12 +12391,12 @@ final: prev:
 
   scope-nvim = buildVimPlugin {
     pname = "scope.nvim";
-    version = "2024-12-20";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "tiagovla";
       repo = "scope.nvim";
-      rev = "e1799fa37178382fc228245c41af5547e3f95182";
-      sha256 = "1cbgnlrbwsf2jfn5jg3qkjpgiq0k3ls93qpcdd1c8x3lvw6q9sxc";
+      rev = "3fc963e75f88990a9467ff72b8eea667a69c30a2";
+      sha256 = "11pbkrc0jb37sfdpf2bppz702ks3526kzcxyq7s5r23di4q61wlj";
     };
     meta.homepage = "https://github.com/tiagovla/scope.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12534,12 +12534,12 @@ final: prev:
 
   sideways-vim = buildVimPlugin {
     pname = "sideways.vim";
-    version = "2025-01-25";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "sideways.vim";
-      rev = "23d493820643d029ea369c5d1368993d5bbd97b1";
-      sha256 = "0lr75apdf5v0s2lnfvkd0m70xihc0a304cjska815vrxvifzyx58";
+      rev = "1dc47d2e0ba04da0f5e654f6b3bd65ce9ca8ce9f";
+      sha256 = "13vykz2j2bimgkx08n0awrpjj039k9ggjjgkar9m3sq2hwkm5j3f";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/AndrewRadev/sideways.vim/";
@@ -12587,12 +12587,12 @@ final: prev:
 
   smart-open-nvim = buildVimPlugin {
     pname = "smart-open.nvim";
-    version = "2024-10-15";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "danielfalk";
       repo = "smart-open.nvim";
-      rev = "7770b01ce4d551c143d7ec8589879320796621b9";
-      sha256 = "1yyz1c8v0laxd9xddsfdngpsjlaiap1lsfck2l90kwvqxbj82xbj";
+      rev = "560d8f16e17977c8303db6f9660db58a4415ca41";
+      sha256 = "05dc4fa1819vfh7c6wcprc659589x5lphq7y2v6nkmbyacjfvgz5";
     };
     meta.homepage = "https://github.com/danielfalk/smart-open.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12600,12 +12600,12 @@ final: prev:
 
   smart-splits-nvim = buildVimPlugin {
     pname = "smart-splits.nvim";
-    version = "2025-02-14";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "mrjones2014";
       repo = "smart-splits.nvim";
-      rev = "9d4f6b36553b417128f984fc10c7e47145d211bb";
-      sha256 = "0z04y1kqlwsd5f8xxff6pil5gasvlw0mllwrghmqxrqxagwrjjrm";
+      rev = "821be21d3538de42df193383d402beaddfc2f297";
+      sha256 = "06jsppcrdhfgn2lxmy4syq5vyc5mh75bnv2kh77p2f4gn12hxlaq";
     };
     meta.homepage = "https://github.com/mrjones2014/smart-splits.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12665,12 +12665,12 @@ final: prev:
 
   snacks-nvim = buildVimPlugin {
     pname = "snacks.nvim";
-    version = "2025-02-15";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "snacks.nvim";
-      rev = "bd8e29a84ac75a805d06412a54bcfd3e5055c7de";
-      sha256 = "12s5nrfrbg9rvcyd1d2ddax0zhwcrdbrhsyq6r7s2203k4km1rk1";
+      rev = "07f4b9adff7af45a7e0eb22d85a422e32ed4b1ca";
+      sha256 = "152f536an6fy49rnw7zh3yls88818pgb2j0764yws23w7803dshh";
     };
     meta.homepage = "https://github.com/folke/snacks.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12691,12 +12691,12 @@ final: prev:
 
   snipe-nvim = buildVimPlugin {
     pname = "snipe.nvim";
-    version = "2025-01-05";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "leath-dub";
       repo = "snipe.nvim";
-      rev = "0d0a482ac713370196e4fc0025d5aaac5030104d";
-      sha256 = "1jvz6nvw99xg7mms2f2f60giw7nr7jv92hhkj84n6pil45xgb7mh";
+      rev = "4433319e115764fdd00f245a95d94d001e752acb";
+      sha256 = "07s3dbsygdrnm8a5qf0dam50xy453ajg2vq9zpfnvky742wjvxrw";
     };
     meta.homepage = "https://github.com/leath-dub/snipe.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12730,12 +12730,12 @@ final: prev:
 
   sonokai = buildVimPlugin {
     pname = "sonokai";
-    version = "2025-02-10";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "sonokai";
-      rev = "59c0778ee93f52d8895e8947e123b6acf1744d07";
-      sha256 = "0jsj883vqibmi86c7gjswql7w8icjfxkpv6ghnvnp8bpvj5f5gsx";
+      rev = "9679341d4141ed81376f2bdf5e69b78dc348d212";
+      sha256 = "1jbkfcs3ylsv2xsldjalp9agm4w7c5gda5kaawlrxcfngrh0pvnk";
     };
     meta.homepage = "https://github.com/sainnhe/sonokai/";
     meta.hydraPlatforms = [ ];
@@ -12873,12 +12873,12 @@ final: prev:
 
   splitjoin-vim = buildVimPlugin {
     pname = "splitjoin.vim";
-    version = "2024-12-24";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "splitjoin.vim";
-      rev = "f7a688c6b444dd159919da38c53e9fa64f109f18";
-      sha256 = "0ck4prk9bq8amkjqczhff6nrfhy01mlvajv8kn5q2c8x759pny3y";
+      rev = "297c0df0bc25dcc24d32e14f2662abf7780cb828";
+      sha256 = "0dzkypk1gd9sy660hd8zrlya1xnn995s0pzj9whbb75lrknamgql";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/AndrewRadev/splitjoin.vim/";
@@ -13226,12 +13226,12 @@ final: prev:
 
   tabby-nvim = buildVimPlugin {
     pname = "tabby.nvim";
-    version = "2024-12-24";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "nanozuki";
       repo = "tabby.nvim";
-      rev = "c119c91f3ada1a7c62ca2d10685ac8a3e2928fb8";
-      sha256 = "1wa17r6j9jfadvqny6yr1p11sw0gsx64xdhgsiaz4dzsvbkj94gj";
+      rev = "d5bcb49109634720e05dd1aeff1c95578c8aa5b2";
+      sha256 = "17ip40fa6vjqaygh3zvp8ij02jpc9jmnm1mv85biwgzddfzi8dgx";
     };
     meta.homepage = "https://github.com/nanozuki/tabby.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13370,12 +13370,12 @@ final: prev:
 
   tailwind-tools-nvim = buildVimPlugin {
     pname = "tailwind-tools.nvim";
-    version = "2025-02-14";
+    version = "2025-02-15";
     src = fetchFromGitHub {
       owner = "luckasRanarison";
       repo = "tailwind-tools.nvim";
-      rev = "9be49508214a7cd7e7c6119671a49df0ce987896";
-      sha256 = "0j7mrz1a75hql7lnyc2d82h4rpvvha4pgb4cxx2vqy9zv1lyb2ma";
+      rev = "abe7368392345c53174979c2cf033e832de80ef8";
+      sha256 = "0j3na6ijj6s05p31yagryfrhks30idsicgmgm0c2srmkca3p94cw";
     };
     meta.homepage = "https://github.com/luckasRanarison/tailwind-tools.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13619,12 +13619,12 @@ final: prev:
 
   telescope-live-grep-args-nvim = buildVimPlugin {
     pname = "telescope-live-grep-args.nvim";
-    version = "2024-07-28";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "nvim-telescope";
       repo = "telescope-live-grep-args.nvim";
-      rev = "649b662a8f476fd2c0289570764459e95ebaa3f3";
-      sha256 = "1zg6iyk2n883rpk3v5g8vi5izg89hxrjwlnjfkkk6hkxbggd551a";
+      rev = "b80ec2c70ec4f32571478b501218c8979fab5201";
+      sha256 = "1536cnpss91sdkmr7if54ryzx7xcynzj7ydpkcmm3pkgdlmznran";
     };
     meta.homepage = "https://github.com/nvim-telescope/telescope-live-grep-args.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13658,12 +13658,12 @@ final: prev:
 
   telescope-project-nvim = buildVimPlugin {
     pname = "telescope-project.nvim";
-    version = "2024-12-01";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "nvim-telescope";
       repo = "telescope-project.nvim";
-      rev = "1d7920e799fc5001dffc7bd10909a86e0358eaf4";
-      sha256 = "0dil6dj0nd173l4kxlbfjc29bsz67v47pv3ygsxr41hacr2r2hx8";
+      rev = "ce2c9fe209a68c7a924acde42d94ed8a2b2a52c5";
+      sha256 = "15pw4hc9b0ixchvsps09yk05c88d66xn9ml5cysaip7v9678mivb";
     };
     meta.homepage = "https://github.com/nvim-telescope/telescope-project.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13841,12 +13841,12 @@ final: prev:
 
   tender-vim = buildVimPlugin {
     pname = "tender.vim";
-    version = "2024-09-06";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "jacoborus";
       repo = "tender.vim";
-      rev = "a5b769250d5c62b6a794d5cd397998699278be57";
-      sha256 = "1nkkqk8xm20alv60z7gl68j2qh3s4xmwfc7j074kv8yy9rpvk810";
+      rev = "01c9bd723f2631971b2c8cda8f8ea037221d5149";
+      sha256 = "0jrqxf9f679x9jy137f7rj8v4mx1z85c5jiqrizv1gpd0i4y1wcr";
     };
     meta.homepage = "https://github.com/jacoborus/tender.vim/";
     meta.hydraPlatforms = [ ];
@@ -14036,12 +14036,12 @@ final: prev:
 
   tiny-inline-diagnostic-nvim = buildVimPlugin {
     pname = "tiny-inline-diagnostic.nvim";
-    version = "2025-02-05";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-inline-diagnostic.nvim";
-      rev = "576351d53c1f6bda70252c3aaa710b01472024aa";
-      sha256 = "0garj68zy19g9l8zzlrss65a9zmry7qn57a2w08s59q8xgd8701k";
+      rev = "de01d4c9cd032d4dac69bf64d5a184fbe62e1fd1";
+      sha256 = "0jsimzzasxs8yw1i2pn2gsjzsi9c3xlr7xiv64z26q2j988kiyx4";
     };
     meta.homepage = "https://github.com/rachartier/tiny-inline-diagnostic.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14088,12 +14088,12 @@ final: prev:
 
   tmux-nvim = buildVimPlugin {
     pname = "tmux.nvim";
-    version = "2024-10-25";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "aserowy";
       repo = "tmux.nvim";
-      rev = "307bad95a1274f7288aaee09694c25c8cbcd6f1a";
-      sha256 = "1kwng294hm9may49byvxhmpzylpzw9hfp8ngafd8i93swb16rzbk";
+      rev = "b2f509311e4cbdc06a93c0da66a8b7b33aa6bec9";
+      sha256 = "1agqqsjv6hbga7zlldb1plwdx5ysjv33x3a2aca6gznbl6iqavg7";
     };
     meta.homepage = "https://github.com/aserowy/tmux.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14154,12 +14154,12 @@ final: prev:
 
   tokyonight-nvim = buildVimPlugin {
     pname = "tokyonight.nvim";
-    version = "2025-02-15";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "tokyonight.nvim";
-      rev = "c8ea87cd34b0267c44a67e90ff8f6e7d6af46ff9";
-      sha256 = "034mg73lh8d7wg9isdl7kw4yyxaz9wcwmf83kxpfmr5jl7i1r0kl";
+      rev = "057ef5d260c1931f1dffd0f052c685dcd14100a3";
+      sha256 = "002rzmdxq45bdyd27i8k8lhdcwxn9l4v6x5cm6g7v1213m0n25np";
     };
     meta.homepage = "https://github.com/folke/tokyonight.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14298,12 +14298,12 @@ final: prev:
 
   ts-comments-nvim = buildVimPlugin {
     pname = "ts-comments.nvim";
-    version = "2024-12-14";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "ts-comments.nvim";
-      rev = "872dcfa0418f4a33b7437fb4d9f4e89f2f000d74";
-      sha256 = "1jnxhj25x9mzm2m8sqgp8viwd8kswyrc1k4s4yqxh457m8xj6yn1";
+      rev = "1bd9d0ba1d8b336c3db50692ffd0955fe1bb9f0c";
+      sha256 = "0d9l90p81r753h5xynlpmykia9y6wc2fz8c7pa3szqphvw78kq7f";
     };
     meta.homepage = "https://github.com/folke/ts-comments.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14311,12 +14311,12 @@ final: prev:
 
   tsc-nvim = buildVimPlugin {
     pname = "tsc.nvim";
-    version = "2024-12-11";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "dmmulroy";
       repo = "tsc.nvim";
-      rev = "59abb6f3f24a3ca80708f694af4e2b727a1a3211";
-      sha256 = "1s47l4m741d7z9diicqn48b5avk1n3sxx64f8xjr6l0rn9518zsz";
+      rev = "60c9b3e9610e24e147a928e30dd148ed9bb9f247";
+      sha256 = "0vi9sljvpbx0s8wf5i2xizln1yxvp2j78254qpwj4mn2v4pnqzd6";
     };
     meta.homepage = "https://github.com/dmmulroy/tsc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14428,12 +14428,12 @@ final: prev:
 
   typst-preview-nvim = buildVimPlugin {
     pname = "typst-preview.nvim";
-    version = "2025-02-09";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "chomosuke";
       repo = "typst-preview.nvim";
-      rev = "df393b47c5bc35abe4d60bb479afd0c15802fda8";
-      sha256 = "1k4ir8ss25fm58xfy0588wjim8dxl6vjdl4va2br3knx6jcy2jd8";
+      rev = "ddcc71126f910ec83037622bc8d506f91a290ade";
+      sha256 = "1iqcbpgk87gcgnqd5dv8n4h4hbildp5hbjhnlwjx5zlzcg5qv2my";
     };
     meta.homepage = "https://github.com/chomosuke/typst-preview.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14519,12 +14519,12 @@ final: prev:
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "2025-02-13";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      rev = "0897ae45faceb1e368d4487bbf91a941a422d72b";
-      sha256 = "1v9ddxbsyq3lfma07fwk1k8ap58hp6zy834irb9zhvm93iqaxcy4";
+      rev = "9ac7f3b71dd51ab847f24664c5ad048095fe7fd2";
+      sha256 = "0cqy28ljw50n5xsdns6sk2cl46glaqmsis48a3iaxhfcj8l5mmqz";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
     meta.hydraPlatforms = [ ];
@@ -15689,12 +15689,12 @@ final: prev:
 
   vim-cool = buildVimPlugin {
     pname = "vim-cool";
-    version = "2023-09-06";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "romainl";
       repo = "vim-cool";
-      rev = "662e7b11064cbeedad17c45d2fe926e78d3cd0b6";
-      sha256 = "1ilddllx5riyzw4dx05rnvcxgngg7y2iydnkjn01wlddmid65p9k";
+      rev = "9ea940c0d537e55de0de4c0298c04b976960fb12";
+      sha256 = "0nz3q8knsmvz2nzyr6cfcfpaa76hf659876xvddsxszma6851acq";
     };
     meta.homepage = "https://github.com/romainl/vim-cool/";
     meta.hydraPlatforms = [ ];
@@ -15819,12 +15819,12 @@ final: prev:
 
   vim-dadbod-completion = buildVimPlugin {
     pname = "vim-dadbod-completion";
-    version = "2025-01-29";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "kristijanhusak";
       repo = "vim-dadbod-completion";
-      rev = "c7f1be21a08b8fc9d927a19db89a4aa995402787";
-      sha256 = "1lqdfm2p9a8c6gaq6anlhy1ybyh2ffmsm3cmmvggayj11zfcwajr";
+      rev = "464da308a988b5c8b136777a50182332b04f8d9f";
+      sha256 = "15y0m0mcpq341dr2cccjslf8l5z4mn1c9bs05sizcl3r89jxbrl8";
     };
     meta.homepage = "https://github.com/kristijanhusak/vim-dadbod-completion/";
     meta.hydraPlatforms = [ ];
@@ -16274,12 +16274,12 @@ final: prev:
 
   vim-fern = buildVimPlugin {
     pname = "vim-fern";
-    version = "2025-02-13";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "lambdalisue";
       repo = "vim-fern";
-      rev = "ea7228938b7defa364f06054a5cc3503e2217033";
-      sha256 = "09wzhgpyp8nzpx2zcicjbg3jqzxcwa4ngkkqxmkjnq22c94zkv3b";
+      rev = "60d9a56380123198fe318c250d29a4a44bb952e9";
+      sha256 = "0x1fi8xk2b83jzq2lgj7fj5zd3vzdwwal13jdd4n4vacp7bd03s0";
     };
     meta.homepage = "https://github.com/lambdalisue/vim-fern/";
     meta.hydraPlatforms = [ ];
@@ -16391,12 +16391,12 @@ final: prev:
 
   vim-flog = buildVimPlugin {
     pname = "vim-flog";
-    version = "2025-01-30";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "rbong";
       repo = "vim-flog";
-      rev = "c9666dc85de0aa360ed11597b74dd75f8a25cbdf";
-      sha256 = "135f63v5d2j9vd8v2b3wsrvvk10nf4hia2b47xbrg2hsqsps0m3v";
+      rev = "77c86cb5db8960d224f2a866120893e61d62f5e8";
+      sha256 = "03ggb5b05wpl5axgkilgkchj91ql25fwkm9kmyqrrax95z8vsw9j";
     };
     meta.homepage = "https://github.com/rbong/vim-flog/";
     meta.hydraPlatforms = [ ];
@@ -16443,12 +16443,12 @@ final: prev:
 
   vim-fugitive = buildVimPlugin {
     pname = "vim-fugitive";
-    version = "2025-02-03";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-fugitive";
-      rev = "b068eaf1e6cbe35d1ac100d435cd7f7b74a5c87d";
-      sha256 = "180q2car9r0v5x9d1ihdf0vnyhb1jn0bd9d77j730r9bzz4cpxyw";
+      rev = "4a745ea72fa93bb15dd077109afbb3d1809383f2";
+      sha256 = "188l24j7j57hgs02gy6ch165agyrwr4g034c5j3m1vnw14vmw2yl";
     };
     meta.homepage = "https://github.com/tpope/vim-fugitive/";
     meta.hydraPlatforms = [ ];
@@ -16677,12 +16677,12 @@ final: prev:
 
   vim-grepper = buildVimPlugin {
     pname = "vim-grepper";
-    version = "2025-01-06";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "mhinz";
       repo = "vim-grepper";
-      rev = "f1b441c23f0227b28c36be383b562ab47dbecec4";
-      sha256 = "1lrpyc16wk8l95bacdxzh6d3n134wschy29vp8dmb39kv4xav8j4";
+      rev = "acaaf32edaa11d82fb972d2af36b949ec3042928";
+      sha256 = "12a280q4yin0hvys9vbmw589x8731z20hbs5pq1r5f866y8s5cih";
     };
     meta.homepage = "https://github.com/mhinz/vim-grepper/";
     meta.hydraPlatforms = [ ];
@@ -16690,12 +16690,12 @@ final: prev:
 
   vim-gruvbox8 = buildVimPlugin {
     pname = "vim-gruvbox8";
-    version = "2024-09-23";
+    version = "2025-02-22";
     src = fetchFromGitHub {
       owner = "lifepillar";
       repo = "vim-gruvbox8";
-      rev = "60bb03df34fd6f22aed9dcb71f5cb297b6cceb3f";
-      sha256 = "0xbjs441xx9sjvqfbp7nrfiw8cqgsbccy3xgq1rklkvxib9gdbyp";
+      rev = "4b56d56e287b74758edb4504e23be2d4977d0972";
+      sha256 = "1i6s4ql2f16jrkdr2zq2km5yx7basx4gf2jlbr35x42l4nfd7d5c";
     };
     meta.homepage = "https://github.com/lifepillar/vim-gruvbox8/";
     meta.hydraPlatforms = [ ];
@@ -16729,12 +16729,12 @@ final: prev:
 
   vim-habamax = buildVimPlugin {
     pname = "vim-habamax";
-    version = "2025-02-15";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "habamax";
       repo = "vim-habamax";
-      rev = "89352e9f40f6d4b36573efab157d05f7a5bcc154";
-      sha256 = "0wpfqizxj4jv5pbfn7cq4dl0f9wh29c7x6vpxwdal64gr65bdjmh";
+      rev = "4a3bc6470695e5815e580a3f9f47482b6f3c2164";
+      sha256 = "170j2gpvmkg30cpqgv283h0jcpnipnap0grpfajh18rp8ds5rmhh";
     };
     meta.homepage = "https://github.com/habamax/vim-habamax/";
     meta.hydraPlatforms = [ ];
@@ -17003,12 +17003,12 @@ final: prev:
 
   vim-illuminate = buildVimPlugin {
     pname = "vim-illuminate";
-    version = "2025-02-09";
+    version = "2025-02-26";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "vim-illuminate";
-      rev = "b5713e6ca3f627b46968386d6d3f24d374d3cb17";
-      sha256 = "0l16qa2bm4nyimkcjlhajgcv8l9kyqqjpc55jxnny0gy6rycp40n";
+      rev = "19cb21f513fc2b02f0c66be70107741e837516a1";
+      sha256 = "1wfri17br6yqxnci43g69mvbckb7ajhj3c0mlcn1g0s7jkxz4acd";
     };
     meta.homepage = "https://github.com/RRethy/vim-illuminate/";
     meta.hydraPlatforms = [ ];
@@ -17159,12 +17159,12 @@ final: prev:
 
   vim-jetpack = buildVimPlugin {
     pname = "vim-jetpack";
-    version = "2024-04-10";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "tani";
       repo = "vim-jetpack";
-      rev = "2ae7300f774cf1692bdb49c47c8c3ff15dd8d9b5";
-      sha256 = "1vml4asdapkgz0fl2yqry158mz7b71fjlyxsrm04mazr5q53vgq0";
+      rev = "56558f41c2148120b94526e5c8e46f172864b990";
+      sha256 = "1wixvp36sidxb905a3vl6h6b8g4ms5f9s1ydrf0gh0ywcmfmd8hz";
     };
     meta.homepage = "https://github.com/tani/vim-jetpack/";
     meta.hydraPlatforms = [ ];
@@ -18213,12 +18213,12 @@ final: prev:
 
   vim-oscyank = buildVimPlugin {
     pname = "vim-oscyank";
-    version = "2025-02-11";
+    version = "2025-02-28";
     src = fetchFromGitHub {
       owner = "ojroques";
       repo = "vim-oscyank";
-      rev = "f3ee79921d9c11edbd26f2c1f52df26f994467ec";
-      sha256 = "0pskfgd7ljngb2gjj0wmk9knca69kmfvqwwlxbrd6ki8qjw4igs4";
+      rev = "f0bd4d492503c6615c0804deda8416f7b735f7ed";
+      sha256 = "0mv58jxlvirr2k3iby06s0n62fn4j60mjx6vi1wxz668vpqjr5xh";
     };
     meta.homepage = "https://github.com/ojroques/vim-oscyank/";
     meta.hydraPlatforms = [ ];
@@ -18421,12 +18421,12 @@ final: prev:
 
   vim-plug = buildVimPlugin {
     pname = "vim-plug";
-    version = "2025-02-09";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "vim-plug";
-      rev = "7cadca537e5d7131fc098c2cbef6da2ad2b17f99";
-      sha256 = "1iaighddzwyzr6ap75v8nnl5li1z56rhfl2fr5zqvbb2r0wjliz3";
+      rev = "9ef7739c81233608af0c1bb103210a83e409a10f";
+      sha256 = "02zi39nik8asxmshj2g6wc961kkgx80dm7cywcjbnqm5aiwx9nn7";
     };
     meta.homepage = "https://github.com/junegunn/vim-plug/";
     meta.hydraPlatforms = [ ];
@@ -18720,12 +18720,12 @@ final: prev:
 
   vim-rails = buildVimPlugin {
     pname = "vim-rails";
-    version = "2024-09-08";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-rails";
-      rev = "d3954dfe3946c9330dc91b4fbf79ccacb2c626c0";
-      sha256 = "0b64a05vcw16amszl52whzm52wdclc42bg9wpaypd3j7fy97qxd7";
+      rev = "b0a5c76f86ea214ade36ab0b811e730c3f0add67";
+      sha256 = "1yjis1wfy5jdbs1jg9jwsinbfc9ng82cbfjpd9mcwy66gc4b1nnh";
     };
     meta.homepage = "https://github.com/tpope/vim-rails/";
     meta.hydraPlatforms = [ ];
@@ -19266,12 +19266,12 @@ final: prev:
 
   vim-startuptime = buildVimPlugin {
     pname = "vim-startuptime";
-    version = "2025-01-30";
+    version = "2025-02-18";
     src = fetchFromGitHub {
       owner = "dstein64";
       repo = "vim-startuptime";
-      rev = "9aaa3c0880e63a8934ba58a430c6139225bba238";
-      sha256 = "0hdqhj36gz34gjpl3vd7p3y7x7rdrim5wkqpwyymzc75nv65jpqi";
+      rev = "b6f0d93f6b8cf6eee0b4c94450198ba2d6a05ff6";
+      sha256 = "15kbm6g04kpjn0gxvf6k6wj2j92iz6hwaq5vrywx7wvj9n8w70ni";
     };
     meta.homepage = "https://github.com/dstein64/vim-startuptime/";
     meta.hydraPlatforms = [ ];
@@ -19657,12 +19657,12 @@ final: prev:
 
   vim-tmux-navigator = buildVimPlugin {
     pname = "vim-tmux-navigator";
-    version = "2024-12-26";
+    version = "2025-02-25";
     src = fetchFromGitHub {
       owner = "christoomey";
       repo = "vim-tmux-navigator";
-      rev = "d847ea942a5bb4d4fab6efebc9f30d787fd96e65";
-      sha256 = "1zfvy2qwrrl370p4j9hmn6pav8l6mqf2mlad8smnqjnimsa80jqj";
+      rev = "791dacfcfc8ccb7f6eb1c853050883b03e5a22fe";
+      sha256 = "1s1wbd52cfbd5ca27lr5gk6dx0xlkm2vfsg8h9r1yf39mqf0m87h";
     };
     meta.homepage = "https://github.com/christoomey/vim-tmux-navigator/";
     meta.hydraPlatforms = [ ];
@@ -20112,12 +20112,12 @@ final: prev:
 
   vim-zettel = buildVimPlugin {
     pname = "vim-zettel";
-    version = "2025-02-13";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "michal-h21";
       repo = "vim-zettel";
-      rev = "4d495dda44ad3c9379ea0b6a7fc1bd91f458e912";
-      sha256 = "11rp9frbh0a9bakgigjva1a8k5mqvrlxg7nsq27y317fimk4xnmy";
+      rev = "340ec4f47e17fdc6afbda260272b5f0c003a45d6";
+      sha256 = "057av45qqhxdgdxw6z321qqbnahzp78n81474zahzgm3lvm0nl7g";
     };
     meta.homepage = "https://github.com/michal-h21/vim-zettel/";
     meta.hydraPlatforms = [ ];
@@ -20190,12 +20190,12 @@ final: prev:
 
   vimade = buildVimPlugin {
     pname = "vimade";
-    version = "2025-01-28";
+    version = "2025-02-17";
     src = fetchFromGitHub {
       owner = "TaDaa";
       repo = "vimade";
-      rev = "0ec1bbb1b6126d73b4ed8d243e3b047abb9e52ff";
-      sha256 = "0qvl4p3wlbmm8mvnpf4yqb52xaz2dss2b47yaynjmxipxah172ws";
+      rev = "98fa309ae2b9075d37eae802171bcf198bddcf04";
+      sha256 = "0kfyaqg0x50601zi8amyz7mghxcn5zh6mp9k92p0an8p23qvmp0q";
     };
     meta.homepage = "https://github.com/TaDaa/vimade/";
     meta.hydraPlatforms = [ ];
@@ -20321,12 +20321,12 @@ final: prev:
 
   vimtex = buildVimPlugin {
     pname = "vimtex";
-    version = "2025-02-12";
+    version = "2025-02-24";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "vimtex";
-      rev = "10c6c1672919db9d0687e5cb74d613dc811b1684";
-      sha256 = "0r1ziq77nl1xa3w321xlmyahl0irq86wrzhrz8cpsk6fqs0ci1zp";
+      rev = "096a0450261abccb7944630fae66788712be46a8";
+      sha256 = "1r2bp79sqz2za2mfvgklpg4k9zdgl8f3smxa0abx33nm4wphndk6";
     };
     meta.homepage = "https://github.com/lervag/vimtex/";
     meta.hydraPlatforms = [ ];
@@ -20425,12 +20425,12 @@ final: prev:
 
   vscode-nvim = buildVimPlugin {
     pname = "vscode.nvim";
-    version = "2025-01-09";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "Mofiqul";
       repo = "vscode.nvim";
-      rev = "298c5ce4750a256ea208b72d7a472b8824ef2a49";
-      sha256 = "030bp38mvi1kxjsjhsx4f7acyw4drhbf58wjn0xrb9k1qmyx1ymq";
+      rev = "7331e8316d558e9b3f63b066e98029704f281e91";
+      sha256 = "1vxgvyhv2dj30f4sa3dbibwq8qz4bqlvdxxl799x00b0d7ghdk5v";
     };
     meta.homepage = "https://github.com/Mofiqul/vscode.nvim/";
     meta.hydraPlatforms = [ ];
@@ -20490,12 +20490,12 @@ final: prev:
 
   which-key-nvim = buildVimPlugin {
     pname = "which-key.nvim";
-    version = "2025-02-14";
+    version = "2025-02-22";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "which-key.nvim";
-      rev = "5bf7a73fe851896d5ac26d313db849bf00f45b78";
-      sha256 = "1sg1fz917vpqc99vcdp08gchlw15cndmphhm6qsjs4xhkg5jy9rc";
+      rev = "370ec46f710e058c9c1646273e6b225acf47cbed";
+      sha256 = "0am4yw7lnibgc949qvbsi4a7hqdx6gk209l5vafv5bwcvd4irwxs";
     };
     meta.homepage = "https://github.com/folke/which-key.nvim/";
     meta.hydraPlatforms = [ ];
@@ -20529,12 +20529,12 @@ final: prev:
 
   wiki-vim = buildVimPlugin {
     pname = "wiki.vim";
-    version = "2025-02-05";
+    version = "2025-02-19";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "wiki.vim";
-      rev = "19b8a0bc1cf69aa3d0c439bd1a792fa53582a7a7";
-      sha256 = "079zkvdlj9bghc7lqlfwjas60mvbrqvr3rrsv46ylpn52d8jkd15";
+      rev = "6666e3672d31ed417cd3aed02c8c80042eed25a2";
+      sha256 = "0021wjicgxxscfd61qcj5rs069khnd72250j2hgd17643bwmd1a9";
     };
     meta.homepage = "https://github.com/lervag/wiki.vim/";
     meta.hydraPlatforms = [ ];
@@ -20711,12 +20711,12 @@ final: prev:
 
   yanky-nvim = buildVimPlugin {
     pname = "yanky.nvim";
-    version = "2025-01-17";
+    version = "2025-02-21";
     src = fetchFromGitHub {
       owner = "gbprod";
       repo = "yanky.nvim";
-      rev = "d2696b30e389dced94d5acab728f524a25f308d2";
-      sha256 = "1i96w32wi7s0nnjmyrlcvbvz150ph3y51mi0v46d580rmdpj9pqs";
+      rev = "9543d4c6c537720419bccb3338c4ddd5bb6fbd44";
+      sha256 = "017v0f082pfd79q2j1naapybsmismflwdscn58mhbqh7s7mq8qk8";
     };
     meta.homepage = "https://github.com/gbprod/yanky.nvim/";
     meta.hydraPlatforms = [ ];
@@ -20738,12 +20738,12 @@ final: prev:
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "2025-02-14";
+    version = "2025-02-27";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "c46dc3997577c27d5b31e2acb85bcad760e9ab2f";
-      sha256 = "0gfq3cc9l72mnjl0pd5imq6g6dr041pijpds9g3sm8xka1kppcwf";
+      rev = "f445d7b99d049839fa536dcfb7dc893648e0f67a";
+      sha256 = "0lp5yfnc551rq8qb3cv5rjcqv46y48z80x0zp57x9q5lw7p07qjj";
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
     meta.hydraPlatforms = [ ];
@@ -20842,12 +20842,12 @@ final: prev:
 
   zenbones-nvim = buildVimPlugin {
     pname = "zenbones.nvim";
-    version = "2025-01-09";
+    version = "2025-02-16";
     src = fetchFromGitHub {
       owner = "zenbones-theme";
       repo = "zenbones.nvim";
-      rev = "9ef4241c50ea24026b732512223dbc55589ce2c4";
-      sha256 = "1cb1fj8rr764hzhf1lxciwfgl2jw81802ar1f199hl4q0k9yyj9d";
+      rev = "bc74669c7f1b35984efdfa0d531dd802b968cf2e";
+      sha256 = "01rm1ajwj7xg4c18883p3wwqz0bkjfysijkhainp92kcvf80mivw";
     };
     meta.homepage = "https://github.com/zenbones-theme/zenbones.nvim/";
     meta.hydraPlatforms = [ ];
@@ -20920,12 +20920,12 @@ final: prev:
 
   zotcite = buildVimPlugin {
     pname = "zotcite";
-    version = "2025-02-12";
+    version = "2025-02-20";
     src = fetchFromGitHub {
       owner = "jalvesaq";
       repo = "zotcite";
-      rev = "f15b2d87de0c61d490bc16806a2703cacdb63744";
-      sha256 = "1if48rchs90vg8ywarp59s6l9rni1qhzkr050g033isi73ndmrnm";
+      rev = "618d44b2478defd1898d96cc8722cc9c39bd5d50";
+      sha256 = "1r1r4nyv6lnfaafmgq6ysdbj2bs5mvvmkb5b0h40f838jbp5aix8";
     };
     meta.homepage = "https://github.com/jalvesaq/zotcite/";
     meta.hydraPlatforms = [ ];
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c88caaf98172..fb4a71f48152 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2882,10 +2882,12 @@ in
   snacks-nvim = super.snacks-nvim.overrideAttrs {
     nvimSkipModule = [
       # Requires setup call first
+      # attempt to index global 'Snacks' (a nil value)
       "snacks.dashboard"
       "snacks.debug"
       "snacks.dim"
       "snacks.git"
+      "snacks.image.convert"
       "snacks.image.image"
       "snacks.image.init"
       "snacks.image.placement"
