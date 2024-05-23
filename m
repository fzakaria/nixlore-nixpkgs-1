From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/89] glibc: 2.38-66 -> 2.38-77
Date: Thu, 23 May 2024 12:20:24 +0000
Message-ID: <313968.patch.ec0b22aff020@nixpkgs.nixlore.dev>
In-Reply-To: <313968@nixpkgs.nixlore.dev>
References: <313968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313968/commits/ec0b22aff020270725745a3c4fdbdcd98b08976d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes GLIBC-SA-2024-0005 (CVE-2024-33599), GLIBC-SA-2024-0006 (CVE-2024-33600),
GLIBC-SA-2024-0007 (CVE-2024-33601) and GLIBC-SA-2024-0008 (CVE-2024-33602).

https://sourceware.org/git/?p=glibc.git;a=blob;f=advisories/GLIBC-SA-2024-0005;h=a59596610a0ea74d905a2452fc50283dad58e115;hb=HEAD
https://sourceware.org/git?p=glibc.git;a=blob;f=advisories/GLIBC-SA-2024-0006;h=d44148d3d97bddac42450649032ebbd96b59062e;hb=HEAD
https://sourceware.org/git/?p=glibc.git;a=blob;f=advisories/GLIBC-SA-2024-0007;h=b6928fa27a69e325624b1a395ecb1bbba537ad80;hb=HEAD
https://sourceware.org/git/?p=glibc.git;a=blob;f=advisories/GLIBC-SA-2024-0008;h=d93e2a6f0bf084df419efadee2d1a48c4f9003d7;hb=HEAD
---
 .../libraries/glibc/2.38-master.patch.gz      | Bin 79225 -> 89075 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.38-master.patch.gz b/pkgs/development/libraries/glibc/2.38-master.patch.gz
index 4b9fd43a54e356bdcb15e8db256485dc238f9dba..3babd2f706dfa0403cba153ccd1afbc23549e2b1 100644
GIT binary patch
delta 10854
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
GFaQ8(3k16W

delta 927
zcmeyoo%QD{mWC~iZw>3;#(L*pb`Y?e9>4KPL(W5|%VHrRE2eOnpIYcUbxEt&L?!dG
z=B2m#=7f|6?ks%tz2NC}g@5e#ZT1w(oO0&y+xuhd?#=x(@6NqD^Y0#SwvPROBk$Vu
zY~IB?f9=hu{BOkGF;vdGwzz2ezea9{Nh~k97`INe(KXntaKFlk_bKZ~*~I#)@Kd{t
z5AAO~EOY9_F2==vD`gX;d~WnqE%aN`^h`i7Z$pc!W8c-eH<nf3J@{fp^^?yN4SQsT
ze{Ed1lOv-oFxxORthzhTV~)G|%!a;%LiwJfCb4>-eJ5xz@x5n{6SmM@tLfQvGSX)E
ztWb}0UM!OeZMyZ29y#A}T$G1PRCbndy@PXhTi(>C3;)@k5!-V=^ZVa#E5%}0a7vX#
zmX)L&WYV6?GAoEFOTy7`vMuwp!sRX;>rBOtr#(I}Cu%-F8>{BpLKcTLIoz2okxR1Y
zt>`FPr5?<EWB!a|T5IPw6fKPVda%ARR_(3Z;sB=rXX6d!fBa;aS5=#L=`H(rMD@v{
zEw}4)yn3t8R+}Y;RXGTA@&tq)>3bEXWFeELEVgqguk$+&<qU^_cVAdTf*zY>m1Z~`
zwvv=t^L~O`YYX#!dj;pT=MQq8?0@UP&fM9)zGtz>LJ5=Dt*2hwcRYI}?qK88SFv>Y
zU00S6;ZPg?D{O10Rc?Cbul_!8kEe<HHp8SXk5{$U*KCy$sXU)EMbJck$^DjDO%A#u
z?GLgW?d(m@35FP~?|IX?<jbFH*~QxD^Q-1IzMpyc+Q%0=u3P5v)?7Q7_tTr(sI=^c
z?aS(@Y^8V=fjgG6Mx`3dk5AdIF0S3aPWQ~BPa2bZ&o8;cnQ(I3-Yx#&_XD@=YI_^D
z@@3igrOYdHZhWhMx~)Gr<=pZ=(ub99$%#EbxPhafe;$ALT!Hhmd80#KrwDehcgcyH
zCB9>0cFU?;C5tA`lv@7e_rWiY3BEJsm$N+YV5m~J;qG%dl`?sA<YpnqmD;(R^B!?Y
zvS`eWn6%c5xm%fYdAi&}otmX46$-D47W3<^KHqlDqHlt}Ys8AAwe^iBubcCoSD*LM
z{JVATck@l6Cs)NkZP=PE>u9G_yvv_YzvtGuIRBcmq|ElO;W>YP{p@D^z3qTkQu>eL
zZ>HPd|NQ>`=k~Ace|~>^sr>Q1<SzMLkIsFw{r^w?|2qY9sra-ECV|q-WzlEyU5loE
tQfVr@eNHiTLDUViHS$-x$~-oI60VxzeEr<~p6_xs>@sfU|5Mah7yujJz<~e&

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 649b81980f10..90d6e0fc1c29 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.38";
-  patchSuffix = "-66";
+  patchSuffix = "-77";
   sha256 = "sha256-+4KZiZiyspllRnvBtp0VLpwwfSzzAcnq+0VVt3DvP9I=";
 in
 
@@ -60,7 +60,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.38/master && git describe
-          glibc-2.38-66-ge1135387de
+          glibc-2.38-77-gf510d75ff7
           $ git show --minimal --reverse glibc-2.38.. | gzip -9n --rsyncable - > 2.38-master.patch.gz
 
          To compare the archive contents zdiff can be used.
