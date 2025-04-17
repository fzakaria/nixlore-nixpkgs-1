From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/61] Update bioc experiment packages
Date: Thu, 17 Apr 2025 00:50:12 +0000
Message-ID: <399350.patch.182dc78f397a@nixpkgs.nixlore.dev>
In-Reply-To: <399350@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350/commits/182dc78f397add50eb3cc831542602cbc4b2a324
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.json   | 1692 ++++++++---------
 1 file changed, 846 insertions(+), 846 deletions(-)

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
index b6f8ba94080c..e30f7700a9f2 100644
--- a/pkgs/development/r-modules/bioc-experiment-packages.json
+++ b/pkgs/development/r-modules/bioc-experiment-packages.json
@@ -5,728 +5,728 @@
   "packages": {
     "ALL": {
       "name": "ALL",
-      "version": "1.49.0",
-      "sha256": "1l34qmqv1wq35vp2pxipzd2v5fxdnp5d9csbi0pbfzx4gq4g6288",
+      "version": "1.50.0",
+      "sha256": "1injii9mhbl22nmh28kcfyc1jri2fl4g8rjd6n9k5psw92n4sk56",
       "depends": ["Biobase"]
     },
     "ALLMLL": {
       "name": "ALLMLL",
-      "version": "1.47.0",
-      "sha256": "1dr890x9h94mqq733n1llwkppz6xxvms2nwnqpq735ihl7iv4h39",
+      "version": "1.48.0",
+      "sha256": "1cmxknlxw03cakif4pqk220gd2rirr8aiabal1zrdldjf1yxzw3j",
       "depends": ["affy"]
     },
     "ARRmData": {
       "name": "ARRmData",
-      "version": "1.43.0",
-      "sha256": "1pvs77rh9bgfl74br9r77klrpihryfh6yisq72cqik932cxiw8k7",
+      "version": "1.44.0",
+      "sha256": "1qrp81gwqzp1srk07yv9z5mabgad307qwwdq75h2283x8xsazs57",
       "depends": []
     },
     "ASICSdata": {
       "name": "ASICSdata",
-      "version": "1.27.0",
-      "sha256": "0jghrvgjf28lh6wbbw9708v96c98vs8p475qpmzy3fdik3hxmxda",
+      "version": "1.28.0",
+      "sha256": "06hl8l2348qi0iw9psjdyr1nybdn6syhvkwdryz5fjg4h0rdcq8r",
       "depends": []
     },
     "Affyhgu133A2Expr": {
       "name": "Affyhgu133A2Expr",
-      "version": "1.43.0",
-      "sha256": "1jsgd8zk78zqd5krx6320almsx0swwpyaqv8526jblchir4x944l",
+      "version": "1.44.0",
+      "sha256": "0kzgwd03y7mbd3q00jhj4gckjscibpmwaix4hwqg33wphj6r9akc",
       "depends": []
     },
     "Affyhgu133Plus2Expr": {
       "name": "Affyhgu133Plus2Expr",
-      "version": "1.41.0",
-      "sha256": "1xw6pyni4961z29vkl4kxfhm62j55w8w9jnv50lz6ypy0d8lphg7",
+      "version": "1.42.0",
+      "sha256": "058yr752x88hcvm1wm8wp44q3j90kpih8p23l7l724pgn4i4wcj6",
       "depends": []
     },
     "Affyhgu133aExpr": {
       "name": "Affyhgu133aExpr",
-      "version": "1.45.0",
-      "sha256": "0j41z5s7di7qn229n83479vckrazrdvripwidkrki37icxgfa44k",
+      "version": "1.46.0",
+      "sha256": "0n8fz2rj39ksmc7abipk8az7rj1n5szcam428xfq6yhv1wsgp71r",
       "depends": []
     },
     "AffymetrixDataTestFiles": {
       "name": "AffymetrixDataTestFiles",
-      "version": "0.45.0",
-      "sha256": "1dnlqfczcykqvpf7sa9j7xi7qc1y3s8lxy8k3l93sci97zwf7gsf",
+      "version": "0.46.0",
+      "sha256": "0yrx665h1g9inbkh41k2vv1b2iq4gfd52lza08i9mh0lbnzkmwvb",
       "depends": []
     },
     "Affymoe4302Expr": {
       "name": "Affymoe4302Expr",
-      "version": "1.45.0",
-      "sha256": "0b7y9ygvlqwdiibnjk7k71krnhyahqrlij2xc5jkln99g0yvphf7",
+      "version": "1.46.0",
+      "sha256": "0zbd52f197w9q5pk1r3ircj7plr03pmwdgwa872niv9sigj422b3",
       "depends": []
     },
     "AmpAffyExample": {
       "name": "AmpAffyExample",
-      "version": "1.47.0",
-      "sha256": "1wgcldxq0cg7zbxgcl6cmwa70xdznjdpq554a6a76y48gldb0xbz",
+      "version": "1.48.0",
+      "sha256": "06v3gad3v9kld8dzynd8d34rqvvflrv5whg3b1fynvaycfxlsv7r",
       "depends": ["affy"]
     },
     "AneuFinderData": {
       "name": "AneuFinderData",
-      "version": "1.35.0",
-      "sha256": "0jc2zd5wbk2ydbl6npkfm64gyxvfshlw4p7rvzm3kc9ddwdrcdxh",
+      "version": "1.36.0",
+      "sha256": "0yz0rxkhrkq1na3vs6z4ayy5pxz9d48k9c160yi42xn8ag0mza8p",
       "depends": []
     },
     "AshkenazimSonChr21": {
       "name": "AshkenazimSonChr21",
-      "version": "1.37.0",
-      "sha256": "1b7zb1kqzfl9cgla6jdm2227kvlw0sb5wz0p2mkxav6z0bijzwkv",
+      "version": "1.38.0",
+      "sha256": "0xrssw5s9zlq3xmyjgs91zgz2wramdmdyk99qzvmjz459jmn12k8",
       "depends": []
     },
     "AssessORFData": {
       "name": "AssessORFData",
-      "version": "1.25.1",
-      "sha256": "07jni8dw97sajr1y28dkm7bhbwkdqd12vkkpr86gyl4g6xya7fn8",
+      "version": "1.26.0",
+      "sha256": "1hysxgvm60crlnlyl99m5y92sdwn95f6ba740mxkv7j14dva3gdq",
       "depends": ["DECIPHER", "RSQLite"]
     },
     "BeadArrayUseCases": {
       "name": "BeadArrayUseCases",
-      "version": "1.45.1",
-      "sha256": "055iilzwci6rqghdwag2p1ajkkb28wl36pbdk80lb7mb1ssac211",
+      "version": "1.46.0",
+      "sha256": "0126j6m1y5v6mcvlgwivfsdlfcl65p7bbah0kwhaiklb3ffq8dwi",
       "depends": ["GEOquery", "beadarray", "limma"]
     },
     "BeadSorted_Saliva_EPIC": {
       "name": "BeadSorted.Saliva.EPIC",
-      "version": "1.15.0",
-      "sha256": "0nc3gf80w5ngvknn3cmakx9kl8gbbjypx8992r1q0bcprrqc0dya",
+      "version": "1.16.0",
+      "sha256": "0gicf5c5nq7al0zr803wn23jgjgqg7gij88s9zqsbx969khm26xc",
       "depends": ["ExperimentHub", "minfi"]
     },
     "BioImageDbs": {
       "name": "BioImageDbs",
-      "version": "1.15.0",
-      "sha256": "1n55x2l3q8pl2n7md5c5j0rmqn07py5ywwl55fwjlm0ablp0hcla",
+      "version": "1.16.0",
+      "sha256": "0dsky9wm7gjs685rsgz7wgzmr4v4q9y1pin9z1paix0ja571acnj",
       "depends": ["AnnotationHub", "EBImage", "ExperimentHub", "animation", "einsum", "filesstrings", "magick", "magrittr", "markdown", "rmarkdown"]
     },
     "BioPlex": {
       "name": "BioPlex",
-      "version": "1.13.0",
-      "sha256": "0vsbbkn7j7kl5yqi161fk592701c5dpqc63nai8g7xx8s8yzg60c",
+      "version": "1.14.0",
+      "sha256": "0g7vjzvmgn55acrxhnzhxqyzhknxccai5cfrkk386bxy8f59mskg",
       "depends": ["BiocFileCache", "GEOquery", "GenomeInfoDb", "GenomicRanges", "SummarizedExperiment", "graph"]
     },
     "BloodCancerMultiOmics2017": {
       "name": "BloodCancerMultiOmics2017",
-      "version": "1.27.1",
-      "sha256": "14kmnbrq9xkjlc5346n4ydgpfi6qh45dr2xk6rwc2p0sym6yzngp",
+      "version": "1.28.0",
+      "sha256": "1cmaa05jd8q3jrfiln21rig8zp0nb9lqcya8g8dxp38nimfm38v5",
       "depends": ["Biobase", "DESeq2", "RColorBrewer", "SummarizedExperiment", "beeswarm", "devtools", "dplyr", "ggdendro", "ggplot2", "glmnet", "gtable", "ipflasso", "reshape2", "scales", "survival", "tibble"]
     },
     "CCl4": {
       "name": "CCl4",
-      "version": "1.45.0",
-      "sha256": "0nplbfmszg33wkdfb02rj1jhrwrg0l6hqik642s4dchf607gv44h",
+      "version": "1.46.0",
+      "sha256": "1ba6j2sr8dg31nd81h5ywr2yadma1j5dyvnak6nszk1raz8g86ji",
       "depends": ["Biobase", "limma"]
     },
     "CLL": {
       "name": "CLL",
-      "version": "1.47.0",
-      "sha256": "1ynpjcdyiyvxd1m64034japw91rxqfx5yfn1y2ikiy38b04kabkv",
+      "version": "1.48.0",
+      "sha256": "175wa7n508a756gvrsv6yvk4ycq36lxfkj67wjw61sib959i6k59",
       "depends": ["Biobase", "affy"]
     },
     "CLLmethylation": {
       "name": "CLLmethylation",
-      "version": "1.27.0",
-      "sha256": "106371x9pn24zjjbkmspgjb8s49yz30x7hpd7ybr521mzvqdj0dz",
+      "version": "1.28.0",
+      "sha256": "1jfhvf4jr170rxav7hhz2k1jp7qmbm3qmv9jg9sc61rpdl7b2jb9",
       "depends": ["ExperimentHub", "SummarizedExperiment"]
     },
     "COHCAPanno": {
       "name": "COHCAPanno",
-      "version": "1.43.0",
-      "sha256": "17iqrh1lmichlzdq09rhrprwgaf80dbg96vsphy8g7bp8jwwf5xp",
+      "version": "1.44.0",
+      "sha256": "057jfvf7zzfwprf4932vbdwabwvmw4l4igl5jxkkpf7069dnmivy",
       "depends": []
     },
     "CONFESSdata": {
       "name": "CONFESSdata",
-      "version": "1.35.0",
-      "sha256": "1k8xc1wadgq8yqx97a0qsbsfz38g5hm8j0ky80a718r21m72708g",
+      "version": "1.36.0",
+      "sha256": "1gjdn253gkbik2mj6i70qa7fkzhdz5v0vpban4y5v2657v8xhjnb",
       "depends": []
     },
     "COPDSexualDimorphism_data": {
       "name": "COPDSexualDimorphism.data",
-      "version": "1.43.0",
-      "sha256": "1nipz4f55znfg4v9f8jygdshpjzzfaar17a6zfazj0dhw3cmlyd3",
+      "version": "1.44.0",
+      "sha256": "08cv21mxyfa0l66gpmcqznf7ll5l0kfclq3abbah9kriqbgqzhng",
       "depends": []
     },
     "COSMIC_67": {
       "name": "COSMIC.67",
-      "version": "1.43.0",
-      "sha256": "0g2k4632rl1j2g2vbj8cncgz09a60bdaym2hakff5wsfr649w2s2",
+      "version": "1.44.0",
+      "sha256": "0636ha65iw9x74zqnjrrgzm0fbdnc1y89s9ndx033nz3pxcznny7",
       "depends": ["GenomicRanges", "SummarizedExperiment", "VariantAnnotation"]
     },
     "CRCL18": {
       "name": "CRCL18",
-      "version": "1.27.0",
-      "sha256": "1yb8s8lpvv5ix3y8g97zmgwdq6mdpvhpgc73fqwx600af5l2qwkz",
+      "version": "1.28.0",
+      "sha256": "0dwbir9whh2jcji17h0sv6hj0b687jmijgbsaj9zrchgw9q99k8z",
       "depends": ["Biobase"]
     },
     "CardinalWorkflows": {
       "name": "CardinalWorkflows",
-      "version": "1.39.0",
-      "sha256": "0gr7z1xcd92mqxwiid1bs9annp0rjkh8rc5s6l952k7w0nm8sch8",
+      "version": "1.40.0",
+      "sha256": "06x5ibjg2sfivadfp78z8crgbvm2g2hl8s25n38nip13zqrrjzmp",
       "depends": ["Cardinal"]
     },
     "CellMapperData": {
       "name": "CellMapperData",
-      "version": "1.33.0",
-      "sha256": "1yjc6mp543rfyvnd8z7li5k5f8wfxhq2xhrw4izsxvvh5ckyw3rd",
+      "version": "1.34.0",
+      "sha256": "0fgqk8knkyl4136h1dijzvigxsszd44iaaaajyf3r242zf632bsq",
       "depends": ["CellMapper", "ExperimentHub"]
     },
     "ChAMPdata": {
       "name": "ChAMPdata",
-      "version": "2.39.0",
-      "sha256": "0bybz4k1fgipididfzai54z1gpq69abpfmmb02ban9p9b84xrx8i",
+      "version": "2.40.0",
+      "sha256": "04jadwwf4nl2rw9qml4yxflmg9ixglcyz7s1sbw465brfxk8n7m8",
       "depends": ["BiocGenerics", "GenomicRanges"]
     },
     "ChIPXpressData": {
       "name": "ChIPXpressData",
-      "version": "1.45.0",
-      "sha256": "0qj67plizhxd2w9ybz73zv6ssf5h174gz3ycrabr8ivkih61p92l",
+      "version": "1.46.0",
+      "sha256": "0fd1vsfnmwi0inp4lanl5yfhx7phz0qbldx8gjlwrv5rmdz0wigg",
       "depends": ["bigmemory"]
     },
     "ChIPexoQualExample": {
       "name": "ChIPexoQualExample",
-      "version": "1.31.0",
-      "sha256": "0dzy7g6frl6jgadz5ahvcmwm4iv1k5sgfsmfkvd7flrvkslwrimz",
+      "version": "1.32.0",
+      "sha256": "0lj9nasicx2xlc9kfc1v05x8qkaphqdcs7arzlzk903zhxrna23h",
       "depends": []
     },
     "ChimpHumanBrainData": {
       "name": "ChimpHumanBrainData",
-      "version": "1.45.0",
-      "sha256": "1jskpickyd7789h2srzlhn7jw83zcpmbb55brrmjwb28hr3ignq4",
+      "version": "1.46.0",
+      "sha256": "0y191q4smghm1dyz6aa0l1r9v6sx4rh5jd1ds838bff6awqcfa4k",
       "depends": ["affy", "hexbin", "limma", "qvalue", "statmod"]
     },
     "CluMSIDdata": {
       "name": "CluMSIDdata",
-      "version": "1.23.0",
-      "sha256": "1xg9rxdwifzbrsa1czydgcawp7h6fnk2z49krbqixjwm43icwx6j",
+      "version": "1.24.0",
+      "sha256": "040hxr06brrh4i896h2glwdf0k0qc017qjv15z47bh32p9avgxl3",
       "depends": []
     },
     "CoSIAdata": {
       "name": "CoSIAdata",
-      "version": "1.7.0",
-      "sha256": "0mbicvcn5p6jjd2n522hx6zcib2achay5c4f0k101blsv8v0bilc",
+      "version": "1.8.0",
+      "sha256": "1llqrinkff3apqjzb60ccnhay8s16jgf11k5yk74vxvd55rxaikr",
       "depends": ["ExperimentHub"]
     },
     "ConnectivityMap": {
       "name": "ConnectivityMap",
-      "version": "1.43.0",
-      "sha256": "16j4jhqlibipms2pq52g0lkpj2ardlc46i4ka6mz1fay8791mi5w",
+      "version": "1.44.0",
+      "sha256": "0h0rqw7dxqrcbjcjfipksryy0xgxr0l9952x4iamz42ggiaj5fwd",
       "depends": []
     },
     "CopyNeutralIMA": {
       "name": "CopyNeutralIMA",
-      "version": "1.25.0",
-      "sha256": "1r6vnqwk48kn4jfr9c820zy1637v16daifdxc3c3s861n4m6i5fb",
+      "version": "1.26.0",
+      "sha256": "1z24f0321l70m322zbbxyz0vyphy90wrq8qnd8wzxkbn6acfrz9y",
       "depends": ["ExperimentHub", "Rdpack"]
     },
     "CopyhelpeR": {
       "name": "CopyhelpeR",
-      "version": "1.39.0",
-      "sha256": "1a9ckxn36c677d6vb0a6c2j2ibivi9clwsbkcn8z4cw8r2gihns0",
+      "version": "1.40.0",
+      "sha256": "1yxnlrf7qcnk4y37w8vshfvbhw4jirplk75k5zlnqb7y18gff7pd",
       "depends": []
     },
     "CytoMethIC": {
       "name": "CytoMethIC",
-      "version": "1.3.3",
-      "sha256": "0l9x6i47b9m2d6xyi8is8s2myhzb5y20i37xlpx24b8a2ddwqmc0",
+      "version": "1.4.0",
+      "sha256": "1s1f73izbc1a15ssi5x98n71q7bwr1ifj5x4v3p5zxbpx6md62ma",
       "depends": ["BiocManager", "BiocParallel", "ExperimentHub", "sesame", "sesameData"]
     },
     "DAPARdata": {
       "name": "DAPARdata",
-      "version": "1.37.0",
-      "sha256": "0wckivznvlpb79rmra7ws92649lkjfwnv6c92qkqa8r6f750k0lk",
+      "version": "1.38.0",
+      "sha256": "0ccrnkk1j71nx0dv259vcqb25f6nygcsr68vvk6xmyp7ravrqkmh",
       "depends": ["MSnbase"]
     },
     "DExMAdata": {
       "name": "DExMAdata",
-      "version": "1.15.0",
-      "sha256": "0pr4nd6f9n1wv5njp7zxd6g53qqdbdahyrm3bz4v1v4ijnb12bif",
+      "version": "1.16.0",
+      "sha256": "0x11gsn03kkpmdlqzf28ld8zlrah25znsd61gynvzidv69s9mv51",
       "depends": ["Biobase"]
     },
     "DLBCL": {
       "name": "DLBCL",
-      "version": "1.47.0",
-      "sha256": "1ragqxlpq79vvpi2m7fqj6qkyvgn0wrv98ga6qirbcxawjfx1w4x",
+      "version": "1.48.0",
+      "sha256": "0z7x42ndvjwq3ir25fqwfkbnsncwiavm2lrw1h5zcnwp86ashg19",
       "depends": ["Biobase", "graph"]
     },
     "DMRcatedata": {
       "name": "DMRcatedata",
-      "version": "2.25.0",
-      "sha256": "1rxab8n4095rp3jglbpb9w4k1g8rvb4j6a9ac1dbz76dlwjb1ag9",
+      "version": "2.26.0",
+      "sha256": "1aqfcg0smcgpki0xaifd6rh0pah7mfrsf6ncv7rq44bwyi7hj920",
       "depends": ["ExperimentHub", "GenomicFeatures", "Gviz", "IlluminaHumanMethylation450kanno_ilmn12_hg19", "IlluminaHumanMethylationEPICanno_ilm10b4_hg19", "plyr", "readxl", "rtracklayer"]
     },
     "DNAZooData": {
       "name": "DNAZooData",
-      "version": "1.7.0",
-      "sha256": "1kl2ki8s8qi6lhbsyldbi4z57yf26ajvq1ivd32bm03s4c0hhqr3",
+      "version": "1.8.0",
+      "sha256": "1kp79mnlqa32w8ackk7vcidjcr1vkiq9r0w21h6x2f1641qc8ihj",
       "depends": ["BiocFileCache", "HiCExperiment", "S4Vectors", "rjson"]
     },
     "DeSousa2013": {
       "name": "DeSousa2013",
-      "version": "1.43.0",
-      "sha256": "0mhrkyk12qrxgmb2zp67ysacn4f1yplaw62087r7wj8y8pz2v0nx",
+      "version": "1.44.0",
+      "sha256": "0cyk7xvl11v0mw2ydzcx88zpf9ns0ah57mx1im35pyig563gdwfl",
       "depends": ["AnnotationDbi", "Biobase", "ConsensusClusterPlus", "ROCR", "affy", "cluster", "frma", "frmaTools", "gplots", "hgu133plus2_db", "hgu133plus2frmavecs", "pamr", "rgl", "siggenes", "survival", "sva"]
     },
     "DonaPLLP2013": {
       "name": "DonaPLLP2013",
-      "version": "1.45.0",
-      "sha256": "10lmzs4fq0jhmjnwbv9clmssz3pcs4n5219y5a61v1z2zjn87hma",
+      "version": "1.46.0",
+      "sha256": "06qhvnd0b33695ps94k3zf0bg1kil65f8bzwwlrcfd029grjz2ah",
       "depends": ["EBImage"]
     },
     "DropletTestFiles": {
       "name": "DropletTestFiles",
-      "version": "1.17.0",
-      "sha256": "1r36pbwqh53xybphq9p637zpkpz3h00i6gfy1n1hriz3k1m0fni5",
+      "version": "1.18.0",
+      "sha256": "0h0c85j70d78hk6y5fpjvibxg0pd4zzb6ggahbwxyf1q9yfw4dj3",
       "depends": ["AnnotationHub", "ExperimentHub", "S4Vectors"]
     },
     "DrugVsDiseasedata": {
       "name": "DrugVsDiseasedata",
-      "version": "1.43.0",
-      "sha256": "06v8cyhj7f9nqclz8a3150718q7lmg9ccys40v40ivqgdvkgzsg5",
+      "version": "1.44.0",
+      "sha256": "1w7fabfgw8qq93gk38xi8rsrhkp0ls7a28ih3knbrhf9smv23i30",
       "depends": []
     },
     "DuoClustering2018": {
       "name": "DuoClustering2018",
-      "version": "1.25.0",
-      "sha256": "1gs714ddcysrcmchb3m4xsk7v08pjb93x21az04k9chavmbnjh9b",
+      "version": "1.26.0",
+      "sha256": "0rip26z3ghh04cfnfzydql3fsyv2l0njr35jk57bkh78aac5a8mm",
       "depends": ["ExperimentHub", "dplyr", "ggplot2", "ggthemes", "magrittr", "mclust", "purrr", "reshape2", "tidyr", "viridis"]
     },
     "DvDdata": {
       "name": "DvDdata",
-      "version": "1.43.0",
-      "sha256": "1z8lq3nwsf6dhbb1s2r7rw2c4dg1raxd0gnn9wvms8mw4yd64hcs",
+      "version": "1.44.0",
+      "sha256": "0q2yc85imjjrnpm6dfs7g0dgwbhkgngbw8vpiasqnfh1srg17sx2",
       "depends": []
     },
     "EGSEAdata": {
       "name": "EGSEAdata",
-      "version": "1.35.0",
-      "sha256": "0lyixfp44l29v1rmjpl5vls92zmjwkfx55mr7rf6hlslvapj7w01",
+      "version": "1.36.0",
+      "sha256": "16f3ydgfds4pkr5wgrw5zqwlcr6fnzs353q9nha92gd7jh7v0a5q",
       "depends": []
     },
     "ELMER_data": {
       "name": "ELMER.data",
-      "version": "2.31.0",
-      "sha256": "1c2wbnsdm924723xax2nmx7ym3bc9y8bwyk1x5264y7dwhmaywxc",
+      "version": "2.32.0",
+      "sha256": "1xb5lp438c81h5j47j6gphyhhh432a4i3p2q7vsypaqa0j3m3aca",
       "depends": ["GenomicRanges"]
     },
     "EatonEtAlChIPseq": {
       "name": "EatonEtAlChIPseq",
-      "version": "0.45.0",
-      "sha256": "0aaxbhda27fknpyl4c5i5i6r8b9is2ljajkdkqmimf7mqa86vsii",
+      "version": "0.46.0",
+      "sha256": "1ndxjf59py2zk9zfprc1dn1m7m6s2sahy7wmwmn53dchkpann1nb",
       "depends": ["GenomicRanges", "ShortRead", "rtracklayer"]
     },
     "EpiMix_data": {
       "name": "EpiMix.data",
-      "version": "1.9.0",
-      "sha256": "17lsb6mkhghgp2v9pi5qvq9d7j9zx73dq9y3ksz7d2d2bgdxmgd6",
+      "version": "1.10.0",
+      "sha256": "0yhb1i5mzgp3yqjzmiwym4w0lpf11hiyv38jlcivnig96k3v12cg",
       "depends": ["ExperimentHub"]
     },
     "EpipwR_data": {
       "name": "EpipwR.data",
-      "version": "1.1.0",
-      "sha256": "1kh88ybzyqjkcgiyzs7jb03snfbjygf7flbd83h2qh58x614yvxk",
+      "version": "1.2.0",
+      "sha256": "0xcc8in0dbrhcv65s79pcc4bdyyyl7p0cxf31677j7asj6xl0282",
       "depends": ["ExperimentHub"]
     },
     "FANTOM3and4CAGE": {
       "name": "FANTOM3and4CAGE",
-      "version": "1.43.0",
-      "sha256": "1g7qjp43xhsydcdyi9ibllxna7wlmrl6sqn1qxkdb0b0h6bv3qqn",
+      "version": "1.44.0",
+      "sha256": "08m8s91j91apizqrlyzn7nlhbbnhpmfkn9rd2949wylgv2v9068h",
       "depends": []
     },
     "FIs": {
       "name": "FIs",
-      "version": "1.35.0",
-      "sha256": "0d6lz07a6a4sfl7mal7aa00r8lkf0dfrgjdryjzpv5z75kbchc0m",
+      "version": "1.36.0",
+      "sha256": "1smy1pa6pahrirglqr8v4qrmlz922b7px2w958wzq3gnvqfvajlm",
       "depends": []
     },
     "FieldEffectCrc": {
       "name": "FieldEffectCrc",
-      "version": "1.17.0",
-      "sha256": "18ic344w2wdz8mish7scbkl1g991ldijh9ls8zwgv6n72d689ra8",
+      "version": "1.18.0",
+      "sha256": "0ff80h20jqw58h19c0z8pcj7bv3wf5dxzg49pv5hc7kv5z5whx23",
       "depends": ["AnnotationHub", "BiocStyle", "DESeq2", "ExperimentHub", "RUnit", "SummarizedExperiment"]
     },
     "Fletcher2013a": {
       "name": "Fletcher2013a",
-      "version": "1.43.0",
-      "sha256": "05fg9kyyap6xvmb624sgkwjnxylk3hkfp37ybxyzai93qnyl19da",
+      "version": "1.44.0",
+      "sha256": "18al9yfzbc4y484wd05qa2syscnmh9l01jv0cxy1z91j89jrc5ah",
       "depends": ["Biobase", "VennDiagram", "gplots", "limma"]
     },
     "Fletcher2013b": {
       "name": "Fletcher2013b",
-      "version": "1.43.0",
-      "sha256": "09z45sdhqklxix9ffwkjnrw5q0sc9isjf1kz9cywnyfmaz0sq8fc",
+      "version": "1.44.0",
+      "sha256": "08zq3msnx1x9digdjfzp5i6syn1a48vkpx7xc99k1vrpxnx1ibpx",
       "depends": ["Fletcher2013a", "RColorBrewer", "RTN", "RedeR", "igraph"]
     },
     "FlowSorted_Blood_450k": {
       "name": "FlowSorted.Blood.450k",
-      "version": "1.45.0",
-      "sha256": "12mxyqqk8z2alpyr6z30brvyj477ax06qb4jdm1fymg5q478pxv0",
+      "version": "1.46.0",
+      "sha256": "0g3rg40b8dq1yfd9vf1xdy4gd4v8br23narzmb7ig41bh3f02r3y",
       "depends": ["minfi"]
     },
     "FlowSorted_Blood_EPIC": {
       "name": "FlowSorted.Blood.EPIC",
-      "version": "2.11.0",
-      "sha256": "18kfd15yacill0d86kb5vb9rs197h2m80w3zw9azl72m8s99xm81",
+      "version": "2.12.0",
+      "sha256": "10px019pf3wcgwxi29xmh48smf9609caz0yvpy7pdmqf266vakkh",
       "depends": ["AnnotationHub", "ExperimentHub", "S4Vectors", "SummarizedExperiment", "genefilter", "minfi", "nlme", "quadprog"]
     },
     "FlowSorted_CordBlood_450k": {
       "name": "FlowSorted.CordBlood.450k",
-      "version": "1.35.0",
-      "sha256": "1dhnm74alxlbnpvijq8n1g08401w144vz2611kmk7484awmx5whm",
+      "version": "1.36.0",
+      "sha256": "0i0y0ld1hwgz5v3xiga4b70f3n4q2vpnzch5l46iw45bbp52j04y",
       "depends": ["minfi"]
     },
     "FlowSorted_CordBloodCombined_450k": {
       "name": "FlowSorted.CordBloodCombined.450k",
-      "version": "1.23.0",
-      "sha256": "05ks4v11dwh3y2jacdk183hcqljhxpks3aqs8y893gp7gxysb9mj",
+      "version": "1.24.0",
+      "sha256": "07k94xxll83f1y6m8ydhhjsl4alya65fgxh2dj13p1307fiyrcnl",
       "depends": ["AnnotationHub", "ExperimentHub", "IlluminaHumanMethylation450kanno_ilmn12_hg19", "IlluminaHumanMethylationEPICanno_ilm10b4_hg19", "SummarizedExperiment", "minfi"]
     },
     "FlowSorted_CordBloodNorway_450k": {
       "name": "FlowSorted.CordBloodNorway.450k",
-      "version": "1.33.0",
-      "sha256": "1ffvms0l6cl6i4yipz2i06bb3zmmqv8fwbw8n49gfxixvbqqbjni",
+      "version": "1.34.0",
+      "sha256": "1q36agfxawfbyb4x1lyw9mk880w2ankfvxlqacnqfswj75jfyghc",
       "depends": ["minfi"]
     },
     "FlowSorted_DLPFC_450k": {
       "name": "FlowSorted.DLPFC.450k",
-      "version": "1.43.0",
-      "sha256": "0wcgi004fp7cn6r62s72hvvx7kfqzjababikaqamzv3q6gg1sf8g",
+      "version": "1.44.0",
+      "sha256": "10mrhbsh1kc65lnihx5hs4w0xhjymkvcfp3bciaql2wkpbd5pxhc",
       "depends": ["minfi"]
     },
     "GIGSEAdata": {
       "name": "GIGSEAdata",
-      "version": "1.25.0",
-      "sha256": "171q8rlvkb66dwi9vzyip6cjxjjrvwq08qp9nrglzzjxq6qcs7px",
+      "version": "1.26.0",
+      "sha256": "0gnpp2d20gciaflf76bx342gc55vbp1ih3plkmcgls39xp9rf2xa",
       "depends": []
     },
     "GSBenchMark": {
       "name": "GSBenchMark",
-      "version": "1.27.0",
-      "sha256": "179gcqplp243zqy96w4bz6sbzh685a3brckg7gjfzwym7x8xglc8",
+      "version": "1.28.0",
+      "sha256": "0ynhy6275pqxy9akl2g14mzma2i6j3pfwap9gahjdgsnchnh2aqn",
       "depends": []
     },
     "GSE103322": {
       "name": "GSE103322",
-      "version": "1.13.0",
-      "sha256": "0j2ma53m5p4md68bnw74wl9xa4j20a4hazwwm21g4f0gydr9zn6m",
+      "version": "1.14.0",
+      "sha256": "04gcpfqrm17x79fl0m6vws9gx2qvwyyshj1z2zzbwhw59j1kfn15",
       "depends": ["Biobase", "GEOquery"]
     },
     "GSE13015": {
       "name": "GSE13015",
-      "version": "1.15.0",
-      "sha256": "0n2zp0g4msarjr79b233mg9gw9f0nhvxrr9m3iivq44ychciiy2n",
+      "version": "1.16.0",
+      "sha256": "090nld7pbh1chmaldqhnp69l746sr8q5nkf9rkyrymx1182dxzsw",
       "depends": ["Biobase", "GEOquery", "SummarizedExperiment", "preprocessCore"]
     },
     "GSE159526": {
       "name": "GSE159526",
-      "version": "1.13.0",
-      "sha256": "03xi37q8wq7wapjkrf5gv29wgvs0knll60mcdrsjjckbc3mrdx5g",
+      "version": "1.14.0",
+      "sha256": "0k3l0w0lx0ihdzz19bw7jdnnn2s25xzc7hz9jdr12i5pm9drv393",
       "depends": []
     },
     "GSE62944": {
       "name": "GSE62944",
-      "version": "1.35.0",
-      "sha256": "08p1vv2xfpk9n4f7nkm3g9x3sawa09pzvdlwg1zlki9jas1lf78z",
+      "version": "1.36.0",
+      "sha256": "1fal54s9vmbammrvhifyw9l7fr8qb4nf2hnbanwkvfjwnhvkjqfn",
       "depends": ["Biobase", "GEOquery"]
     },
     "GSVAdata": {
       "name": "GSVAdata",
-      "version": "1.43.1",
-      "sha256": "189sbvvr8jpxxv1jrz4fx2xgskq952b94asrjxxr2axz38aqrhbd",
+      "version": "1.44.0",
+      "sha256": "15bx31s5w13asiwz4dsrr6ywpfjspxk0sz1vrdr9js87dd5bpqhx",
       "depends": ["Biobase", "GSEABase", "SummarizedExperiment", "hgu95a_db"]
     },
     "GWASdata": {
       "name": "GWASdata",
-      "version": "1.45.0",
-      "sha256": "1pphgyd5n5dq2gw5khnxxbfvwsir2558fj2qz9x38c9r24idfs7x",
+      "version": "1.46.0",
+      "sha256": "0vpx20q4wl6m47yy8gcqzxam0fmhgk16vpm093900lc6xca9hbl9",
       "depends": ["GWASTools"]
     },
     "GenomicDistributionsData": {
       "name": "GenomicDistributionsData",
-      "version": "1.15.0",
-      "sha256": "0r4q2dgq07sv7w2pabbcqmzc671y24jxj0jrqjchr86l2iwjw39d",
+      "version": "1.16.0",
+      "sha256": "1m44ip31yhsqbf8jn9j8kbcrzrmz682gcjyr27350rifkvflp18j",
       "depends": ["AnnotationFilter", "AnnotationHub", "BSgenome", "ExperimentHub", "GenomeInfoDb", "GenomicFeatures", "GenomicRanges", "data_table", "ensembldb"]
     },
     "GeuvadisTranscriptExpr": {
       "name": "GeuvadisTranscriptExpr",
-      "version": "1.35.0",
-      "sha256": "190i627mhlz7sv2awc2irqjy5adyvrv0h2pnxbrcnpxmnxdb1lns",
+      "version": "1.36.0",
+      "sha256": "1m7sgv73sjz784mv895546i8mb6mk8aqvbmy3iy35b8a13bxrgq3",
       "depends": []
     },
     "HCAData": {
       "name": "HCAData",
-      "version": "1.23.1",
-      "sha256": "10fgb6f4lqmxbn970mjwr68l108hhlyizh4gm98nahj58499kcgk",
+      "version": "1.24.0",
+      "sha256": "0wl6js48wpbi7vsmk4d85lk06yg0ws5qp0ilbycsd67paim450hc",
       "depends": ["AnnotationHub", "ExperimentHub", "HDF5Array", "SingleCellExperiment"]
     },
     "HCATonsilData": {
       "name": "HCATonsilData",
-      "version": "1.5.0",
-      "sha256": "0bnfdsg658pcnryig60gc4775bl15fmhdafbx6w4arlr941y4y50",
+      "version": "1.6.0",
+      "sha256": "0k5pj1jikmymm6khsd4dbfwbwvg1pakdlzy80x2bc391862gmn00",
       "depends": ["ExperimentHub", "HDF5Array", "S4Vectors", "SingleCellExperiment", "SpatialExperiment", "SummarizedExperiment", "base64enc", "htmltools", "rmarkdown"]
     },
     "HD2013SGI": {
       "name": "HD2013SGI",
-      "version": "1.47.0",
-      "sha256": "17n7yjpmjpcyibc8ln3qyyfjs0dhjccjpr4lhib16767w6d6cs5l",
+      "version": "1.48.0",
+      "sha256": "06lhjz7krn9481y2nw6bf2zdyr01af304h7wfkk38cppbdk530jj",
       "depends": ["EBImage", "LSD", "RColorBrewer", "geneplotter", "gplots", "limma", "splots", "vcd"]
     },
     "HDCytoData": {
       "name": "HDCytoData",
-      "version": "1.27.0",
-      "sha256": "09a7dn1lnrryrdh40gdyqd1axqdwq2kh11zwk8xg2sip0r33vrdl",
+      "version": "1.28.0",
+      "sha256": "1sc3zxks8p6vbmdv65i65018km118rg1qjhpyfyg0ww5vv9p6hhf",
       "depends": ["ExperimentHub", "SummarizedExperiment", "flowCore"]
     },
     "HEEBOdata": {
       "name": "HEEBOdata",
-      "version": "1.45.0",
-      "sha256": "176bxzwpvpi0907crkpxqla7vrfyc3lghp93wdhk21hjyaaifryi",
+      "version": "1.46.0",
+      "sha256": "0lnacy70q33k0fr67jbwn597dh2fzdxnr6pg9b0xry8n5bj8sk4a",
       "depends": []
     },
     "HIVcDNAvantWout03": {
       "name": "HIVcDNAvantWout03",
-      "version": "1.47.0",
-      "sha256": "1cw262vk57pk8i4wc9caz9alqk4lcja220gz2kbipsfb6bxwxhrw",
+      "version": "1.48.0",
+      "sha256": "0yjpl0y7pmcaqhfq06axignhx421madppyn2rff8xhf27ikz3lqd",
       "depends": []
     },
     "HMP16SData": {
       "name": "HMP16SData",
-      "version": "1.27.0",
-      "sha256": "0cvm1pmx44pf0c51ld3xs30s4377jirn9mhhnwlsghjhvd4vn295",
+      "version": "1.28.0",
+      "sha256": "1bji8wz09k7lvmk3b2dka4ds18a7y7gv3v09yzacvm0q16dqz5hj",
       "depends": ["AnnotationHub", "ExperimentHub", "S4Vectors", "SummarizedExperiment", "assertthat", "dplyr", "kableExtra", "knitr", "magrittr", "readr", "stringr", "tibble"]
     },
     "HMP2Data": {
       "name": "HMP2Data",
-      "version": "1.21.0",
-      "sha256": "0dp966jsr0bg3x8vlr8ghrf08rlm9yx905qfcrkbg7sys9kfr1py",
+      "version": "1.22.0",
+      "sha256": "1v226ysyjfp248bgqdrh4br8g9pb4q5nzblzs8fz1hqny3znj7x3",
       "depends": ["AnnotationHub", "ExperimentHub", "MultiAssayExperiment", "S4Vectors", "SummarizedExperiment", "assertthat", "data_table", "dplyr", "kableExtra", "knitr", "magrittr", "phyloseq", "readr"]
     },
     "HSMMSingleCell": {
       "name": "HSMMSingleCell",
-      "version": "1.27.0",
-      "sha256": "09jz6a4gjh2dwiff5qz59y6x5fc82jdqhjc43bldrc1hqvs4g39s",
+      "version": "1.28.0",
+      "sha256": "04r3y0c3i5b6cz17d37pm2608mma71nrlaxnwiidi6yk982mk58p",
       "depends": []
     },
     "HarmanData": {
       "name": "HarmanData",
-      "version": "1.35.0",
-      "sha256": "1lkhz7f9m5kbzp40w9sb2kfcidz92y5w4q04rdan5n6v7hkavlwb",
+      "version": "1.36.0",
+      "sha256": "0s3z761gxn4lp7n8yq0xgqaxks77f29dfv6y9vhj7krhciskplkd",
       "depends": []
     },
     "HarmonizedTCGAData": {
       "name": "HarmonizedTCGAData",
-      "version": "1.29.0",
-      "sha256": "04hva46ynwjxdm14dnbx8gng5z8h00zkgksj0piabxg5kd62fbib",
+      "version": "1.30.0",
+      "sha256": "0l2snkz7bblnrq8vdcn41kw7b69cfz0z1dkyiflbsrasxdsxqbnd",
       "depends": ["ExperimentHub"]
     },
     "HelloRangesData": {
       "name": "HelloRangesData",
-      "version": "1.33.0",
-      "sha256": "0ahkx7wcmydahxrxxcpqc0cpmjx4vxdk1mqv5i211brxjc8c19yy",
+      "version": "1.34.0",
+      "sha256": "0j2gw6cbnq5hjg7nnkzw5h5lb2ja8bv37x0nhqvi2n3q7bx9zxnb",
       "depends": []
     },
     "HiBED": {
       "name": "HiBED",
-      "version": "1.5.0",
-      "sha256": "0qadddqf56dp4n2bf8a900rc6yh0wn6mb91xgykp2j9xwgwl2fc2",
+      "version": "1.6.0",
+      "sha256": "1alnd1hjyzihp1vl09qslrjndwyffai34qyfdakir9l7wjx0i9fi",
       "depends": ["AnnotationHub", "FlowSorted_Blood_EPIC", "FlowSorted_DLPFC_450k", "SummarizedExperiment", "dplyr", "minfi", "tibble"]
     },
     "HiCDataHumanIMR90": {
       "name": "HiCDataHumanIMR90",
-      "version": "1.27.0",
-      "sha256": "15dpzhxlcwgq07a8sc867shjz854njnc2a57lzvrx4niyc3g0nha",
+      "version": "1.28.0",
+      "sha256": "0hnad27xhmf0d0yc5ynl41flqhj9kwhzc9682mgsyg42wvnxjva6",
       "depends": []
     },
     "HiCDataLymphoblast": {
       "name": "HiCDataLymphoblast",
-      "version": "1.43.0",
-      "sha256": "19dhdg8yhmldrlzlyxg0rwwbg4sj47pgn21d3f92cy9l349iqbaz",
+      "version": "1.44.0",
+      "sha256": "19d4lzh7hysb0pvragad5gxhkl9vwknc5mdsmwp7sdbwsbcmib2j",
       "depends": []
     },
     "HiContactsData": {
       "name": "HiContactsData",
-      "version": "1.9.0",
-      "sha256": "0srvk7vdijk1z3ir3yrqisnn2rswpnfkp02rxrkprkqi1qn82kl0",
+      "version": "1.10.0",
+      "sha256": "14q8jw3qs52lva9andvqahfcghzgdsgi0sdfnf7yx5jnvayj2w1y",
       "depends": ["AnnotationHub", "BiocFileCache", "ExperimentHub"]
     },
     "HighlyReplicatedRNASeq": {
       "name": "HighlyReplicatedRNASeq",
-      "version": "1.19.0",
-      "sha256": "0db5sfrmlczdk9nhg1zkn7pfm993wncaf5c4120yprmdkmnlz6is",
+      "version": "1.20.0",
+      "sha256": "0rmp259r5n0dqf8zn9wwfqlcbdan1qs3ni0f4izv4nj3mym435y9",
       "depends": ["ExperimentHub", "S4Vectors", "SummarizedExperiment"]
     },
     "HumanAffyData": {
       "name": "HumanAffyData",
-      "version": "1.33.0",
-      "sha256": "1k52gy3d5f7a64zdaa861shg97lcg9xb3lpjhf2sdckxdbc68v48",
+      "version": "1.34.0",
+      "sha256": "0pcpf4dw0fzr7jb32qhf0kj0ci2xzih16k3qscdyijybp5kvjw2a",
       "depends": ["Biobase", "ExperimentHub"]
     },
     "IHWpaper": {
       "name": "IHWpaper",
-      "version": "1.35.0",
-      "sha256": "0kb9xl7v77r1rzkaadmqzmc920g7gc0k5sxwrdikvqf0fykcq07a",
+      "version": "1.36.0",
+      "sha256": "1mp2lca6x2cb610xdxiv3ip2kzalh4acac10g9qb1axvi6cldkv5",
       "depends": ["Biobase", "BiocGenerics", "BiocParallel", "DESeq2", "IHW", "Rcpp", "SummarizedExperiment", "cowplot", "dplyr", "fdrtool", "genefilter", "ggplot2", "qvalue"]
     },
     "ITALICSData": {
       "name": "ITALICSData",
-      "version": "2.45.0",
-      "sha256": "08db6j85izwcbai4jwddvh02ynf1qmb5rm3x4am4z4gn9cm04pc5",
+      "version": "2.46.0",
+      "sha256": "1m0vp0awij7fhfxi1s8ciwf84xgqxw55ih0yvizj3ix7wg334l1n",
       "depends": []
     },
     "Illumina450ProbeVariants_db": {
       "name": "Illumina450ProbeVariants.db",
-      "version": "1.43.0",
-      "sha256": "1hwqwj7b7rw7fyhpgqlbmsqcs0m0mvy8dx8zymckksiia6iamxwr",
+      "version": "1.44.0",
+      "sha256": "0iwaf1psi44537d86q5w9yr5qh3yzqlpr0jhr2fjjplvmwc989zz",
       "depends": []
     },
     "IlluminaDataTestFiles": {
       "name": "IlluminaDataTestFiles",
-      "version": "1.45.0",
-      "sha256": "04np112xpam819xyzbcrna6w5bjps4bsmhrrqyzjbbj35plsk9ys",
+      "version": "1.46.0",
+      "sha256": "06wpwx9p7g5nlhqsgdzd1xyijkszv26manppl1a0q0sadh9y8kdl",
       "depends": []
     },
     "Iyer517": {
       "name": "Iyer517",
-      "version": "1.49.0",
-      "sha256": "022y8cydi05fwyd40vpgzfnmp55ahd0lw29xxx77y9akx15hmc9p",
+      "version": "1.50.0",
+      "sha256": "128cj0xphaqkqr4hblsjnpry1i8hv93mia4c3wxbragrmg4dqj4s",
       "depends": ["Biobase"]
     },
     "JASPAR2014": {
       "name": "JASPAR2014",
-      "version": "1.43.0",
-      "sha256": "1kbq8vg3isx2fql17k7c169nsff17035rpr47da0dvaxjpxr1wcd",
+      "version": "1.44.0",
+      "sha256": "052zhj7zcs143imb5gmd21ai76j7algi42dr4fc0j7i8y6klpq3a",
       "depends": ["Biostrings"]
     },
     "JASPAR2016": {
       "name": "JASPAR2016",
-      "version": "1.35.0",
-      "sha256": "1vnbj0ff94d7wrgf76m74jjp8l6hrh7k5nwj3d5l3rmzarlac03g",
+      "version": "1.36.0",
+      "sha256": "16xiwnn8dwflacd5wk94s7rwhlswizfqvp5d4cvd9ifz1944yrlf",
       "depends": []
     },
     "JohnsonKinaseData": {
       "name": "JohnsonKinaseData",
-      "version": "1.3.0",
-      "sha256": "0m95w9aqrgsvxzjyas8rc5p8zvcvn590cp3l6rh984ypl8wapdl6",
+      "version": "1.4.0",
+      "sha256": "0dpn8hw9f5bd7rf5ahz812hz93b1dc0zwszh3im2lq2ylfjy14c0",
       "depends": ["BiocParallel", "ExperimentHub", "checkmate", "dplyr", "purrr", "stringr", "tidyr"]
     },
     "KEGGandMetacoreDzPathwaysGEO": {
       "name": "KEGGandMetacoreDzPathwaysGEO",
-      "version": "1.27.0",
-      "sha256": "1l8zxflwbfcdbdynb21rry8mhqjbms9vkklchdjgsgs108an93c7",
+      "version": "1.28.0",
+      "sha256": "0kfal9fhk8qnkpplzfs8dwlgw33lgmwipk35jb456p0p6sz32lpa",
       "depends": ["Biobase", "BiocGenerics"]
     },
     "KEGGdzPathwaysGEO": {
       "name": "KEGGdzPathwaysGEO",
-      "version": "1.45.0",
-      "sha256": "0grwv6zagkclwla3qgxxaib953iybbk6bybhp67xkb9z0y64jhja",
+      "version": "1.46.0",
+      "sha256": "09dkmlx6zacbgdw7y47459xy077g8i6lq93jxbp7c36cdcxmvb5w",
       "depends": ["Biobase", "BiocGenerics"]
     },
     "KOdata": {
       "name": "KOdata",
-      "version": "1.33.0",
-      "sha256": "0hz1nbdbrv8dmcv7506bnmcikz455mpqzb309jidiz2v5w1prign",
+      "version": "1.34.0",
+      "sha256": "1asi4nqaa2iick9vg0kc03j3hp7k2amw4x6l49i3jmyll7w87l9b",
       "depends": []
     },
     "LRcellTypeMarkers": {
       "name": "LRcellTypeMarkers",
-      "version": "1.15.0",
-      "sha256": "1slx2kbgkqdj1h6wvn9ik3xjs683v212vfp1v0q1vszww1pk90mp",
+      "version": "1.16.0",
+      "sha256": "0r0h4sw0xmkk4nbms1f632lmbpi79m0d1cmjf777ghxv3fqd43lx",
       "depends": ["ExperimentHub"]
     },
     "LegATo": {
       "name": "LegATo",
-      "version": "1.1.3",
-      "sha256": "0gh5jyj7jxgvh22za3g27kwihdf00qfhq1md525lcyswp9j5mvd4",
+      "version": "1.2.0",
+      "sha256": "09abxsrqzrih5grjjq9hv2yygcp783ldhnisr7w1gvc3mh5y8kl3",
       "depends": ["MultiAssayExperiment", "S4Vectors", "SummarizedExperiment", "animalcules", "data_table", "dplyr", "ggplot2", "magrittr", "plyr", "rlang", "stringr", "tibble", "tidyr", "tidyselect"]
     },
     "LiebermanAidenHiC2009": {
       "name": "LiebermanAidenHiC2009",
-      "version": "0.45.0",
-      "sha256": "0c69nhvn2rca1bj3iviagq2vzih4as7l8l8y06b2qha264j3q0ib",
+      "version": "0.46.0",
+      "sha256": "0jhfppda27ykz1759wnlh5kyadhyxsc3qmfhdlk8ya3kbyixhj2k",
       "depends": ["IRanges", "KernSmooth"]
     },
     "ListerEtAlBSseq": {
       "name": "ListerEtAlBSseq",
-      "version": "1.39.0",
-      "sha256": "0dzz0m1fmb8ia1p819zk89wk81zdj3wxma94l2zszkjfvhzbyxkm",
+      "version": "1.40.0",
+      "sha256": "1by56gmaka3vv2fpkwb0w3l6jsn3ps3bl8gxy4p2pcsf8mr7z9a1",
       "depends": ["methylPipe"]
     },
     "LungCancerACvsSCCGEO": {
       "name": "LungCancerACvsSCCGEO",
-      "version": "1.43.0",
-      "sha256": "0890bbw8hw171vi87fgzywjn9s9bzb8p9ml4wm74sb3pkwn0f1mw",
+      "version": "1.44.0",
+      "sha256": "0xd6b2jppscvhy9krz3qnlwn36whp2c71ng6lkb0vj3952bmr1iz",
       "depends": []
     },
     "LungCancerLines": {
       "name": "LungCancerLines",
-      "version": "0.45.0",
-      "sha256": "12b22615fmfhm0m2vvmzjll1xf6d4h9y6xa4wjj4001pp15gbxwk",
+      "version": "0.46.0",
+      "sha256": "1db3jzk6y4sd7c7dddkbr8j025gas939scrfs75y14bk9ry0hkxf",
       "depends": ["Rsamtools"]
     },
     "M3DExampleData": {
       "name": "M3DExampleData",
-      "version": "1.33.0",
-      "sha256": "0vii72qk9hanfhdx61vy98gank0md5wxhhvr2pa8a6crcx2r3l6r",
+      "version": "1.34.0",
+      "sha256": "1w03cxc5kvz0f81b52ygfl5y6b06ikbb6i3slmk7k76h5hv67gal",
       "depends": []
     },
     "MACSdata": {
       "name": "MACSdata",
-      "version": "1.15.0",
-      "sha256": "1f78p16by0fjlxddsfly0gd70va6rnil87nq8m2mlal097c0hi21",
+      "version": "1.16.0",
+      "sha256": "160khahwzj0nndj1ndx9jyyh9lgli179v5l640q7vfqc5cpwp193",
       "depends": []
     },
     "MAQCsubset": {
       "name": "MAQCsubset",
-      "version": "1.45.0",
-      "sha256": "11hgh8hb8wb0hyjnm08r71pax0jrk7wmykxmxy4bcl0glkr0kqir",
+      "version": "1.46.0",
+      "sha256": "0i5y2hxi1pvg0lr64016njy91013badaki35b9n7d16dbq87fdjg",
       "depends": ["Biobase", "affy", "lumi"]
     },
     "MEDIPSData": {
       "name": "MEDIPSData",
-      "version": "1.43.0",
-      "sha256": "07xvfa4wzy1yf53a4ymvc8bnjbzfqr0sbz4ya4r8d8kghp1cg5k0",
+      "version": "1.44.0",
+      "sha256": "1262iig4xpsy71qpgb054xcylyvzncdvlsdrmw2cgz9vl708xjh2",
       "depends": []
     },
     "MEEBOdata": {
       "name": "MEEBOdata",
-      "version": "1.45.0",
-      "sha256": "1y48m5nyv9f6xnry5zgdpcmbchvny4fs8490qvmrj5x3yv26rq21",
+      "version": "1.46.0",
+      "sha256": "1wcw8q4d4x0xb4xngsgsc1yavf059y19pggc4vdlzyfyjjghgk07",
       "depends": []
     },
     "MMDiffBamSubset": {
       "name": "MMDiffBamSubset",
-      "version": "1.43.0",
-      "sha256": "0i812gzibqxwq73r4mv9pcymxb5hddp9df6f336q3g8sshjav3s5",
+      "version": "1.44.0",
+      "sha256": "077rdraia5lxli9dk3ncp115f9swid1lcspq8kz875p6v52nky01",
       "depends": []
     },
     "MOFAdata": {
       "name": "MOFAdata",
-      "version": "1.23.0",
-      "sha256": "0pp43cjr663rzna508m8i46x70004m6a38b16cc2kqp9fgs1fi9x",
+      "version": "1.24.0",
+      "sha256": "0aaw8wiv7v720iiiv7qab4hgp4midxjbykj4w91jjb6f2qmbl8b3",
       "depends": []
     },
     "MSMB": {
       "name": "MSMB",
-      "version": "1.25.0",
-      "sha256": "19cxyvl682v4cmwyn1w8imscgwzzy51y69vfb3lphziircwryxn3",
+      "version": "1.26.0",
+      "sha256": "1i9vy140299kz55zjl19zcs0m1fc5sxc2bv2i0l081lqmwjyzk3p",
       "depends": ["tibble"]
     },
     "MUGAExampleData": {
       "name": "MUGAExampleData",
-      "version": "1.27.0",
-      "sha256": "1nl173l6cg85lhi2xc5mi9lkzjnirr94x0xzrpdx7famxgbdgv7l",
+      "version": "1.28.0",
+      "sha256": "130jd06sgbqcmpvf9plzp9b13y8vp4yx5fisg64yl81ir1kl5yjh",
       "depends": []
     },
     "MerfishData": {
       "name": "MerfishData",
-      "version": "1.9.0",
-      "sha256": "19j6ydap8p9jmlla62np47jx2fsyxrmvlarmv7php3bkmi1jppzx",
+      "version": "1.10.0",
+      "sha256": "164wxfhxyg1p0xflmwq5v1xzppkwycbpffq25rkwyjrakxs7awl1",
       "depends": ["AnnotationHub", "BumpyMatrix", "EBImage", "ExperimentHub", "HDF5Array", "S4Vectors", "SingleCellExperiment", "SpatialExperiment", "SummarizedExperiment"]
     },
     "MetaGxBreast": {
       "name": "MetaGxBreast",
-      "version": "1.27.0",
-      "sha256": "1zmi83890d1mx90r75brdwd66hs0kh3zcsy1drxy0vr974vyy0q3",
+      "version": "1.28.0",
+      "sha256": "0lj1p36xxim78qkwrczf7arkzhc979hvxsj3y29cdqjk8hrb0q1m",
       "depends": ["AnnotationHub", "Biobase", "ExperimentHub", "SummarizedExperiment", "impute", "lattice"]
     },
     "MetaGxOvarian": {
@@ -743,164 +743,164 @@
     },
     "MetaScope": {
       "name": "MetaScope",
-      "version": "1.7.6",
-      "sha256": "0chwah5smj607mpvczxsq5fl37bz5gxjh960vb2k58286lgycikp",
+      "version": "1.8.0",
+      "sha256": "0wpf7f9wizmq6cq7ldz30lnb5s0s44ypcimz2xkprqxj3s1qrbl4",
       "depends": ["BiocFileCache", "Biostrings", "Matrix", "MultiAssayExperiment", "Rbowtie2", "Rsamtools", "S4Vectors", "SummarizedExperiment", "data_table", "dplyr", "ggplot2", "magrittr", "readr", "rlang", "stringr", "taxonomizr", "tibble", "tidyr"]
     },
     "MethylAidData": {
       "name": "MethylAidData",
-      "version": "1.39.0",
-      "sha256": "0sb18f6051nyhi2q5fikh5zz8n6fdx22bpkjrxzpi9z6khsip708",
+      "version": "1.40.0",
+      "sha256": "129m01b7iia4zc9dkq349bh64msrnhwfh1g90lc88xm97n1pxdi9",
       "depends": ["MethylAid"]
     },
     "MethylSeqData": {
       "name": "MethylSeqData",
-      "version": "1.17.0",
-      "sha256": "04cv0vvaw2gacqlyrkng58cz526x6m2v0d1nja4qbazy3s30mjip",
+      "version": "1.18.0",
+      "sha256": "0986miib6hpbxq5bbwl1jjfci51xrdacjyhhvhfv9fa020mj146h",
       "depends": ["ExperimentHub", "GenomeInfoDb", "GenomicRanges", "HDF5Array", "IRanges", "S4Vectors", "SummarizedExperiment", "rhdf5"]
     },
     "MicrobiomeBenchmarkData": {
       "name": "MicrobiomeBenchmarkData",
-      "version": "1.9.0",
-      "sha256": "1dmavlsks49l8mp1q7nrqdzpd0jssj6i7h5bj0p96l53v8q47syp",
+      "version": "1.10.0",
+      "sha256": "159xgzk6fi9z6ys9cqvrmz9rgpklyidgpgi18hlp4665g7kq2064",
       "depends": ["BiocFileCache", "S4Vectors", "SummarizedExperiment", "TreeSummarizedExperiment", "ape"]
     },
     "MouseAgingData": {
       "name": "MouseAgingData",
-      "version": "1.3.0",
-      "sha256": "09lp7wd6y53sjvhb6yvn1i097czfkq65wzx4yg2k7m7l68kikpv4",
+      "version": "1.4.0",
+      "sha256": "0as04ldz8mwf5fdr1rlbf1pxyxzdslp06sh55zj8n448f9fxygms",
       "depends": ["AnnotationHub", "ExperimentHub", "SingleCellExperiment"]
     },
     "MouseGastrulationData": {
       "name": "MouseGastrulationData",
-      "version": "1.21.0",
-      "sha256": "1rb4b9vzdj2b5bxmnvsqvij7c2j6zn4y0ajiicplkkr6sn1xfv5h",
+      "version": "1.22.0",
+      "sha256": "16070zqc1p8nnrykxg04b5ihmh2cj3r753y5q0g174wknh1kqyx9",
       "depends": ["BiocGenerics", "BumpyMatrix", "ExperimentHub", "S4Vectors", "SingleCellExperiment", "SpatialExperiment", "SummarizedExperiment"]
     },
     "MouseThymusAgeing": {
       "name": "MouseThymusAgeing",
-      "version": "1.15.0",
-      "sha256": "0c40apr15k5h24fv4czy87jaax7inq9mgfwyh8011gsfalsshpdn",
+      "version": "1.16.0",
+      "sha256": "1islg9ki7nyf1mkh3l1qwsxxbrr96i7wmi12mv0145wg2i6mxw2k",
       "depends": ["BiocGenerics", "ExperimentHub", "S4Vectors", "SingleCellExperiment", "SummarizedExperiment"]
     },
     "NCIgraphData": {
       "name": "NCIgraphData",
-      "version": "1.43.0",
-      "sha256": "0xczl54bkv7gd41brhvhx5dn43am46vqzci22mr40kj7r6kkapss",
+      "version": "1.44.0",
+      "sha256": "046dr324z00400n19f0qc82d8x7izc3kpp5nlmy43z69wgnjx8c1",
       "depends": []
     },
     "NGScopyData": {
       "name": "NGScopyData",
-      "version": "1.27.0",
-      "sha256": "0s14zq4z1mxmixsynm2mjr5rrhdvs0r2zz0lwby9kg2x557mk49a",
+      "version": "1.28.0",
+      "sha256": "04jls7yxfc4iabbgxvjjcxj17b2a5wbi825wx823kap3q8z8wrhl",
       "depends": []
     },
     "NanoporeRNASeq": {
       "name": "NanoporeRNASeq",
-      "version": "1.17.0",
-      "sha256": "0m56p7xkij1rf2pg40qan8clfid232xk8fdz5q1ml9mcbw40hscz",
+      "version": "1.18.0",
+      "sha256": "1pvkjlfz7qa4jvyyi4g85w02wljai6faz0nxhq3ak73jwxbq59cl",
       "depends": ["ExperimentHub"]
     },
     "NestLink": {
       "name": "NestLink",
-      "version": "1.23.0",
-      "sha256": "0051r71dhnvridvcifccm7038jbddwfcaw4qk8f4p5c51ggc5n4z",
+      "version": "1.24.0",
+      "sha256": "0fq0igzgj7iqnil6fg30wlc981lfg753iw3p852v5fvglkxf48bf",
       "depends": ["AnnotationHub", "Biostrings", "ExperimentHub", "ShortRead", "gplots", "protViz"]
     },
     "NetActivityData": {
       "name": "NetActivityData",
-      "version": "1.9.0",
-      "sha256": "1dynvwsk3pfapm061i1m6n5vdl14niwpi0brahzw5lhpw10mfjpd",
+      "version": "1.10.0",
+      "sha256": "09qlfa7pfaphdh0sk3dsvkx6sp6h9cnxq49z96xk676mqfinjr51",
       "depends": []
     },
     "Neve2006": {
       "name": "Neve2006",
-      "version": "0.45.0",
-      "sha256": "0yi8526k27c3mslx6a81y9ipz3hvjqi5cmyj0sssyafvvxpf35zc",
+      "version": "0.46.0",
+      "sha256": "0kps2r542sdhrp3r6xlm84wfxkyl7adybhda6d5zh3vfhxn957am",
       "depends": ["Biobase", "annotate", "hgu133a_db"]
     },
     "NxtIRFdata": {
       "name": "NxtIRFdata",
-      "version": "1.13.0",
-      "sha256": "0ycx3d6ayzhdqk7zsl0gpx6z6hz4y96fp2n32z6mzmglwblg2xra",
+      "version": "1.14.0",
+      "sha256": "0s2fvpxj61849wwpq5lrdrw933al26ic05c52qvlwllp2v7vkz23",
       "depends": ["BiocFileCache", "ExperimentHub", "R_utils", "rtracklayer"]
     },
     "OMICsPCAdata": {
       "name": "OMICsPCAdata",
-      "version": "1.25.0",
-      "sha256": "1pz7vxwqk2hckzslryi2bkmac01zx8rcc8xbfv17wxjnrsyj8912",
+      "version": "1.26.0",
+      "sha256": "0zwn75rpkxwj6kaay1p74vpgi3ivhf5wzfndjqw23196xgwxzgbm",
       "depends": ["MultiAssayExperiment"]
     },
     "ObMiTi": {
       "name": "ObMiTi",
-      "version": "1.15.0",
-      "sha256": "1pls427hylmjfd7ym9xypb4y25mr76qfw5zn902mzarq2702wj66",
+      "version": "1.16.0",
+      "sha256": "0r43qcwgll7i11y1sb9p905wh2zvpd43qarfcgara3084jxxznda",
       "depends": ["ExperimentHub", "SummarizedExperiment"]
     },
     "OnassisJavaLibs": {
       "name": "OnassisJavaLibs",
-      "version": "1.29.0",
-      "sha256": "13rwq5ly74phqhflqpg6v24n2wdqd69mf894nbiy6kzi63d4fbn6",
+      "version": "1.30.0",
+      "sha256": "02yhk0l9pr0d4z6qh72msc7dhhwfq698fx9b6hmhfr1gm8fsqgdi",
       "depends": ["rJava"]
     },
     "PCHiCdata": {
       "name": "PCHiCdata",
-      "version": "1.35.0",
-      "sha256": "1pxa1232dv5fx5s5xjfg5i9gyvpb2a92mp1s4w3k1161f7ln091y",
+      "version": "1.36.0",
+      "sha256": "1f8yc9y164x1m1sp0vixrl2l3vg1nkqrabswkf5n5nvd68z224pr",
       "depends": ["Chicago"]
     },
     "PREDAsampledata": {
       "name": "PREDAsampledata",
-      "version": "0.47.0",
-      "sha256": "1ywcma4zfqffbycc9d6pa283gcl62gqf6gfaplykjbpfb7ckld1j",
+      "version": "0.48.0",
+      "sha256": "11dspc53hjh2j9n8b54wcqlnzj01zn3kzzrayi5g4b9kv1f0y8ja",
       "depends": ["Biobase", "PREDA", "affy", "annotate"]
     },
     "PWMEnrich_Dmelanogaster_background": {
       "name": "PWMEnrich.Dmelanogaster.background",
-      "version": "4.41.0",
-      "sha256": "02jhbw4gwjlqkc1jrl6apdp3lfkz9fl6br5fl9kp3kdfm9kvc4jb",
+      "version": "4.42.0",
+      "sha256": "0xjfih77w8pyb2fgc8k73x3j4nkf6m9hi437h9jmfnlqmc2gbq6d",
       "depends": ["PWMEnrich"]
     },
     "PWMEnrich_Hsapiens_background": {
       "name": "PWMEnrich.Hsapiens.background",
-      "version": "4.41.0",
-      "sha256": "01vqbdsa4krgcfv8q1lpn9wsvkyf10ij5jl9iqvyizavfyli2zcv",
+      "version": "4.42.0",
+      "sha256": "1jnndvjzc2483gy47xh075c7y5yvzlibgzkvhdhl1m2g5l580fka",
       "depends": ["PWMEnrich"]
     },
     "PWMEnrich_Mmusculus_background": {
       "name": "PWMEnrich.Mmusculus.background",
-      "version": "4.41.0",
-      "sha256": "1l855sbsxbkgvp474hcdvrjl8c6ii8vp0cvdkxmmfb1583h04ppr",
+      "version": "4.42.0",
+      "sha256": "0s73yn5nqy07dk2zh9ghrkwkgw6ajgx13m5yyp472d9pccl0inb0",
       "depends": ["PWMEnrich"]
     },
     "PasillaTranscriptExpr": {
       "name": "PasillaTranscriptExpr",
-      "version": "1.35.0",
-      "sha256": "0inly11ixfks2n678pa3p6bbjijk3pcmd0jx02jfjz1iln5079gh",
+      "version": "1.36.0",
+      "sha256": "07h1mr82r5pwkfv2bsg6wlbyr8yamryh9nir681i3wnnz08zvz59",
       "depends": []
     },
     "PathNetData": {
       "name": "PathNetData",
-      "version": "1.43.0",
-      "sha256": "1h3blcjxdaq7labv123wjf05v8vdz6a5k45i18csmxxlly6k8i3x",
+      "version": "1.44.0",
+      "sha256": "11vffy9asqbz504h1q8l0pl8limicnqknla1a3dab34zv76yc5qb",
       "depends": []
     },
     "PepsNMRData": {
       "name": "PepsNMRData",
-      "version": "1.25.0",
-      "sha256": "1b4d1rwlyxlihzzdrv1r4fbn6i2l4cwjnnim5x3vy11ljpfpn9np",
+      "version": "1.26.0",
+      "sha256": "0c1zqkcjd56dj0kpz2k5fd3xpa59d2p3916bh7scf6h5wadr69iy",
       "depends": []
     },
     "PhyloProfileData": {
       "name": "PhyloProfileData",
-      "version": "1.21.0",
-      "sha256": "0hjv7v1cqp02793nrlhcd8105pz8q20zgcrqvnhj0ccssfszhk2l",
+      "version": "1.22.0",
+      "sha256": "0zbs9aaf8xmz3is9vf54d0iib00ypa6vly5s207dbcj7l1x4h0yc",
       "depends": ["BiocStyle", "Biostrings", "ExperimentHub"]
     },
     "ProData": {
       "name": "ProData",
-      "version": "1.45.0",
-      "sha256": "0hdcaipsj9nlnkq02dk6633lf6xrgl0y138f4bhvb63fhaipzxdj",
+      "version": "1.46.0",
+      "sha256": "0rn3gn4rcra9xlv5s57q2c47hj2q25v0k6ahzhz92f1ni285ksz2",
       "depends": ["Biobase"]
     },
     "ProteinGymR": {
@@ -911,494 +911,494 @@
     },
     "PtH2O2lipids": {
       "name": "PtH2O2lipids",
-      "version": "1.33.0",
-      "sha256": "06r93w77imam6py2zpqivh4z4mm3dvhhffl581mamlkhxzslg4k6",
+      "version": "1.34.0",
+      "sha256": "1g2nv5gcmmc44rsg6h02il4iv3cf0cfh3wg9y9341q19x36j6fx7",
       "depends": ["CAMERA", "LOBSTAHS", "xcms"]
     },
     "QDNAseq_hg19": {
       "name": "QDNAseq.hg19",
-      "version": "1.37.0",
-      "sha256": "1a2xpwnvpfdya3zz3x3h5yy1289razyawpbf794qd6pzf163cw5i",
+      "version": "1.38.0",
+      "sha256": "14h63yx0lni073y0qrd2lil1z02359x5361l84jwwx4pspc0ynaj",
       "depends": ["QDNAseq"]
     },
     "QDNAseq_mm10": {
       "name": "QDNAseq.mm10",
-      "version": "1.37.0",
-      "sha256": "1a325lk5ihyl12pgy80fahg13j4qc3mwbcsx77csxg3d9x75sg28",
+      "version": "1.38.0",
+      "sha256": "13vagpjgla33nwq99yc07lcfjcjzbj7f99v39v7f8knky2d97g76",
       "depends": ["QDNAseq"]
     },
     "QUBICdata": {
       "name": "QUBICdata",
-      "version": "1.35.0",
-      "sha256": "0qazkslrwv3blbsmfilksv76z0k4d72v5pnasfw1y4d228k440ya",
+      "version": "1.36.0",
+      "sha256": "1g2nm9hyrdq7a3jg0ik2337nrayfl5w5asf39xdcnypha2ky2zp6",
       "depends": []
     },
     "RGMQLlib": {
       "name": "RGMQLlib",
-      "version": "1.27.0",
-      "sha256": "0hbrkwfx9vj1wp5cjkhi049fk058b7jwa3s4anjqwxj25xm377yn",
+      "version": "1.28.0",
+      "sha256": "14zcpv0d8b4941v8hsayp0qmdqbd0dp82anzi08q2x0a022p9xb2",
       "depends": []
     },
     "RITANdata": {
       "name": "RITANdata",
-      "version": "1.31.0",
-      "sha256": "1drdw2mhc2wbylip8qd2izahgvm2w2xp38x5xbwfp8q2168am20k",
+      "version": "1.32.0",
+      "sha256": "0jah88x5m5ywd0xri1ag04awdil3mx1hyqwdh7hw4l2rsbwnxsrb",
       "depends": []
     },
     "RMassBankData": {
       "name": "RMassBankData",
-      "version": "1.45.0",
-      "sha256": "10f9rsbgblgl52df5r8xzq8la4y5z3i5dlacnpmcl3wsjzk859cv",
+      "version": "1.46.0",
+      "sha256": "1na661xxqskvpfj775qrr6hlipka92wp3w4cd9f7s9hz1y0bif4k",
       "depends": []
     },
     "RNAmodR_Data": {
       "name": "RNAmodR.Data",
-      "version": "1.21.0",
-      "sha256": "0fag8jlzk7fl9sk3sks114wnv109dq5k0k1b7aygd7m072chgp46",
+      "version": "1.22.0",
+      "sha256": "1sjcwa4hz2ra5lglgkm3c5f66rcj0r2bc84yijssd261svairql5",
       "depends": ["ExperimentHub", "ExperimentHubData"]
     },
     "RNAseqData_HNRNPC_bam_chr14": {
       "name": "RNAseqData.HNRNPC.bam.chr14",
-      "version": "0.45.0",
-      "sha256": "0bv1k52y28vajdlywrmqgkr3vckf80vrccvf10sj0szcjky0lmlj",
+      "version": "0.46.0",
+      "sha256": "1shqdf838wjjpg3f07mfy0k73sx73y4immzy3d36vm67rxskb7am",
       "depends": []
     },
     "RRBSdata": {
       "name": "RRBSdata",
-      "version": "1.27.0",
-      "sha256": "1nrbzdyb06pfahff3ip88dzpbmcr3jz35jsfmy1mpxzxcplw9ign",
+      "version": "1.28.0",
+      "sha256": "08a058kiqvl0wy01ahnsirncpbghmncx9jc0hgms872pbj9fw7c6",
       "depends": ["BiSeq"]
     },
     "RTCGA_CNV": {
       "name": "RTCGA.CNV",
-      "version": "1.35.0",
-      "sha256": "1dhawv77plavaf5sgi9iwj1pnfwf5q50kr4323gqb61xcnrva75q",
+      "version": "1.36.0",
+      "sha256": "19rkyw5k12rgclg916d1cwba5rsgdxyasg1nahmfx8ip0hqfrhkx",
       "depends": ["RTCGA"]
     },
     "RTCGA_PANCAN12": {
       "name": "RTCGA.PANCAN12",
-      "version": "1.35.0",
-      "sha256": "0zrz9g6f5h8w9pskqbywzzmvd2fgdx74gbs3gmg3b91hb6hc5ncg",
+      "version": "1.36.0",
+      "sha256": "1rvkk65iwc5bh60wmx2yw7anv7lc15nza1ghj0gq50x4pak4w1bx",
       "depends": ["RTCGA"]
     },
     "RTCGA_RPPA": {
       "name": "RTCGA.RPPA",
-      "version": "1.35.0",
-      "sha256": "0yl7wfv6x7xgxw0zy6nas9rphzcysbh3svpvlhzkhs3mpjlmgrv0",
+      "version": "1.36.0",
+      "sha256": "08lf0hygpqp16j53a9ai7xpmn14512gaslrhz5wrv7zsfhzrgpwq",
       "depends": ["RTCGA"]
     },
     "RTCGA_clinical": {
       "name": "RTCGA.clinical",
-      "version": "20151101.37.0",
-      "sha256": "0nhwwmfkz0yyl70z9v96nq2mridi1ca9i6wr43ysqy3cjsr1s8zr",
+      "version": "20151101.38.0",
+      "sha256": "1sc0wrb8kpddhqjwjyv8zblqmmpw71zw3w8sb1d1qn780gz7r6ph",
       "depends": ["RTCGA"]
     },
     "RTCGA_mRNA": {
       "name": "RTCGA.mRNA",
-      "version": "1.35.0",
-      "sha256": "0am2q12rgl7km9v8g98nmag7f711xwlwk1qgzf8lggl6m12d7ph3",
+      "version": "1.36.0",
+      "sha256": "1s8b2hyk2f92n0p7bprc6gs3ap0a443rwsl1rp7c439h2pvdbdhr",
       "depends": ["RTCGA"]
     },
     "RTCGA_methylation": {
       "name": "RTCGA.methylation",
-      "version": "1.35.0",
-      "sha256": "0lgzh4lsa4csa7c7hr6lj3n4qqpdqvk0f5fba2xaaw6xmshr8kvs",
+      "version": "1.36.0",
+      "sha256": "128qzf9kz3g67db06qp1cx6ij0ynsmvvgqkdd5p93lchygnqp6mz",
       "depends": ["RTCGA"]
     },
     "RTCGA_miRNASeq": {
       "name": "RTCGA.miRNASeq",
-      "version": "1.35.0",
-      "sha256": "1f1wgmrv8ayd25l69bg575jjfpidxs0k2lfwxw6n6pyvwl831cj7",
+      "version": "1.36.0",
+      "sha256": "1yz7bdjkbmrh6cyk6i8fg32qwmmyfk6bn31ypc8mga87i20163a0",
       "depends": ["RTCGA"]
     },
     "RTCGA_mutations": {
       "name": "RTCGA.mutations",
-      "version": "20151101.37.0",
-      "sha256": "11kd88gpyzkk4lywxcn4zwj103ryyhkj9gln4q5j420q6dbr57ap",
+      "version": "20151101.38.0",
+      "sha256": "1d7fbkxacizab0ajlqj33c21bm1rbnylhvx0rrc4skb2fky37mk1",
       "depends": ["RTCGA"]
     },
     "RTCGA_rnaseq": {
       "name": "RTCGA.rnaseq",
-      "version": "20151101.37.0",
-      "sha256": "11sxrwzf43xp0hh8nxpzsd9ylg2bbs1ygd501iijlv9iap4ax9p2",
+      "version": "20151101.38.0",
+      "sha256": "1wpgyf8zqabljx0mjb1qix55qdy64gpxjw8c0j6smx1qvkr5c2sm",
       "depends": ["RTCGA"]
     },
     "RUVnormalizeData": {
       "name": "RUVnormalizeData",
-      "version": "1.27.0",
-      "sha256": "07sx8986x3xqjhd2v1rxijn2z5njywv450vx6hb0wbya3bi0fxzq",
+      "version": "1.28.0",
+      "sha256": "0c0548h09bwyy1idpj9c55v3i7ixajmji685hhb2xnj4gmxp9mix",
       "depends": ["Biobase"]
     },
     "RcisTarget_hg19_motifDBs_cisbpOnly_500bp": {
       "name": "RcisTarget.hg19.motifDBs.cisbpOnly.500bp",
-      "version": "1.27.0",
-      "sha256": "0nlinq6a6i0xlqsyx3z75rimjqcpsy1k1kg0nb30zqcwkcwx7vqp",
+      "version": "1.28.0",
+      "sha256": "1kh0av34mnds1rwh1lr1c3jc5zgyj50h72rzqhgr2zn19yb682qr",
       "depends": ["data_table"]
     },
     "ReactomeGSA_data": {
       "name": "ReactomeGSA.data",
-      "version": "1.21.0",
-      "sha256": "0kf951yzcf8s0661i5r81lvpb5s26w61zxvqxf5vfclma5dykcb2",
+      "version": "1.22.0",
+      "sha256": "1pax9hk6g7jv7w2xnclawrb514nw7d8g5r9a03infyqxk4jnzg5z",
       "depends": ["ReactomeGSA", "Seurat", "edgeR", "limma"]
     },
     "RegParallel": {
       "name": "RegParallel",
-      "version": "1.25.0",
-      "sha256": "0hsnh1qd72npap0w0z1wdwxvfprhxqi5lsffk5bfrp8clmy21xj1",
+      "version": "1.26.0",
+      "sha256": "0if2fq5imv6x9h51rj22a2x5am1dsbqhv883dfglxq580ddz7wc0",
       "depends": ["arm", "data_table", "doParallel", "foreach", "iterators", "stringr", "survival"]
     },
     "RforProteomics": {
       "name": "RforProteomics",
-      "version": "1.45.0",
-      "sha256": "0piinyrlp9x3471pzsb1avykpc5j9sii47hw76w6sbs1vl9kz5j8",
+      "version": "1.46.0",
+      "sha256": "0657qxxggc0gggjgd5xmpx23al10rz4h26rvqjiwslp568ym5rxb",
       "depends": ["BiocManager", "MSnbase", "R_utils", "biocViews"]
     },
     "RnBeads_hg19": {
       "name": "RnBeads.hg19",
-      "version": "1.39.0",
-      "sha256": "0hlh5bc566vhzxdjiabj0jz9p6ic9wgjgd19lv0q88dxiq7b43ni",
+      "version": "1.40.0",
+      "sha256": "1rav1zsj2jydz84lq76yy6x5szwmgy6cfq0vli9pakhz0bcryfff",
       "depends": ["GenomicRanges"]
     },
     "RnBeads_hg38": {
       "name": "RnBeads.hg38",
-      "version": "1.39.1",
-      "sha256": "154sgmz97g08064dbjbw6gr7swjmlizv1rprb79lhdif3v7665f7",
+      "version": "1.40.0",
+      "sha256": "02kq7f99v2mf51xxyagv20qjyjnm2bn3k834s9v9hc8m8hx3b6la",
       "depends": ["GenomicRanges"]
     },
     "RnBeads_mm10": {
       "name": "RnBeads.mm10",
-      "version": "2.15.0",
-      "sha256": "0z1d8lqqvfasg7z0jzrxpvq0q8a4ndxdg27j4acy50bxzzxgjv76",
+      "version": "2.16.0",
+      "sha256": "0kl4k3jwsn70d7lv4ial5zzdfld29sahx4jbl77w46aaa103pmra",
       "depends": ["GenomicRanges"]
     },
     "RnBeads_mm9": {
       "name": "RnBeads.mm9",
-      "version": "1.39.0",
-      "sha256": "0dngdh087p3dzfvhxzn481xjqrwlzwzqlalma0hb91ldw61zvb8q",
+      "version": "1.40.0",
+      "sha256": "1a6ndjrdgzrpx5kxwvzxdkdisjj8k3d1yjcpp398cxh5r6nxv8ha",
       "depends": ["GenomicRanges"]
     },
     "RnBeads_rn5": {
       "name": "RnBeads.rn5",
-      "version": "1.39.0",
-      "sha256": "1a08dkkzsdqxfya7mq5f45bkd9fv51ib6584s3iap71i3bgfy57x",
+      "version": "1.40.0",
+      "sha256": "0bsgqgiqhbjcxkjyi7yizfi2a56df2irfapm6qlkhif60v26xira",
       "depends": ["GenomicRanges"]
     },
     "RnaSeqSampleSizeData": {
       "name": "RnaSeqSampleSizeData",
-      "version": "1.39.0",
-      "sha256": "04d0ajln6j2r3niib8kkwyqdhxfprmqx8z8fir7ydnvgh1qzjicz",
+      "version": "1.40.0",
+      "sha256": "1rvld7z84hywgnn1qrar2dris79qzjjj5qsvyxhhkarhl5y0r75z",
       "depends": ["edgeR"]
     },
     "SBGNview_data": {
       "name": "SBGNview.data",
-      "version": "1.21.0",
-      "sha256": "1y8x6hm9d2b1bz8s391g4kb3fxyniqj7qx2fx5gy19w24s3j05qi",
+      "version": "1.22.0",
+      "sha256": "1rrhq88dwnxk5zzqw5akidsxr837khkfymyq2d9svgy54kg10zdq",
       "depends": ["bookdown", "knitr", "rmarkdown"]
     },
     "SCLCBam": {
       "name": "SCLCBam",
-      "version": "1.39.0",
-      "sha256": "0lyqa5rkpi570643wmfpqp6yahi67ggyxglp9b8hrfc9ngmhylbv",
+      "version": "1.40.0",
+      "sha256": "0vk3ijhii9kpi60pcd02cjspsrcqi7q382nd3dnjlwr5cqm7sayg",
       "depends": []
     },
     "SFEData": {
       "name": "SFEData",
-      "version": "1.9.1",
-      "sha256": "04k3ax5b7wrgkm5wa2jlh6g362cka7jwyd2rkcj74h59nn3qaqj8",
+      "version": "1.10.0",
+      "sha256": "187jqaal5iw3zgcq8yhg2dqwxby6mc97dn7gybyg1wxyykwnin6g",
       "depends": ["AnnotationHub", "BiocFileCache", "ExperimentHub"]
     },
     "SNAData": {
       "name": "SNAData",
-      "version": "1.53.0",
-      "sha256": "12nf92gd86fqhi4rmijan647b83vhaa00nnl90jw1wf7k20ih05w",
+      "version": "1.54.0",
+      "sha256": "0f570szi63lbcyanp4wsr2mynivf8iv27qbp4hrg4381814nscvm",
       "depends": ["graph"]
     },
     "SNAGEEdata": {
       "name": "SNAGEEdata",
-      "version": "1.43.0",
-      "sha256": "1qp8pajdg72dqpbb8k91s3d94q96iriziknzq6mn18b739mf8v88",
+      "version": "1.44.0",
+      "sha256": "1h5q2m6y9s0kj0hjci2zipih9sqi286b138biwf42zqgy4fjmai9",
       "depends": []
     },
     "SNPhoodData": {
       "name": "SNPhoodData",
-      "version": "1.37.0",
-      "sha256": "1y5zx4y3c96rd63zhlqzby2644nnv53dsxlnxyh1srf0d2b535ki",
+      "version": "1.38.0",
+      "sha256": "0izig7w3lgx9livgfskd22rgxv55wbx06z21zpbw7pirb2l82gbx",
       "depends": []
     },
     "STexampleData": {
       "name": "STexampleData",
-      "version": "1.15.3",
-      "sha256": "0f70lvgkrh604sxl3gg1qpa5225750malyd1dmdlnljmvklbmmb7",
+      "version": "1.16.0",
+      "sha256": "0p04jg4wpg1cz5rrnq6qxy55kkcl5q06sirj780ncij4g6dm3q87",
       "depends": ["ExperimentHub", "SingleCellExperiment", "SpatialExperiment"]
     },
     "SVM2CRMdata": {
       "name": "SVM2CRMdata",
-      "version": "1.39.0",
-      "sha256": "1sqyd5na8p5lmhj60z1psq6yis9hjhgxkfn1qc698kpmk5qhisl3",
+      "version": "1.40.0",
+      "sha256": "0f8w7l42y4r1z9p4d1m00y79zxvd3rxxdh9kn1h3j8jgzfr993s7",
       "depends": []
     },
     "SimBenchData": {
       "name": "SimBenchData",
-      "version": "1.15.0",
-      "sha256": "1b3d7pf7frln85yvra3wgs5992034n5l3bmpd22aqkg03vbbx778",
+      "version": "1.16.0",
+      "sha256": "113cg4943ich6g3yif348gwb9iz2y49di94q1i6kn39g9nw69sz6",
       "depends": ["ExperimentHub", "S4Vectors"]
     },
     "Single_mTEC_Transcriptomes": {
       "name": "Single.mTEC.Transcriptomes",
-      "version": "1.35.0",
-      "sha256": "0lb14q8k200qxsxni9i4g76zq2wlgr7s50mrs004irf64802s139",
+      "version": "1.36.0",
+      "sha256": "13wsai1bixy3zxq4vq9z50lda0r5v0883y8kccr352aw4g1dh0dy",
       "depends": []
     },
     "SingleCellMultiModal": {
       "name": "SingleCellMultiModal",
-      "version": "1.19.2",
-      "sha256": "18vmjnlcjgqcmhsvlv4db5fzyimnlsdldjm906njyjir7kbv0jri",
+      "version": "1.20.0",
+      "sha256": "1rvyinx7n7mk9b0r4j2jb24771zgjbwm5dr61cgmz9jqfsmrykx4",
       "depends": ["AnnotationHub", "BiocBaseUtils", "BiocFileCache", "ExperimentHub", "HDF5Array", "Matrix", "MultiAssayExperiment", "S4Vectors", "SingleCellExperiment", "SpatialExperiment", "SummarizedExperiment"]
     },
     "SingleMoleculeFootprintingData": {
       "name": "SingleMoleculeFootprintingData",
-      "version": "1.15.0",
-      "sha256": "1nwhlg0adw355xyxr2hb49d9r6r29zr79fdyk50kqjvcbdnb7qn5",
+      "version": "1.16.0",
+      "sha256": "0cb5vrvpz2akzcgd7i24vj1ipxdsm0rw3bvikzyyyc7nyz1dvv0v",
       "depends": ["ExperimentHub"]
     },
     "SomatiCAData": {
       "name": "SomatiCAData",
-      "version": "1.45.0",
-      "sha256": "08s45h068hc8zqa03jyj603byb7rnsmnb16hladwvzr7a4pazq7h",
+      "version": "1.46.0",
+      "sha256": "1v99489kg20pimwdn75blc4ibs67w2z1ghc5lx4366g01kddfivi",
       "depends": []
     },
     "SomaticCancerAlterations": {
       "name": "SomaticCancerAlterations",
-      "version": "1.43.0",
-      "sha256": "1zbf8q7k1jgnycq60kzli8pcvgkd65pr7myd0h5b7shaq2rssqkg",
+      "version": "1.44.0",
+      "sha256": "0fx4pik73d7vlf8vj2wp17wx50ppflakr6bwqwss32yb833bx9cv",
       "depends": ["GenomicRanges", "IRanges", "S4Vectors"]
     },
     "SpatialDatasets": {
       "name": "SpatialDatasets",
-      "version": "1.5.0",
-      "sha256": "17mxzzp569mcs5fmcqqjbv2j35whnxqs1qfahkpn9bq19gcqbnk9",
+      "version": "1.6.0",
+      "sha256": "1dclkq9k31c4vw275dxp2x93p3wg7s14ikl98p6yq1hd3zfsx32q",
       "depends": ["ExperimentHub", "SpatialExperiment"]
     },
     "SpikeIn": {
       "name": "SpikeIn",
-      "version": "1.49.0",
-      "sha256": "0v11h2jzyy4104mngl22rc1lb6rbxx42idq44890w9mf19xpzbnh",
+      "version": "1.50.0",
+      "sha256": "1zmh0w6i1b8vs1rya746jr0b9pghg7f8jvkm03hirni05pb4x68b",
       "depends": ["affy"]
     },
     "SpikeInSubset": {
       "name": "SpikeInSubset",
-      "version": "1.47.0",
-      "sha256": "0lksw5xbjp2l52c03h8ibmg6lb1clkxrxhyi1l83m2panhdbis8j",
+      "version": "1.48.0",
+      "sha256": "0c01lmcqbbn7fhfv3igryiafmjhgsf8rngd5k53jddmbzv2jm5bw",
       "depends": ["Biobase", "affy"]
     },
     "SubcellularSpatialData": {
       "name": "SubcellularSpatialData",
-      "version": "1.3.0",
-      "sha256": "1c2rqwjrs4k6pj0y705yqy1qchm09vdjf1fp5s66hxjc81c7fi46",
+      "version": "1.4.0",
+      "sha256": "08b8239hs9rn2ydl5k04fgr5nyl18bcf4am293qz7pywadkqy44m",
       "depends": ["Matrix", "SpatialExperiment", "dplyr", "hexbin"]
     },
     "TBX20BamSubset": {
       "name": "TBX20BamSubset",
-      "version": "1.43.0",
-      "sha256": "18qc0gy6mllcgdip1xxnz9dzm7hyai460vpr3h90rrwiwrn1czjj",
+      "version": "1.44.0",
+      "sha256": "1jh5gzymmrl1hlc1bmxiij6jaa8w0bchjg5i9vb1hx0nychwif9w",
       "depends": ["Rsamtools", "xtable"]
     },
     "TCGAMethylation450k": {
       "name": "TCGAMethylation450k",
-      "version": "1.43.0",
-      "sha256": "0j19jl4qdb6m8k63234gn59ibcsn88kyfhk6s4vs9pxkvhqjsmhz",
+      "version": "1.44.0",
+      "sha256": "141k9a26nnia6r89y0jvak54pr3qbzwl4x23fsd1n3bvi37znccf",
       "depends": []
     },
     "TCGAWorkflowData": {
       "name": "TCGAWorkflowData",
-      "version": "1.31.0",
-      "sha256": "1xsqbkj9s5k8hl2pyh1liql5l0g0l4g4bm9yy8zi7yiqkzwa0ylr",
+      "version": "1.32.0",
+      "sha256": "1dv471xd051i47pyk3fy46q13c4in6bs0ak5px8wknwk8rzlg00h",
       "depends": ["SummarizedExperiment"]
     },
     "TCGAbiolinksGUI_data": {
       "name": "TCGAbiolinksGUI.data",
-      "version": "1.27.0",
-      "sha256": "01yg2diyf8q0zwnrk7pdiyxsx9w9v9vmyax7yscp9i4hsjrr0wws",
+      "version": "1.28.0",
+      "sha256": "0llg3jgnmixwp6rqrh3vxdlzq34rwn10dkkssb3kdbnkb3kak9mc",
       "depends": []
     },
     "TCGAcrcmRNA": {
       "name": "TCGAcrcmRNA",
-      "version": "1.27.0",
-      "sha256": "0z4gklsa1gixc9m2waxz1da36pky5frrs1mvk0hyx0zp0gn1asmm",
+      "version": "1.28.0",
+      "sha256": "1cc44dw3hmxr5sgcnvcwvhhghjm0dqqhl6pshq0l3mb0xrr72v0k",
       "depends": ["Biobase"]
     },
     "TCGAcrcmiRNA": {
       "name": "TCGAcrcmiRNA",
-      "version": "1.27.0",
-      "sha256": "1vb7x1k7iiii1if70qbrcvxa5chnrnsnj0gn1fqaxhvr2sdr9xvr",
+      "version": "1.28.0",
+      "sha256": "0cykbga58zzi5yb3d00z0yj7jbhxqwxmiik43z9b8cv36965169y",
       "depends": ["Biobase"]
     },
     "TENET_ExperimentHub": {
       "name": "TENET.ExperimentHub",
-      "version": "0.99.3",
-      "sha256": "192kcfq5czww5ip9xz5nzfkg7cxgphzsg6rijzi7i7kla08bsa9s",
+      "version": "1.0.0",
+      "sha256": "0khi9shy3vr15rbqrapm9k9l2byqk0jr6sd3z5bzjika9d4fi2nb",
       "depends": ["ExperimentHub", "GenomicRanges", "MultiAssayExperiment", "SummarizedExperiment"]
     },
     "TENxBUSData": {
       "name": "TENxBUSData",
-      "version": "1.21.0",
-      "sha256": "133g54bbjgx9gskpkgw01gz9adjbqmi8vlchdijih8hpn9bwm5j4",
+      "version": "1.22.0",
+      "sha256": "096c0n07njvvngy8svslh9rwv78kfq461sd7qv3mx44iq04rbld3",
       "depends": ["AnnotationHub", "BiocGenerics", "ExperimentHub"]
     },
     "TENxBrainData": {
       "name": "TENxBrainData",
-      "version": "1.27.0",
-      "sha256": "16rl4gv93yba9kph6dd1gjh8n2j9fmcw6lrnyp8x07qr3mmbcmxh",
+      "version": "1.28.0",
+      "sha256": "0ab2z51inycnb9lx0vjlnl4c5dz6wwqvr5nyb37knng9ndzz966r",
       "depends": ["AnnotationHub", "ExperimentHub", "HDF5Array", "SingleCellExperiment"]
     },
     "TENxPBMCData": {
       "name": "TENxPBMCData",
-      "version": "1.25.0",
-      "sha256": "1lsdyqy9cbdhdswd1x4sf5pykkz9kabgvqmrxgyfnwsv4jb6a5df",
+      "version": "1.26.0",
+      "sha256": "1ylp43701h0pscp4apiinqa00m7wnmr44h7x6qal09pzf01a751v",
       "depends": ["AnnotationHub", "ExperimentHub", "HDF5Array", "SingleCellExperiment"]
     },
     "TENxVisiumData": {
       "name": "TENxVisiumData",
-      "version": "1.15.0",
-      "sha256": "0n4j02cdfh2y8pa1p2s5887d89j1g4zv6j2nkv0lgxrp6j45fq3x",
+      "version": "1.16.0",
+      "sha256": "1jvnj16ijg03qcgclzm2qxp1wsmybicc3yz6w8xjfizmkzbska91",
       "depends": ["ExperimentHub", "SpatialExperiment"]
     },
     "TENxXeniumData": {
       "name": "TENxXeniumData",
-      "version": "1.3.0",
-      "sha256": "11c0yhyfm0x63fq207j2x3mvihnx8wpcvkgnm7xd64q5hnyi15p8",
+      "version": "1.4.0",
+      "sha256": "0v9imi1fjxifl2aay06n5936p3r52xk0vf1v0n93wkia190kncpn",
       "depends": ["BumpyMatrix", "ExperimentHub", "SpatialExperiment", "SpatialFeatureExperiment", "SummarizedExperiment"]
     },
     "TMExplorer": {
       "name": "TMExplorer",
-      "version": "1.17.0",
-      "sha256": "0mzhbhjdwlbx4apvdkhglsmzd0rlymywxgnl89a3hnrnpbf8n0ad",
+      "version": "1.18.0",
+      "sha256": "0bbsk5ny619qpnpl3ii8gnj9a5s1jf7p2nbm631ccdzhfm2xk25d",
       "depends": ["BiocFileCache", "Matrix", "SingleCellExperiment"]
     },
     "TabulaMurisData": {
       "name": "TabulaMurisData",
-      "version": "1.25.0",
-      "sha256": "1w6r58vgkpp4adqy6n6nq1cy6gm3f7y3rxiilnjk20bi63l1lqzq",
+      "version": "1.26.0",
+      "sha256": "08fyvy8ynl23b2x3d2sa0l3iqy7vxr7cfcaia8lwrmnlzwym0dch",
       "depends": ["ExperimentHub"]
     },
     "TabulaMurisSenisData": {
       "name": "TabulaMurisSenisData",
-      "version": "1.13.0",
-      "sha256": "15yzqz2rv4a88nj2q3d9chl7rwpx9hnmv8ylf4lsp2979yd31n62",
+      "version": "1.14.0",
+      "sha256": "1nq2cikyrnk7yld8zfps7hz74da1xnjhz71l3g7mmad9z3nqpnma",
       "depends": ["AnnotationHub", "ExperimentHub", "HDF5Array", "SingleCellExperiment", "SummarizedExperiment", "gdata"]
     },
     "TargetScoreData": {
       "name": "TargetScoreData",
-      "version": "1.43.0",
-      "sha256": "1680743qh69217dvcjr4jr2mmsly6nnnv7rm1f1cnarwzhiwbsf5",
+      "version": "1.44.0",
+      "sha256": "161bmilsnja489ndk9wpcz1fj87s0hh3kn7f9j7hjnbvljhr242q",
       "depends": []
     },
     "TargetSearchData": {
       "name": "TargetSearchData",
-      "version": "1.45.0",
-      "sha256": "1121gfgrar06zj577zwirpddkav33dwdimfavcpcln1rg0h5jaa0",
+      "version": "1.46.0",
+      "sha256": "02407wv7zbn2z83m8xhjlxph1d223zbakmfb4g29ymaysq7sigps",
       "depends": []
     },
     "TimerQuant": {
       "name": "TimerQuant",
-      "version": "1.37.0",
-      "sha256": "0mmx1xd7ccjykij0hg8qbxh7z4nyzg3z6m2ffyqpmznmcgb6yf93",
+      "version": "1.38.0",
+      "sha256": "1ja9dp762p5s5kvx8azkbx112g80bb41wipipp6hbpk1vr7r2lc6",
       "depends": ["deSolve", "dplyr", "ggplot2", "gridExtra", "locfit", "shiny"]
     },
     "TransOmicsData": {
       "name": "TransOmicsData",
-      "version": "1.3.0",
-      "sha256": "1m3llywai1fwj4wvmcybzi2qf0jyx7mafy60pmkx2dsvm25rsh9b",
+      "version": "1.4.0",
+      "sha256": "1rns7kvf1nqbxqyb6sry5y20nm06ggaddysn1qg27mwxr6dhzm1c",
       "depends": ["S4Vectors"]
     },
     "TumourMethData": {
       "name": "TumourMethData",
-      "version": "1.5.0",
-      "sha256": "143mgxgzjlv86bqbn2dnyjlp9sg5p1gb3qv4q8izbxv9v15qnxxi",
+      "version": "1.6.0",
+      "sha256": "0fgrws65cza54b7raj0vk48574xsk2r5q8zn7frxkx186fgz0pal",
       "depends": ["ExperimentHub", "GenomicRanges", "HDF5Array", "R_utils", "SummarizedExperiment", "rhdf5"]
     },
     "VariantToolsData": {
       "name": "VariantToolsData",
-      "version": "1.31.0",
-      "sha256": "1dwq9rzh878hzh2diymggbp8mnrlrpgc3q09lviq0gvg5jpnmxki",
+      "version": "1.32.0",
+      "sha256": "1l1pkigx88ds5kp698lg1a0sa7l0f0ydy0zgzqn3i41168hs5lzc",
       "depends": ["BiocGenerics", "GenomicRanges", "VariantAnnotation"]
     },
     "VectraPolarisData": {
       "name": "VectraPolarisData",
-      "version": "1.11.0",
-      "sha256": "03lxgg1dv5r5crwg4m6vvs8l0h2iwsiva4mm45pw11iq142d72g8",
+      "version": "1.12.0",
+      "sha256": "0wmyxfq96bwv8i0yywz0ib348m4wkkj1knpjndiay940b2m2d4qk",
       "depends": ["ExperimentHub", "SpatialExperiment"]
     },
     "WES_1KG_WUGSC": {
       "name": "WES.1KG.WUGSC",
-      "version": "1.39.0",
-      "sha256": "1mmhajbyivif3lqd1wbx6jrphdpff1mv4lszdvz2bspq0c4imrsf",
+      "version": "1.40.0",
+      "sha256": "0b163f4wzyncwqh683jcqrnrnhbhkshsfmnj96nlv8096ifa6713",
       "depends": []
     },
     "WGSmapp": {
       "name": "WGSmapp",
-      "version": "1.19.0",
-      "sha256": "1d6y5n3j4387fj32zyxxz7x4zc2wcnm2i67nkjp6540pxb2zyvmz",
+      "version": "1.20.0",
+      "sha256": "0sgbm6350dzydl22yfv5p5x07w95mw3v5h6f5ma24vh1ph84f6f4",
       "depends": ["GenomicRanges"]
     },
     "WeberDivechaLCdata": {
       "name": "WeberDivechaLCdata",
-      "version": "1.9.0",
-      "sha256": "0vd231wimlv1cy3s2js8b2yc76w2z6cw2y81d472hm966a2717wl",
+      "version": "1.10.0",
+      "sha256": "03sa1sri10c534wxhv1x2l9i7lginv26s3dv47vvxw2znbfr4hcn",
       "depends": ["ExperimentHub", "SingleCellExperiment", "SpatialExperiment"]
     },
     "XhybCasneuf": {
       "name": "XhybCasneuf",
-      "version": "1.45.0",
-      "sha256": "0y9bwf9jnhjgnv95fd50x28afj2687dw3l5cpd322ihrbc3rh754",
+      "version": "1.46.0",
+      "sha256": "11gvq14f8nnn334q35r6yq8wcjfvn9mhy6v4ixnigvazm6bjvxdx",
       "depends": ["RColorBrewer", "affy", "ath1121501cdf", "tinesath1cdf"]
     },
     "adductData": {
       "name": "adductData",
-      "version": "1.23.0",
-      "sha256": "0nb9b09r7gamn4llb74jygjcry39m2bpvylkz8bjswkmpnigb132",
+      "version": "1.24.0",
+      "sha256": "1j5ya5zv0x7ghcv4vjsm460fiw3943npgdq1lid67dkvplrsjycz",
       "depends": ["AnnotationHub", "ExperimentHub"]
     },
     "affycompData": {
       "name": "affycompData",
-      "version": "1.45.0",
-      "sha256": "1mdrri2l5bi2pnxrhly05x2d4c01k1j5a5dl8sp4mk7j189kapv3",
+      "version": "1.46.0",
+      "sha256": "1dnhshvi6pz5raj565km0mr8iaqklqjjllwzp203bs8a7k4x7f7n",
       "depends": ["Biobase", "affycomp"]
     },
     "affydata": {
       "name": "affydata",
-      "version": "1.55.0",
-      "sha256": "1c7vign64byn1iklc4xir4z10p7jsdkbya903wgnk4miczalldyl",
+      "version": "1.56.0",
+      "sha256": "0va4nyh0waf7ixqgcy6yigzmm763vxfh4wr31mnnps6pjnvx0rgm",
       "depends": ["affy"]
     },
     "airway": {
       "name": "airway",
-      "version": "1.27.0",
-      "sha256": "1qc9q169gw13d5hm59vh6n1saxyrlz3mw475mm2lwxaws4laf984",
+      "version": "1.28.0",
+      "sha256": "0dyw6plyvgf5dayirjrbgahgvfycr6ir8712zx3403ibg01ddlr0",
       "depends": ["SummarizedExperiment"]
     },
     "antiProfilesData": {
       "name": "antiProfilesData",
-      "version": "1.43.0",
-      "sha256": "0mwql2j5jhkm3ma975al8ih80ziyxnak17hm3aqn3s0cxxi6z60z",
+      "version": "1.44.0",
+      "sha256": "0xwlnvgp6vh60qzd7ff9vsrv4a06bqr8cgr13wiwzlx90l11jwyf",
       "depends": ["Biobase"]
     },
     "aracne_networks": {
       "name": "aracne.networks",
-      "version": "1.33.0",
-      "sha256": "14b2zq4760zw2vkfvsxg9q1msa8abc42lyn5i36wi7n5cbcgwrn6",
+      "version": "1.34.0",
+      "sha256": "0b1y9qch8kd9y4rldggh6q9ag17kpqlmx4bmd3v4bvlwa5a9ncj7",
       "depends": ["viper"]
     },
     "bcellViper": {
       "name": "bcellViper",
-      "version": "1.43.0",
-      "sha256": "0yimwbm2b9i2m0aj7ayz9y3pbyw252yaakzpj4cp15vvyakghmfn",
+      "version": "1.44.0",
+      "sha256": "10g0yam4q2z3v1qxj3dp63vkfkqd0l13j7952v1kqjac976gr258",
       "depends": ["Biobase"]
     },
     "beadarrayExampleData": {
       "name": "beadarrayExampleData",
-      "version": "1.45.0",
-      "sha256": "00rxcb0a2yxmxycg79m4cl3nfmrm5fl0pfisv8nxg8nsgf9ab1kn",
+      "version": "1.46.0",
+      "sha256": "0bwsj3qcd88agi1v12z833laz2h13sf6ld6myh1pcg6llp479rk1",
       "depends": ["Biobase", "beadarray"]
     },
     "benchmarkfdrData2019": {
@@ -1409,338 +1409,338 @@
     },
     "beta7": {
       "name": "beta7",
-      "version": "1.45.0",
-      "sha256": "04rk5814cjrpfry34avpy003lw5f6is3nizsp0676sv2w5mh8rqn",
+      "version": "1.46.0",
+      "sha256": "14vq2891nafzwi4pz1cvwa4v11pwgyfrjdhmdwpg3hi2gcidc7ql",
       "depends": ["marray"]
     },
     "biotmleData": {
       "name": "biotmleData",
-      "version": "1.31.0",
-      "sha256": "000cs5gbpc3l45wgmwqcp3fjj7gpmixbqvq4lv4i8pahm659yh80",
+      "version": "1.32.0",
+      "sha256": "0a5qvbbmbb0gv1vh7b3xn3dn9f7ywf85wyahgiai61r4cxhyjl0m",
       "depends": []
     },
     "biscuiteerData": {
       "name": "biscuiteerData",
-      "version": "1.21.0",
-      "sha256": "1q7hfyyq5rhjah19jkxkbcya006ph00sk3hsy5n4yqcj5c3ckzrl",
+      "version": "1.22.0",
+      "sha256": "19pg966r3z65lgip35a5zcjd22z6pvrgxy315r22wxixlb17nrf1",
       "depends": ["AnnotationHub", "ExperimentHub", "GenomicRanges", "curl"]
     },
     "bladderbatch": {
       "name": "bladderbatch",
-      "version": "1.45.0",
-      "sha256": "1mamari26pn6yrn2azyn44rdv5pw8361r76vm7raah5v4zwxz59s",
+      "version": "1.46.0",
+      "sha256": "0fshjsakqxk89xnwlqnsw4jj830630fwbssg749qan6kvjwk2a3l",
       "depends": ["Biobase"]
     },
     "blimaTestingData": {
       "name": "blimaTestingData",
-      "version": "1.27.0",
-      "sha256": "11asl28hziq1zmv1wh6zqr1kfzlikdx24z9sr703fliwqa2222zj",
+      "version": "1.28.0",
+      "sha256": "1nzwqsfr209czbpakk60vz91f3vf69rmxgcav121f2vcq31898a7",
       "depends": []
     },
     "bodymapRat": {
       "name": "bodymapRat",
-      "version": "1.23.0",
-      "sha256": "1qznz8va78k4fj9jnncig6hix2y39kjrf0dqkvn58b61b43v73zk",
+      "version": "1.24.0",
+      "sha256": "00q74bnr8ch4xy8gdmn91rsi9h7g3gbjfz30nmxrab996c8hb4xz",
       "depends": ["ExperimentHub", "SummarizedExperiment"]
     },
     "breakpointRdata": {
       "name": "breakpointRdata",
-      "version": "1.25.0",
-      "sha256": "0z890byfq0lbxvi9d5sy81c3461gyippwfa26pq9wxjbkykny5gk",
+      "version": "1.26.0",
+      "sha256": "00jqc10qylr3ymlw0hkhva2aail95c06w2x3f5g336kd1d473mwh",
       "depends": []
     },
     "breastCancerMAINZ": {
       "name": "breastCancerMAINZ",
-      "version": "1.45.0",
-      "sha256": "1ka95zlb380b7bxw5sshf8ik54w2kmficq7mbb45dp03zs1j97bx",
+      "version": "1.46.0",
+      "sha256": "1wr8r8ibgwpg8pc8y0xhy3w4gjb2sbaljli3cvz46viq1byxjp5h",
       "depends": []
     },
     "breastCancerNKI": {
       "name": "breastCancerNKI",
-      "version": "1.45.0",
-      "sha256": "1skqicgm54p59yskjgfw5jb25zpbqci1mpm6znjgqxw1vk6305g2",
+      "version": "1.46.0",
+      "sha256": "1rykklpsf9w2py7zrfhrigj0fbdfilcc2d9g65c7f9g2x3w4hc4d",
       "depends": []
     },
     "breastCancerTRANSBIG": {
       "name": "breastCancerTRANSBIG",
-      "version": "1.45.0",
-      "sha256": "0qjyzbs4lqvd9883njz4dgvd7ljbq07lsml3k614psn4wsckdw19",
+      "version": "1.46.0",
+      "sha256": "0z4h0zxrq5z2qv9ny5x44vyixd1zwya3xs2a5c569im24awlsjkh",
       "depends": []
     },
     "breastCancerUNT": {
       "name": "breastCancerUNT",
-      "version": "1.45.0",
-      "sha256": "0j83xl0rksib8yqp8nk2pvrlasxihrzfj2vaiml6r05iw0agvc11",
+      "version": "1.46.0",
+      "sha256": "0s5cd5c4zv3fgyc6g9wswy74993vzv5kb3mqpn60c26kr6wwn3zh",
       "depends": []
     },
     "breastCancerUPP": {
       "name": "breastCancerUPP",
-      "version": "1.45.0",
-      "sha256": "07wp0l4vli4qqmqa8phrvcg7sdphdlc3j7n7i9w3cpa534cf9n9h",
+      "version": "1.46.0",
+      "sha256": "1ifs8ip5j9mww84kp1ws34immaqsz1ndkj2szn5a7nh5dxhpvkpw",
       "depends": []
     },
     "breastCancerVDX": {
       "name": "breastCancerVDX",
-      "version": "1.45.0",
-      "sha256": "1risf3l9xcd34sm8rbibd3h7z3a0v37nf5vfviw7n0szwq7i91q4",
+      "version": "1.46.0",
+      "sha256": "193qn72ipyarck5xyibphhbz2cp0wm0adjz2rrmnyyimnc25cblk",
       "depends": []
     },
     "brgedata": {
       "name": "brgedata",
-      "version": "1.29.0",
-      "sha256": "1qcykmk98dvf8naa97nnsd50qmlmynqrmv6xkv8fd4i1a1j4zf9d",
+      "version": "1.30.0",
+      "sha256": "0ckckizyvb11cpp6kyf1wl2vdg55r1zv2yh343r9ifa6icvn7bkp",
       "depends": ["Biobase", "SummarizedExperiment"]
     },
     "bronchialIL13": {
       "name": "bronchialIL13",
-      "version": "1.45.0",
-      "sha256": "0h9nf9ig6wm07nrp6rv0bafyr61vr92wadwg5412afki1kqq027w",
+      "version": "1.46.0",
+      "sha256": "1p2hfcsj6al2v8vcss387fan8njrfkkbkm08ysczfjji3rg9m1va",
       "depends": ["affy"]
     },
     "bsseqData": {
       "name": "bsseqData",
-      "version": "0.45.0",
-      "sha256": "0jaj3vlfgrd0g1b8zw7b5xn1kh466yddawlp3ak236jzscim1lh0",
+      "version": "0.46.0",
+      "sha256": "1x4j7bzkijaqgycixzwm2rl5hasm6gs8d7xvs5iahpl53pvrgmhs",
       "depends": ["bsseq"]
     },
     "bugphyzz": {
       "name": "bugphyzz",
-      "version": "1.1.0",
-      "sha256": "03s8lqlhvw07f3zlwvqg339cz20viwk7bna0wvvdqd9b4jz609hh",
+      "version": "1.2.0",
+      "sha256": "1f37fyj1234bh31m95g79k0l6zmk7wwkd4pdan7xvnhp9xqadq53",
       "depends": ["BiocFileCache", "S4Vectors", "dplyr", "httr2", "purrr", "stringr", "tidyr", "tidyselect"]
     },
     "cMap2data": {
       "name": "cMap2data",
-      "version": "1.43.0",
-      "sha256": "1v7ga4js6ccbg2q38xny520gzhw18wpk8dkza65gcy4cncrijj4j",
+      "version": "1.44.0",
+      "sha256": "16bhzsfrpn87yrj6mwm2ddpkn928hd4c7ysns73k06x4j5wibw9q",
       "depends": []
     },
     "cancerdata": {
       "name": "cancerdata",
-      "version": "1.45.0",
-      "sha256": "0sw9h5601cnqvpwdl2v5gy9vcwwnb7w2wv7gk38dgm64v7rr7pbz",
+      "version": "1.46.0",
+      "sha256": "0dppyr38bxqzvk1fqhk3kg4k4bay9k3l5r7as05g4757aqcsi30f",
       "depends": ["Biobase"]
     },
     "ccdata": {
       "name": "ccdata",
-      "version": "1.33.0",
-      "sha256": "0gff2yrsmnajamygwxgc1zd144crwckiv5n1y52s8ndcmqw9wfr5",
+      "version": "1.34.0",
+      "sha256": "03jisw2hcmfcnz2r22j488d48m70ckz88vh8vcwmql28yq9m7gwb",
       "depends": []
     },
     "celarefData": {
       "name": "celarefData",
-      "version": "1.25.0",
-      "sha256": "1f1b8i3ax6mr3dzqwi9chwnrkvwiik576br51dkcskj4xlasvhdh",
+      "version": "1.26.0",
+      "sha256": "0sg60ikhr9qp7w07li7agg7wcxxg7j2m9lcqdb8lnsm02i1610sr",
       "depends": []
     },
     "celldex": {
       "name": "celldex",
-      "version": "1.17.0",
-      "sha256": "16dg342dlf3d9aj8ms2q0njzm5gqqhy6fffj0pv1jfl2plggjpfs",
+      "version": "1.18.0",
+      "sha256": "1xy670b0gfgk7yp11dywqj2036669z0df38xwfzkxwnkgx76wnm9",
       "depends": ["AnnotationDbi", "AnnotationHub", "DBI", "DelayedArray", "DelayedMatrixStats", "ExperimentHub", "Matrix", "RSQLite", "S4Vectors", "SummarizedExperiment", "alabaster_base", "alabaster_matrix", "alabaster_se", "gypsum", "jsonlite"]
     },
     "cfToolsData": {
       "name": "cfToolsData",
-      "version": "1.5.0",
-      "sha256": "0d57xmvcxchrn0xh7ll2lnkci0naa20x9qv7hzmxpx7g766vwsgl",
+      "version": "1.6.0",
+      "sha256": "1iq0p6x270ha49llmm133hg8vp3xvyd5jg7vcbd7b6dfxjazcps8",
       "depends": ["ExperimentHub"]
     },
     "chipenrich_data": {
       "name": "chipenrich.data",
-      "version": "2.31.0",
-      "sha256": "0mbm3r6vhw8yjkgik122p9axj1nns6gxnbyiy96r0vy87q1p2jln",
+      "version": "2.32.0",
+      "sha256": "10wvklgvw1887z7l9a7f159819628368d29kf0r356n3vd39lky2",
       "depends": ["AnnotationDbi", "BiocGenerics", "GenomeInfoDb", "GenomicRanges", "IRanges", "S4Vectors", "readr", "rtracklayer"]
     },
     "chipseqDBData": {
       "name": "chipseqDBData",
-      "version": "1.23.0",
-      "sha256": "1b6y8yk49y89gwj1i4gbq8m83v2zida8y7g595lng092ak246w0i",
+      "version": "1.24.0",
+      "sha256": "0qmyypc5b8x532rdkx61gjhdz3ypf1kq93nzl7nsmmgk65plgh93",
       "depends": ["AnnotationHub", "ExperimentHub", "Rsamtools", "S4Vectors"]
     },
     "chromstaRData": {
       "name": "chromstaRData",
-      "version": "1.33.0",
-      "sha256": "1piz7jihay3zh3ynabyifvqp9v89fwaw19p6dgf6piqpzbj3k7zg",
+      "version": "1.34.0",
+      "sha256": "10zlb4pk5673mm0dd4dbi7b0m06zd9dysbm9p7izsj1py0k8fg2x",
       "depends": []
     },
     "clustifyrdatahub": {
       "name": "clustifyrdatahub",
-      "version": "1.17.0",
-      "sha256": "1yljk3qxi8fa1bxkhg4wl798j35np86vxivnikj5r36kbrljkl4s",
+      "version": "1.18.0",
+      "sha256": "1k0d2xx2q5wabaibwr30wykxjldfc00jcy6pxv266mn0ggv54wi9",
       "depends": ["ExperimentHub"]
     },
     "cnvGSAdata": {
       "name": "cnvGSAdata",
-      "version": "1.43.0",
-      "sha256": "1h04lpa2lr5qlkdkdzj4v3qws2056pp61bf8isn6rgpgsqz2ld96",
+      "version": "1.44.0",
+      "sha256": "0ipxbx799d1a6lb6sh9fqjk1szpcyip9dyirf8cmqng6mcdkvryl",
       "depends": ["cnvGSA"]
     },
     "colonCA": {
       "name": "colonCA",
-      "version": "1.49.0",
-      "sha256": "02b4rvl4p063240vimjilwak07jhmvqdb66lw131fazci3nhz1wg",
+      "version": "1.50.0",
+      "sha256": "0jr8fcm344gf7f43hlilndjqb0ghsgdx4z3k3dmb1c14bgc2j1f6",
       "depends": ["Biobase"]
     },
     "crisprScoreData": {
       "name": "crisprScoreData",
-      "version": "1.11.0",
-      "sha256": "12nn966nr793hw8l9w3c8rp8fxxl5jnpnjq7q87vjis7k6d9fjr4",
+      "version": "1.12.0",
+      "sha256": "0vg3wqhb1cq39ibfhk5cb67cgfdgz9mzlzfjqa2p55vfibmhlvci",
       "depends": ["AnnotationHub", "ExperimentHub"]
     },
     "curatedAdipoArray": {
       "name": "curatedAdipoArray",
-      "version": "1.19.0",
-      "sha256": "185qnd1f4s4hvf80wijnbrs9qdws4vw12wnlna07zadzpn9rf6v1",
+      "version": "1.20.0",
+      "sha256": "1ywrl8l8hai33a7a1yv4mpcic09vd3ch4626dnl4w19ax1yy8h5m",
       "depends": []
     },
     "curatedAdipoChIP": {
       "name": "curatedAdipoChIP",
-      "version": "1.23.0",
-      "sha256": "01r4gqz92bicbm15c5dfj18yrci9h0dcjiczk12vj7xg47c2m8fw",
+      "version": "1.24.0",
+      "sha256": "1mz7jscr13kvaxwbdwhf0fcmrm108syz13ki3snjah5gmkkrjyq6",
       "depends": ["ExperimentHub", "SummarizedExperiment"]
     },
     "curatedAdipoRNA": {
       "name": "curatedAdipoRNA",
-      "version": "1.23.0",
-      "sha256": "1kb5pn514rdiw0ghwdprmpywazqklxja8ll0s5wnk0a28rccyl9d",
+      "version": "1.24.0",
+      "sha256": "1qrmacnwz0g07pz1c5vkcgc2yj1zwbsfhkiqcsl9npi78k967krj",
       "depends": ["SummarizedExperiment"]
     },
     "curatedBladderData": {
       "name": "curatedBladderData",
-      "version": "1.43.0",
-      "sha256": "1y0vca7f383wrnph2nkmb84q3px6j36k5161r2hmj0zjbq4gmwvw",
+      "version": "1.44.0",
+      "sha256": "0j7nhf900yg1m273j4536j3yd9cbl7w5y3an9kyms3gvlfwssp5f",
       "depends": ["affy"]
     },
     "curatedBreastData": {
       "name": "curatedBreastData",
-      "version": "2.35.0",
-      "sha256": "09ga8d30v11dpa8byamqrrah7rinqsfx5wnfm31mln07nx3zvh74",
+      "version": "2.36.0",
+      "sha256": "1dxlng0s0r3x3yxzv34ffhs3r6ps3rb7dd8ah44b517p6fv220rr",
       "depends": ["Biobase", "BiocStyle", "XML", "ggplot2", "impute"]
     },
     "curatedMetagenomicData": {
       "name": "curatedMetagenomicData",
-      "version": "3.15.0",
-      "sha256": "0h88wz357ln7b2jpjckrg3gv6372lqlgd5lcgk1xchfm7s3878x2",
+      "version": "3.16.1",
+      "sha256": "1v3byngsp9yyngf3i3lcmpcqazs1nk0hkf38by1lgir1an7zci7w",
       "depends": ["AnnotationHub", "ExperimentHub", "S4Vectors", "SummarizedExperiment", "TreeSummarizedExperiment", "dplyr", "magrittr", "mia", "purrr", "rlang", "stringr", "tibble", "tidyr", "tidyselect"]
     },
     "curatedOvarianData": {
       "name": "curatedOvarianData",
-      "version": "1.45.0",
-      "sha256": "1zpxpdr6c69430dh9dlmqd3q24p2gy43xyfrdipk6ixrndkbjqsw",
+      "version": "1.46.0",
+      "sha256": "0kyv8n79k02jnb2xnmqk1rs28bvnxd82wzq2fbpc2rv1qmij7cr1",
       "depends": ["Biobase", "BiocGenerics"]
     },
     "curatedPCaData": {
       "name": "curatedPCaData",
-      "version": "1.3.0",
-      "sha256": "0q262nv152c0xxg1qdix76nljy269plfink5kp3iz04a5k13g7qi",
+      "version": "1.4.0",
+      "sha256": "00lib8hmgdv6pz7kn7z4ra8hj0zsz0kbj4ds37syc4xakwgq6s08",
       "depends": ["AnnotationHub", "ExperimentHub", "MultiAssayExperiment", "RaggedExperiment", "S4Vectors", "reshape2", "rlang"]
     },
     "curatedTBData": {
       "name": "curatedTBData",
-      "version": "2.3.0",
-      "sha256": "0n0rbbjigzmlrl60drnlfphnny9x0bnxxhzxbwdpfim5drr3yj66",
+      "version": "2.4.0",
+      "sha256": "18x2y46jgx2fs2gk7c1fzdmk9mvsr9w5f96ja3dawa02afxavbvw",
       "depends": ["AnnotationHub", "ExperimentHub", "MultiAssayExperiment", "rlang"]
     },
     "curatedTCGAData": {
       "name": "curatedTCGAData",
-      "version": "1.29.2",
-      "sha256": "1g5psdxdnmr1lihsnbp83s1cwcy31w5kmdln5mlhq6q3wrini0rk",
+      "version": "1.30.0",
+      "sha256": "14vb9ny69pjn8wlc85pvah85gacymwm3r88wxfb7d09w9m75r8qn",
       "depends": ["AnnotationHub", "ExperimentHub", "HDF5Array", "MultiAssayExperiment", "S4Vectors", "SummarizedExperiment"]
     },
     "davidTiling": {
       "name": "davidTiling",
-      "version": "1.47.0",
-      "sha256": "1sh8p0wdkhvi9yb9m9vky6j59bkb9d34xz7pizcp91a2j37sxag8",
+      "version": "1.48.0",
+      "sha256": "08zghfvj79wh5v9v6pv2zik5hk2nsrpf7nlz3myk6sav72xffx1j",
       "depends": ["Biobase", "GO_db", "tilingArray"]
     },
     "depmap": {
       "name": "depmap",
-      "version": "1.21.0",
-      "sha256": "0sxlxszvmi4pxdqnrpliw523k10s6dfdicy4bi46dy1yg34yjk40",
+      "version": "1.22.0",
+      "sha256": "1yfprycimjpf3wqvhkam8pckbasdyqwdzb76i8pgjwhwdg3bzc29",
       "depends": ["AnnotationHub", "BiocFileCache", "ExperimentHub", "curl", "dplyr", "httr2", "tibble"]
     },
     "derfinderData": {
       "name": "derfinderData",
-      "version": "2.25.0",
-      "sha256": "0yay5q9gl0a1hr37k97maqfnpv3n02qgzapx3w7aghsyqk1pxr67",
+      "version": "2.26.0",
+      "sha256": "00i6ddc35qig1kny1ysm9avwgjvnryq7n3wwc3kbjh37bq8n7ynb",
       "depends": []
     },
     "diffloopdata": {
       "name": "diffloopdata",
-      "version": "1.35.0",
-      "sha256": "0yhfcv0fl4dzlgid7iqvyza96w68611dc9cr79906vmi414h0xk0",
+      "version": "1.36.0",
+      "sha256": "1dpn8lacg41z95halnm228m748mynjn9irdbyq03jr7pwzbyy4yk",
       "depends": []
     },
     "diggitdata": {
       "name": "diggitdata",
-      "version": "1.39.0",
-      "sha256": "105w6ybj0az8aifbhcya3liypwiwssj2l1nwgh9ym6hwl17capkx",
+      "version": "1.40.0",
+      "sha256": "18v1fmagjiv2afwj40921gx3pafmcsb9minr0cwgdzkk8hx8hq5h",
       "depends": ["Biobase", "viper"]
     },
     "dorothea": {
       "name": "dorothea",
-      "version": "1.19.0",
-      "sha256": "0gw2aj19j6ck0a9xjj1hxj04asjf6x6il2h7bq079prq8c5hcfjm",
+      "version": "1.20.0",
+      "sha256": "1y9makngh6v040vs62njm32zrr7jln4jkxxqkkbqa2lajy7v5n0b",
       "depends": ["bcellViper", "decoupleR", "dplyr", "magrittr"]
     },
     "dressCheck": {
       "name": "dressCheck",
-      "version": "0.45.0",
-      "sha256": "0ww4xfj5wl26zjjminid2hzwc1vp38q77qf3drws7xrlf0fqbwss",
+      "version": "0.46.0",
+      "sha256": "11dcrk6yvccr28vwamksmw6rlxmk1p51lrmcs13j2hj0hg36kdxf",
       "depends": ["Biobase"]
     },
     "dyebiasexamples": {
       "name": "dyebiasexamples",
-      "version": "1.47.0",
-      "sha256": "1wcimlsqsp307rxd9v9b71ir37xl541ihdx69k67310x9svz7xa8",
+      "version": "1.48.0",
+      "sha256": "12jx3ws9dvh5d96mvs51pi98ip3vca1pfndg50hy82r42k0wq1d5",
       "depends": ["GEOquery", "marray"]
     },
     "easierData": {
       "name": "easierData",
-      "version": "1.13.0",
-      "sha256": "0g2phlp0idqcj1hrabdqzxg7x4mgc7jhbah5wv3kqfz9ggxi11zd",
+      "version": "1.14.0",
+      "sha256": "02y6kk2wm8qd5hqrfkj4zfvyxbf2x2hjmkjad7fh20k5ym8qlwxn",
       "depends": ["AnnotationHub", "ExperimentHub", "SummarizedExperiment"]
     },
     "ecoliLeucine": {
       "name": "ecoliLeucine",
-      "version": "1.47.0",
-      "sha256": "18bsdl1z5g1rvr673i9cxvakx0avkw1la353ardyyd46y86ggmyp",
+      "version": "1.48.0",
+      "sha256": "0rbglhiq9c8wvbz2680ibmv3k8f2ggkxcnjj2zd8x4g4drny65w0",
       "depends": ["affy", "ecolicdf"]
     },
     "emtdata": {
       "name": "emtdata",
-      "version": "1.15.0",
-      "sha256": "0hlq79gm1g8z5j85wmvsmrxf0rcbfhi4pzzll12q1r89wqi27ak3",
+      "version": "1.16.0",
+      "sha256": "033jn8q5vwpc36mcxrzp99ik25svfykqq65bnp5phdwjvih64lhh",
       "depends": ["ExperimentHub", "SummarizedExperiment", "edgeR"]
     },
     "eoPredData": {
       "name": "eoPredData",
-      "version": "1.1.0",
-      "sha256": "0jiyj7ld65jkhapvv64x571yjrykrvg7c26vr1ir50g9wl7i0dzp",
+      "version": "1.2.0",
+      "sha256": "1dijycf99lb8f9nb8pkrawvgzgs4h7i1y3ib7fw7yi12dy200jrn",
       "depends": ["ExperimentHub"]
     },
     "epimutacionsData": {
       "name": "epimutacionsData",
-      "version": "1.11.0",
-      "sha256": "0f1bhp16qihlrfjk8sw09kyyjn281cqpzr94zz8z18hxjqy9d47p",
+      "version": "1.12.0",
+      "sha256": "1hlip2wck4fi56lih6a14kqjjy49w7m5nrpbpvirjzfji6h6brb6",
       "depends": []
     },
     "estrogen": {
       "name": "estrogen",
-      "version": "1.53.0",
-      "sha256": "01rg4wiywqcb1chm4acnbplqkqv6s670vhn1sg3d0jacfxgsywc2",
+      "version": "1.54.0",
+      "sha256": "0nz25fggd7f865h4fhjn9ag1i358jq5i9pa3zysqk96cfpi7x0pr",
       "depends": []
     },
     "etec16s": {
       "name": "etec16s",
-      "version": "1.35.0",
-      "sha256": "1kx4cb4ck9mc7xlgj7n9c329qx7yicnwapgz8khd9bgpf9jv2c6n",
+      "version": "1.36.0",
+      "sha256": "0v79vik46h5j0vzhbiwqjs84w2yfmlm7hfipm0z01c4n7887jlf8",
       "depends": ["Biobase", "metagenomeSeq"]
     },
     "ewceData": {
       "name": "ewceData",
-      "version": "1.15.0",
-      "sha256": "0dv38j196nzb15krfh3jhd0njgcsc8520q5rl4nrdhxikvyf60hx",
+      "version": "1.16.0",
+      "sha256": "063q1pxjxqqv903rdfdchsd3gmsb02z3ayqagnik863jlw18c8jq",
       "depends": ["ExperimentHub"]
     },
     "faahKO": {
@@ -1751,392 +1751,392 @@
     },
     "fabiaData": {
       "name": "fabiaData",
-      "version": "1.45.0",
-      "sha256": "0f0ykj7aahwval4yr8bwgfvcrxvgancfrpi9pwnfw3my1hwack53",
+      "version": "1.46.0",
+      "sha256": "0brfs6bb2r8qnw2ngiq41mwv3m7vjz1g8qrg7sbp8b8lmy7dfxdj",
       "depends": ["Biobase"]
     },
     "ffpeExampleData": {
       "name": "ffpeExampleData",
-      "version": "1.45.0",
-      "sha256": "15k0pcgzwg2mpbq7wj788p1pl1pdmvnz96p1ngz4blw7q82wvfkh",
+      "version": "1.46.0",
+      "sha256": "05pzsm2vwpd4hq50h2ap6hhh3j1bairc0q2gmpd192jng1y1nkcp",
       "depends": ["lumi"]
     },
     "fibroEset": {
       "name": "fibroEset",
-      "version": "1.49.0",
-      "sha256": "1fsdk1rlnz9hyg5avzb4ll5x2p4h2a4jxmbmv052bs7h6hby2ihv",
+      "version": "1.50.0",
+      "sha256": "10kr4b7lvaqa9s6whq5sm29wbv9r0ml83jrh0asnkync48pjykns",
       "depends": ["Biobase"]
     },
     "fission": {
       "name": "fission",
-      "version": "1.27.0",
-      "sha256": "00ldnmpm7rn5jixqb18l4n2zhn4jwiryliwrydfscnwdx4kghpg2",
+      "version": "1.28.0",
+      "sha256": "0xxs04w924lpkm1bbi4zxg9mcy6hgqvjnmj44sq48140rns0vgv5",
       "depends": ["SummarizedExperiment"]
     },
     "flowPloidyData": {
       "name": "flowPloidyData",
-      "version": "1.33.0",
-      "sha256": "0f9jb1z3f9a3r7k7ar50i2jbdnnxxww2ricsplsyfs96kcpjac8k",
+      "version": "1.34.0",
+      "sha256": "1pwrrh5rjpzazl1l7qhlil29ik346xvii4gvd6zjnga71qwx9wb9",
       "depends": []
     },
     "flowWorkspaceData": {
       "name": "flowWorkspaceData",
-      "version": "3.19.0",
-      "sha256": "0lsf6miqqd7qzgjgr8kq6m84ax528hy54fxbjlfhnfw4wyqghsvq",
+      "version": "3.20.0",
+      "sha256": "1z0fdfczxnpw7glb30250andia4rq25akb6mg3vyhknx6lc7iy9g",
       "depends": []
     },
     "fourDNData": {
       "name": "fourDNData",
-      "version": "1.7.0",
-      "sha256": "1lk8l5vvlqkk9xrqpvh7qyl305yprpqdrn4gbkgywhdwjl26a363",
+      "version": "1.8.0",
+      "sha256": "0virkcsp0nj7wl24r3i1zk2bl3fjhnhli5lzkyi3wpfsipg7wxxn",
       "depends": ["BiocFileCache", "GenomicRanges", "HiCExperiment", "IRanges", "S4Vectors"]
     },
     "frmaExampleData": {
       "name": "frmaExampleData",
-      "version": "1.43.0",
-      "sha256": "19dmr2piyygvv20zmy00nzr8rv20wsqw1l5wgcc8xx12h86wizps",
+      "version": "1.44.0",
+      "sha256": "0pn4r720j1dbspwd01p4vld94w0vj90zzrl50flxvaksz46xhmjy",
       "depends": []
     },
     "furrowSeg": {
       "name": "furrowSeg",
-      "version": "1.35.0",
-      "sha256": "0aih9f2j38aza04r52xx4z4ccxgz9dzng6rgdglx4kgxa093fz02",
+      "version": "1.36.0",
+      "sha256": "0ad8csw97kg64f1vgzbx6sbz33xjvnrw5l7p5cx9z78n5r5sjvzj",
       "depends": ["EBImage", "abind", "dplyr", "locfit", "tiff"]
     },
     "gDNAinRNAseqData": {
       "name": "gDNAinRNAseqData",
-      "version": "1.7.0",
-      "sha256": "03dm0h7vmdbnb2a6da3xswrzp94fzbn6n6rv4nifrnjdaxyn2k2m",
+      "version": "1.8.0",
+      "sha256": "0cypjsqwwzx0yqhcxr0k42x662y8dyaaq27z79i1zkmvswikr536",
       "depends": ["BiocGenerics", "ExperimentHub", "RCurl", "Rsamtools", "XML"]
     },
     "gDRtestData": {
       "name": "gDRtestData",
-      "version": "1.5.1",
-      "sha256": "1bzqj5q5bfswip8iagxjr7nbls3wfh8gm1p6vi9iynk9fgr28xzi",
+      "version": "1.6.0",
+      "sha256": "0s6b1d4zs4nr4m561cj055ywq21490f08if3qabs5ypadx819j7h",
       "depends": ["checkmate", "data_table"]
     },
     "gageData": {
       "name": "gageData",
-      "version": "2.45.0",
-      "sha256": "1mx72mwvdwc05l2qp6a99sn28y0vckdgjjvg3lmvppixhrg89jc1",
+      "version": "2.46.0",
+      "sha256": "0654hcq1qnlkc2xkk2nz88iwa4d6pfa2qz6aghlqv40dcdm0j9w7",
       "depends": []
     },
     "gaschYHS": {
       "name": "gaschYHS",
-      "version": "1.45.0",
-      "sha256": "0pk5yzxhi90wfrahbsh3dhl2xf9x1lkbc2qghbc6jzccm4bq9a7m",
+      "version": "1.46.0",
+      "sha256": "0grc56qla4pccjqjdyv4q3gp8kdy8zss0l9nc6jlx2vikjgylf7a",
       "depends": ["Biobase"]
     },
     "gcspikelite": {
       "name": "gcspikelite",
-      "version": "1.45.0",
-      "sha256": "15ad3ncd63bqmz3s1kjw0qwgqcxaw1zx6lhrfpi14qyr231r88a0",
+      "version": "1.46.0",
+      "sha256": "06fnnc6h32fql1zr2y2nc6qab7zkh8i335h9d3sfj3z4dp7ic8dp",
       "depends": []
     },
     "geneLenDataBase": {
       "name": "geneLenDataBase",
-      "version": "1.43.0",
-      "sha256": "08k6mh6w8f3vj0x0f94dqq4lqjxn7rcysh9c5bwmxm8ihmypbkia",
+      "version": "1.44.0",
+      "sha256": "0chmz1xl08cf9gvr8shk3jx8xaw4iqw53p0l2bblii7qlrxkympa",
       "depends": ["GenomicFeatures", "rtracklayer", "txdbmaker"]
     },
     "genomationData": {
       "name": "genomationData",
-      "version": "1.39.0",
-      "sha256": "0pn0rgmx8lk5vz2s4pd6y43sj1ybrvy5adjk8hsx8cpc1ab8jx45",
+      "version": "1.40.0",
+      "sha256": "0x7189g4bhh279h2zb60gpfvs1ipjr8pdn310kqnxsk9rgc5l8w4",
       "depends": []
     },
     "golubEsets": {
       "name": "golubEsets",
-      "version": "1.49.0",
-      "sha256": "0mchxhzaymrhvgim2ghanq6s29366pi5aljszwa1lkkkky0vpwip",
+      "version": "1.50.0",
+      "sha256": "1qgh3c3yq7f8nqqgwzgykcl3qxjjb9xfgybq55hqqa8s3125nxgs",
       "depends": ["Biobase"]
     },
     "gpaExample": {
       "name": "gpaExample",
-      "version": "1.19.0",
-      "sha256": "1j1jm3a3wb2z0yjx8msmjvsb57r6w3q39jiawainq7fi533256ch",
+      "version": "1.20.0",
+      "sha256": "1frbawqv4l5790rl1q5x9i3ld5lk80jl8wdrjy9cfknm58xrwhiq",
       "depends": []
     },
     "grndata": {
       "name": "grndata",
-      "version": "1.39.0",
-      "sha256": "0krvxj66vnh2l88cn6jdlygnqwbkyy37acpnz064c7ka3mp663rw",
+      "version": "1.40.0",
+      "sha256": "1can1wqg3zmny7pqxxhh6488rjhsx9ynw2f6j6q047k468igx0c4",
       "depends": []
     },
     "h5vcData": {
       "name": "h5vcData",
-      "version": "2.27.0",
-      "sha256": "1778f8h4f3caw7xcndk5h211vf9n5lgdvjl22jdx44z3ivrvkdkw",
+      "version": "2.28.0",
+      "sha256": "0r2hpx30l9xg690l4ab01v6vvr15r9s24f58bkr4v8prdji8gkf3",
       "depends": []
     },
     "hapmap100khind": {
       "name": "hapmap100khind",
-      "version": "1.49.0",
-      "sha256": "19wkiq9l2wq7mq4mjjx7nvl9bmndyjfw67rla5g2ggsq4ybzxgvz",
+      "version": "1.50.0",
+      "sha256": "054kx5r7wpz0g8damyq5cplv5hkbzdnhshmasmjh06wai24v5g0d",
       "depends": []
     },
     "hapmap100kxba": {
       "name": "hapmap100kxba",
-      "version": "1.49.0",
-      "sha256": "0l2m7rsks9iry1dkba970jr0j7sn7sj2bcrpcbxbf84nkkgqimj8",
+      "version": "1.50.0",
+      "sha256": "0bjg4iy9ypc6xd129zprwrwbg9q6kvwb18iqdk3483c1siwppmc7",
       "depends": []
     },
     "hapmap500knsp": {
       "name": "hapmap500knsp",
-      "version": "1.49.0",
-      "sha256": "0dxf9kx32q5inb42i97bn7d65w9f9aw4gmqwrspsbms8fnzq50nb",
+      "version": "1.50.0",
+      "sha256": "1jm1frcibnvc3xc06397dzza3m5jrf77h4dghks5vw4fvyq5pd6x",
       "depends": []
     },
     "hapmap500ksty": {
       "name": "hapmap500ksty",
-      "version": "1.49.0",
-      "sha256": "0lpajxf4bi0np8cn70wd4klwwhy4hf326djhk5sqdszh1xqskwyx",
+      "version": "1.50.0",
+      "sha256": "1jcmi8f38nq2qkicmg5vrxj7n250dsr6346ncznrkzy0gz3839s4",
       "depends": []
     },
     "hapmapsnp5": {
       "name": "hapmapsnp5",
-      "version": "1.49.0",
-      "sha256": "1pjdpr8rw0cb22psxn6w6qlm6g4h38m7j9v2hl7r7x70mgs6mw26",
+      "version": "1.50.0",
+      "sha256": "0ifan67mcbcv9ivw2wkdd6r04j2f9dr5mwnk5dzw3krc99qpk7sm",
       "depends": []
     },
     "hapmapsnp6": {
       "name": "hapmapsnp6",
-      "version": "1.49.0",
-      "sha256": "0vi3vxj72d5x5gr1shgkxsr01k7jclyr5gnzkqcyp6izwqqpa2ab",
+      "version": "1.50.0",
+      "sha256": "059qh9b35506j31f0fjf55awapiznxngz70qa4hpcyj2s7v918rp",
       "depends": []
     },
     "harbChIP": {
       "name": "harbChIP",
-      "version": "1.45.0",
-      "sha256": "0xzzq1j5rdj5q3h0laavksc43zmxn964v5wkaqkbc4ycha64h11l",
+      "version": "1.46.0",
+      "sha256": "0xi7s76v1rbg7fi20faalz41cvsy8v7050yz2kb3f0f89hin6hai",
       "depends": ["Biobase", "Biostrings", "IRanges"]
     },
     "healthyControlsPresenceChecker": {
       "name": "healthyControlsPresenceChecker",
-      "version": "1.11.0",
-      "sha256": "084yjf1cr6lsk6fn3cf9d15bp555ldimyrzakvkmd63fw3j8dwpz",
+      "version": "1.12.0",
+      "sha256": "1i9rwpbri1hydq1yqyjiwm7c5skl033glvyzp4zr9irx0d8gqzmj",
       "depends": ["GEOquery", "geneExpressionFromGEO", "magrittr", "xml2"]
     },
     "healthyFlowData": {
       "name": "healthyFlowData",
-      "version": "1.45.0",
-      "sha256": "05ilvfvza7h6hx2m6g3zllpm8q9nc21h9g7myccfbzvrhgcvg3d5",
+      "version": "1.46.0",
+      "sha256": "1s59j3yv90n4pmbpl9p61i9vf2j56msc18140sk3ifxrmqjjbfz6",
       "depends": ["flowCore"]
     },
     "hgu133abarcodevecs": {
       "name": "hgu133abarcodevecs",
-      "version": "1.45.0",
-      "sha256": "0az3h0pmh9fzdndy9kiyr0kiqw7rf1szfqw94bq1qpdfdbxcp3d2",
+      "version": "1.46.0",
+      "sha256": "1ldx7614bq1mijqppk9x9672k7ddsnnihjdjc887b161bvcx42ml",
       "depends": []
     },
     "hgu133plus2CellScore": {
       "name": "hgu133plus2CellScore",
-      "version": "1.27.0",
-      "sha256": "0ll5qgvynjv96wivry4a0lnbfwc44z25jjndjw6zgcczd7hfsfyc",
+      "version": "1.28.0",
+      "sha256": "1naym2aikpj218l60ivfsfrxmzlvrazja6n6ffd6qzzmsdbxrxy7",
       "depends": ["Biobase"]
     },
     "hgu133plus2barcodevecs": {
       "name": "hgu133plus2barcodevecs",
-      "version": "1.45.0",
-      "sha256": "1za9x3jgr3q285yf38vlwm53pl9iy28ibfbgin4gnkn61d9225h9",
+      "version": "1.46.0",
+      "sha256": "0g24k5jnrx9dq9k3w10bc1ffwf6nz4k7pifkq4x6m5g83c8bcrqv",
       "depends": []
     },
     "hgu2beta7": {
       "name": "hgu2beta7",
-      "version": "1.47.0",
-      "sha256": "1fzy0v2q1313z7czbbmbrcd1jyka0a4lzlfkcgxacabc3x8143rp",
+      "version": "1.48.0",
+      "sha256": "0l63dic4b64r9mc0b68hb1a3mv5yz8iav95a4wxj5xx1fzhqvm0m",
       "depends": []
     },
     "homosapienDEE2CellScore": {
       "name": "homosapienDEE2CellScore",
-      "version": "1.3.0",
-      "sha256": "15y1khwx9gklvkszfd4ld8rnbldma1gphghzbyz2hk8i922b9ic4",
+      "version": "1.4.0",
+      "sha256": "1b34l52z6kiwaxfqajsz7h83a3cwkx1j4nznvm7c3q0lb8nzhfbb",
       "depends": ["BiocGenerics", "DESeq2", "ExperimentHub", "MatrixGenerics", "Rtsne", "S4Vectors", "SummarizedExperiment", "getDEE2"]
     },
     "humanHippocampus2024": {
       "name": "humanHippocampus2024",
-      "version": "0.99.8",
-      "sha256": "0k0km931n3x2md9h3a6d3h8yxxq18pic7dbwmf9g637ril9j3xpy",
+      "version": "1.0.0",
+      "sha256": "06n4qx0j4drmkampwwbsiclz4cyv6r7r35yqaf6xlrv2pxp694b2",
       "depends": ["ExperimentHub", "SpatialExperiment", "SummarizedExperiment"]
     },
     "humanStemCell": {
       "name": "humanStemCell",
-      "version": "0.47.0",
-      "sha256": "1rpin11gg4g683cc8v1z97imr0kp3ixdbh9yllw0vskfgk0m0m01",
+      "version": "0.48.0",
+      "sha256": "1g4yvxhfmfibb3mz0y1rb1699qasrpp4xgz5z719lbv97w051196",
       "depends": ["Biobase", "hgu133plus2_db"]
     },
     "imcdatasets": {
       "name": "imcdatasets",
-      "version": "1.15.0",
-      "sha256": "1292zg2was67sx8qlq468ls341rndrf5ai76wmyqiaqavw57ibq4",
+      "version": "1.16.0",
+      "sha256": "1zw8b512633ms6azaw30a9f003vrv29cax5hmn0gnxsl8qsv60rz",
       "depends": ["DelayedArray", "ExperimentHub", "HDF5Array", "S4Vectors", "SingleCellExperiment", "SpatialExperiment", "cytomapper"]
     },
     "kidpack": {
       "name": "kidpack",
-      "version": "1.49.0",
-      "sha256": "1dkirznpws0h5sg4yknh4yhbgiq2g3mf2n7pd9djb741c5w0ajid",
+      "version": "1.50.0",
+      "sha256": "1h73xym3kaxwn6c8g2fdkxijfb111x9cf7qgv52c43k9c0vbqql0",
       "depends": ["Biobase"]
     },
     "leeBamViews": {
       "name": "leeBamViews",
-      "version": "1.43.0",
-      "sha256": "0nc7irfb44s0hzax6ng78460v461zr8xv8cxzkaw2j1kbafs1v46",
+      "version": "1.44.0",
+      "sha256": "1qlynyxr9vkm9mqclmkzs039zm5dr9x3a3v0cc2z97h9r1cbw2iw",
       "depends": ["BSgenome", "Biobase", "GenomicAlignments", "GenomicRanges", "IRanges", "Rsamtools", "S4Vectors"]
     },
     "leukemiasEset": {
       "name": "leukemiasEset",
-      "version": "1.43.0",
-      "sha256": "0rh4p3vkyh238mhg3xhp6pw0qsd32ciybk79c5h091iypifnjl2v",
+      "version": "1.44.0",
+      "sha256": "0a9njlj65s57all08x0l75zvwpid4c1ri2dl2lr9qlfb4bkksh7b",
       "depends": ["Biobase"]
     },
     "lumiBarnes": {
       "name": "lumiBarnes",
-      "version": "1.47.0",
-      "sha256": "1bzychb6wwy5aqm2pyp95ixxvdrqm1dhr7dfx67z81b2zi7wfcc5",
+      "version": "1.48.0",
+      "sha256": "0gv47xqc50nlmqnqfp2zidfdnr7706lvfsb94c3qbqa8dn9k3wkc",
       "depends": ["Biobase", "lumi"]
     },
     "lungExpression": {
       "name": "lungExpression",
-      "version": "0.45.0",
-      "sha256": "1psl42h6crzlaij7ppg8ddw9zycr4c3iizs1qasxd3j97hhacwpf",
+      "version": "0.46.0",
+      "sha256": "0ha34i1jy0lf80crxbm225hxny6kvmpi2j54zwaifyvm550ad7xl",
       "depends": ["Biobase"]
     },
     "lydata": {
       "name": "lydata",
-      "version": "1.33.0",
-      "sha256": "1bpm86m22pvsmbg8fy3bvi4z20sxx6vd1mrvj43lipill2mrasbr",
+      "version": "1.34.0",
+      "sha256": "0kk79mik1yn3kzx6nb2sm2q7i1qsv9qjyidbnnb4glrjd36khx81",
       "depends": []
     },
     "mCSEAdata": {
       "name": "mCSEAdata",
-      "version": "1.27.1",
-      "sha256": "1919hwlc7r5yp7jqghh428m6fmmm95ja33brx7lqkn3dqgw6zbhf",
+      "version": "1.28.0",
+      "sha256": "0rqk42sbrrhd28fasg6p64cdpiil9ipv98jwlhb13bqmfpw70p0y",
       "depends": ["GenomicRanges"]
     },
     "macrophage": {
       "name": "macrophage",
-      "version": "1.23.0",
-      "sha256": "041w6vdm38qy6c5z2qzakbm11l37rr1qfwml4f8h7mbgs43n9l5h",
+      "version": "1.24.0",
+      "sha256": "1hx5hv7nry55cf5qffc61swbcia8dny6jppka1n9jj881pkvwz0q",
       "depends": []
     },
     "mammaPrintData": {
       "name": "mammaPrintData",
-      "version": "1.43.0",
-      "sha256": "01k8rm628bc15lshpb39j3pdj298vk80f50c0cwfblzqi3fy0k9j",
+      "version": "1.44.0",
+      "sha256": "1zav169428hj0rryxwf58mwiifzhxynbxp5gxa55203v0y2dqmb0",
       "depends": []
     },
     "maqcExpression4plex": {
       "name": "maqcExpression4plex",
-      "version": "1.51.0",
-      "sha256": "0cyfaw9gv6n41yhxf4dpdm0372xqbymfqhicv3p4i7w30bnfhr4y",
+      "version": "1.52.0",
+      "sha256": "09j7rkdwns21i6jl3pgpcc7fz4m50lr1swpfw4cz8gh3w3xxjlkg",
       "depends": []
     },
     "marinerData": {
       "name": "marinerData",
-      "version": "1.7.0",
-      "sha256": "1icl7i9nix1kxhicy99hfvqlwa91q7dcrkb8zlnb7sfmn0i76j3n",
+      "version": "1.8.0",
+      "sha256": "0z9i4j7j2smzpy6rv8mbllz8xp676pjrmqk4v0pd64h13pxk9gb6",
       "depends": ["ExperimentHub"]
     },
     "mcsurvdata": {
       "name": "mcsurvdata",
-      "version": "1.25.0",
-      "sha256": "0dbid6pfxwhh9ywqkza7cdr8sql5cwm7n15fmkp0d4x56kx2lriv",
+      "version": "1.26.0",
+      "sha256": "0bqivqxmiz1ydikkx12yakrbyqx8siqfrsh5v8fhgc9jz9i2kldq",
       "depends": ["AnnotationHub", "Biobase", "ExperimentHub"]
     },
     "metaMSdata": {
       "name": "metaMSdata",
-      "version": "1.43.0",
-      "sha256": "1ycfasldkgiygq8xf72c9wfhkfcw1jjnjcnk59dydvf70ppzf4sv",
+      "version": "1.44.0",
+      "sha256": "0syqbh12lpblswwhb3f1fh4sp7vdmgkykrqxvcmb3kp48wmqvp9a",
       "depends": []
     },
     "methylclockData": {
       "name": "methylclockData",
-      "version": "1.15.0",
-      "sha256": "0apvvidw6cwr2mfglysad5sfam5wj9ipjns5jsspmhwbg7wz1kxp",
+      "version": "1.16.0",
+      "sha256": "1ycbf8qagcx02xhcjya3a4841ggyn0cmbhkm81hd7yxjmk094m4c",
       "depends": ["ExperimentHub", "ExperimentHubData"]
     },
     "miRNATarget": {
       "name": "miRNATarget",
-      "version": "1.45.0",
-      "sha256": "0xcrxjnf6xyj8mfxz59v69vb18ffgyz616wj919g666mw2syc43p",
+      "version": "1.46.0",
+      "sha256": "14gq4w1aq10jdabnnxp0r6x2qqg2al9zkl3kqhgl4fvyl43a96k2",
       "depends": ["Biobase"]
     },
     "miRcompData": {
       "name": "miRcompData",
-      "version": "1.37.0",
-      "sha256": "0a9wi0hy5mnqqwgfsi4pl748454is4q7mvf2c7pbjadwpx3dv4ha",
+      "version": "1.38.0",
+      "sha256": "05lvx7i66wvxnzas6r3g4d7lwm55knxgjmqqccwwca9h6d4dvjwz",
       "depends": []
     },
     "microRNAome": {
       "name": "microRNAome",
-      "version": "1.29.0",
-      "sha256": "0phw5pp0v2405s4p9xfn9jxiwq17v2c2dzyxdz1xi697vjabr74g",
+      "version": "1.30.0",
+      "sha256": "15wgmm2475knamin0cyqx4c76gmmri52wclrj6pg6s9mdib7bxi7",
       "depends": ["SummarizedExperiment"]
     },
     "microbiomeDataSets": {
       "name": "microbiomeDataSets",
-      "version": "1.15.0",
-      "sha256": "0p8smyqv10nvjsz2nniwm7pmnzbxibvv5k0snxibdvdmnamjnbhr",
+      "version": "1.16.0",
+      "sha256": "17qmij0hlwr8ddg1xn7j8k50rl1jzcfr6hax810bc3wxzza9js1l",
       "depends": ["BiocGenerics", "Biostrings", "ExperimentHub", "MultiAssayExperiment", "SummarizedExperiment", "TreeSummarizedExperiment", "ape"]
     },
     "minfiData": {
       "name": "minfiData",
-      "version": "0.53.0",
-      "sha256": "0cvhi0nfdfgx1g0799hn27xha8kgi3bfaa56bm3i2ygkbl0hkflr",
+      "version": "0.54.0",
+      "sha256": "15gdcf4p7w0hw5v573znhbgdjdd59j60fbrxhj4yw90fi9a7kylj",
       "depends": ["IlluminaHumanMethylation450kanno_ilmn12_hg19", "IlluminaHumanMethylation450kmanifest", "minfi"]
     },
     "minfiDataEPIC": {
       "name": "minfiDataEPIC",
-      "version": "1.33.0",
-      "sha256": "1ig3vi1182c70msfkjmh0fk8697zw5cymm5ikk1zhjkwdr7d5l9b",
+      "version": "1.34.0",
+      "sha256": "0flf14lrcrj9fz83zl24zl857wkx5m92z62aabrkdc7q61smavla",
       "depends": ["IlluminaHumanMethylationEPICanno_ilm10b2_hg19", "IlluminaHumanMethylationEPICmanifest", "minfi"]
     },
     "minionSummaryData": {
       "name": "minionSummaryData",
-      "version": "1.37.0",
-      "sha256": "1n62qzlcfsy9shqxv0ykhpg45cabbl4m7df0lg7664wn7vaah1xx",
+      "version": "1.38.0",
+      "sha256": "0gzgl18nrwijw0zd8s04v8pk3m744aypcww47ssh1bpxn4af02lv",
       "depends": []
     },
     "mosaicsExample": {
       "name": "mosaicsExample",
-      "version": "1.45.0",
-      "sha256": "1cvc6sgsh9sb2j1y0xsh71sym2cyqcbk9nng5x6kc6vbxmyhrkh1",
+      "version": "1.46.0",
+      "sha256": "0b5hl18092057qj1xqinvcrk5f6z5av0ii0cm059dyjc2srk0xlq",
       "depends": []
     },
     "mouse4302barcodevecs": {
       "name": "mouse4302barcodevecs",
-      "version": "1.45.0",
-      "sha256": "056vvpqpnwszvqqgb7brs2qpf4ykabzfr905fvqnz4pgz90kz1mm",
+      "version": "1.46.0",
+      "sha256": "0rx2an10s089s418hlcyafyzrmkyawnj1fdd236afswpc44is34y",
       "depends": []
     },
     "msPurityData": {
       "name": "msPurityData",
-      "version": "1.35.0",
-      "sha256": "0h35q8sggh55rlka13rr7aknqijl1ic8ba82k58im3gm96qfrkbi",
+      "version": "1.36.0",
+      "sha256": "0dna54y2rc1dm42i7lg707jq35dv2xwrv4fj3d06qaflj2rgwzgp",
       "depends": []
     },
     "msd16s": {
       "name": "msd16s",
-      "version": "1.27.0",
-      "sha256": "1j5kkkbsgwckjavjlxgzfrvrxs25n76kd182sviggdfq3fmj6nxp",
+      "version": "1.28.0",
+      "sha256": "16n944j8azzrmj5ymb1nkwg6jh0fls9ww6l5bjzch1m2prjlkxbl",
       "depends": ["Biobase", "metagenomeSeq"]
     },
     "msdata": {
       "name": "msdata",
-      "version": "0.47.0",
-      "sha256": "136dddva2cyd14y39vqwbyryrllla00xkrg2w7fqz3xnin9wsw2m",
+      "version": "0.48.0",
+      "sha256": "1p8clsmsdlgjxw6lwifx6awwnskj7ygfidv3zp9al98m28jfflpc",
       "depends": []
     },
     "msigdb": {
       "name": "msigdb",
-      "version": "1.15.0",
-      "sha256": "1kw0dc7mpz1a01q804s6m22yk8a86i4hxk94gnyw815d69izzzkf",
+      "version": "1.16.0",
+      "sha256": "1ksz1bdhskjhrcfqc9ab2wf2rrh2r11yygznhzzhlgpf1fbbh4f8",
       "depends": ["AnnotationDbi", "AnnotationHub", "ExperimentHub", "GSEABase", "org_Hs_eg_db", "org_Mm_eg_db"]
     },
     "msqc1": {
       "name": "msqc1",
-      "version": "1.35.0",
-      "sha256": "0bprdnzz86hvw0394lcskpx79zrb26q44s6rrx9fvl797l1hkgmp",
+      "version": "1.36.0",
+      "sha256": "1c1s5cf3cmvh8bva5nm0qcm4063qwk681yq60m5apiq04yrqbdg4",
       "depends": ["lattice"]
     },
     "mtbls2": {
@@ -2147,236 +2147,236 @@
     },
     "muSpaData": {
       "name": "muSpaData",
-      "version": "0.99.5",
-      "sha256": "16jii5zfk98ipyfi91pa2gjbrnhl5nxnmi8svgbnfgnw95zn3j80",
+      "version": "1.0.0",
+      "sha256": "0a57adbmv1wa895pwhh6hd83y9iyjjb9pyl503aj78zwmzdx58ns",
       "depends": ["ExperimentHub"]
     },
     "muleaData": {
       "name": "muleaData",
-      "version": "1.3.0",
-      "sha256": "0l7xzircjpl7svg5997qabwqg5b8qw2k3skkzy988hg7jl6s3rp5",
+      "version": "1.4.0",
+      "sha256": "04i2d3vv0dcky2hb2zg59kaxrmvq7b20v3b96a2lkwanajy4g8x4",
       "depends": []
     },
     "multiWGCNAdata": {
       "name": "multiWGCNAdata",
-      "version": "1.5.0",
-      "sha256": "0j2wg2f9dblc5jpb105fr9fz45qlsqv26r6mq8i7c6cp5b5m8z7q",
+      "version": "1.6.0",
+      "sha256": "0n9jdy44b56s5k8g8169pifksgqbw69qa9m3zkw1ib3lbfxadx3x",
       "depends": ["ExperimentHub"]
     },
     "muscData": {
       "name": "muscData",
-      "version": "1.21.0",
-      "sha256": "0c1p2nyssjzlhs3nay65d65ic3rdahsk8zsz43vaqjx0x548nvvh",
+      "version": "1.22.0",
+      "sha256": "0ssaphx9rxxgrr8hvhn8xbfsxcvhfajdrjr6ka52a2slb985kii3",
       "depends": ["ExperimentHub", "SingleCellExperiment"]
     },
     "mvoutData": {
       "name": "mvoutData",
-      "version": "1.43.0",
-      "sha256": "0062bimszsgylkxmpqpibs9a0fx333xxciczpqmqaxqic2hqaqp2",
+      "version": "1.44.0",
+      "sha256": "11c04vdbi6arzsdbchdyhiwnxhi67clcz2ackv7i5dw9mwsblhmv",
       "depends": ["Biobase", "affy", "lumi"]
     },
     "nanotubes": {
       "name": "nanotubes",
-      "version": "1.23.0",
-      "sha256": "0hznf4mrcbjkj7w79bpinbz4bm80knlc47lri1nivq7m428v093k",
+      "version": "1.24.0",
+      "sha256": "0dhbg0kzvq22rzsalf4h2pw5681jk0xlg9clmbi3s332blhl282r",
       "depends": []
     },
     "nullrangesData": {
       "name": "nullrangesData",
-      "version": "1.13.0",
-      "sha256": "1v2slrxqnf5irkrlqhcgsvx57qmkr71xwfrq7scqnbj337gvh79w",
+      "version": "1.14.0",
+      "sha256": "0c45n344l7321ismkq4hqf0cn054a57lfqp6jn2r0awpi40as5ai",
       "depends": ["ExperimentHub", "GenomicRanges", "InteractionSet"]
     },
     "oct4": {
       "name": "oct4",
-      "version": "1.23.0",
-      "sha256": "1w4hqiph1jvjyffmvab5niqyr5hdfk9xxzqax6n949ncmiwhpz7v",
+      "version": "1.24.0",
+      "sha256": "08mz880hh9ibsw7xqza580qmigla0g8xj3pmd6mn5hhrc3r21lzq",
       "depends": []
     },
     "octad_db": {
       "name": "octad.db",
-      "version": "1.9.0",
-      "sha256": "1i4hv213fij0ym790nyy07wd5y23m2fk2r1smyq4ys37p28203p6",
+      "version": "1.10.0",
+      "sha256": "0yc7rrkmpm6sa15g36jm3ynj0kwlkk978csibbrmy4cl3dfppvhi",
       "depends": ["ExperimentHub"]
     },
     "optimalFlowData": {
       "name": "optimalFlowData",
-      "version": "1.19.0",
-      "sha256": "1qmcfdp8fgijcxv5v4dvnhnaa8as8j4rk1rxbyvlzglsg9kv7a97",
+      "version": "1.20.0",
+      "sha256": "1csiw4g2pqbg0x2wx5x11hgf1dcyn518yy7v4zf12f2n4dn3pq7s",
       "depends": []
     },
     "orthosData": {
       "name": "orthosData",
-      "version": "1.5.0",
-      "sha256": "0591gbvns984ik7h5wqbm76rv3h7pa8gih1iybjl2qlwk4dkx0dj",
+      "version": "1.6.0",
+      "sha256": "0pmf3wm05b3h0zm78z6lzyxqrrqm026llzvl8rba0mb5b1bd8p7a",
       "depends": ["AnnotationHub", "BiocFileCache", "ExperimentHub", "HDF5Array", "SummarizedExperiment", "stringr"]
     },
     "pRolocdata": {
       "name": "pRolocdata",
-      "version": "1.45.1",
-      "sha256": "0r4frr4qh0vxj5vpnm18sfwwcjap3qhq8icrrbjmxvmgq4qrlzma",
+      "version": "1.46.0",
+      "sha256": "072qqvhd9qpfslbagywqv6q7ify6kydb6cc76nbb0n5901cshmvk",
       "depends": ["Biobase", "MSnbase"]
     },
     "parathyroidSE": {
       "name": "parathyroidSE",
-      "version": "1.45.1",
-      "sha256": "0ak4m518515mmsxqg9ch0vcr5dnnsl05804g2xyl7nwawj6cn3k5",
+      "version": "1.46.0",
+      "sha256": "1mdjg7k943kjpzy33gdbbi05g466mms95gpjighicifcxxqbx7ns",
       "depends": ["SummarizedExperiment"]
     },
     "pasilla": {
       "name": "pasilla",
-      "version": "1.35.0",
-      "sha256": "0zl8v3s07zc93nzi0jz13ykka46cx3fgd9ls0kyvvp3wxnr5gx1x",
+      "version": "1.36.0",
+      "sha256": "0yasyw13pyizz6icr9knf5k52ig9vp6plmcshm01pif49ymqy43k",
       "depends": ["DEXSeq"]
     },
     "pasillaBamSubset": {
       "name": "pasillaBamSubset",
-      "version": "0.45.0",
-      "sha256": "0sv219hr99dpa0alq9v57qzyzcrzr373cwnkqmigsi77xppigadr",
+      "version": "0.46.0",
+      "sha256": "143ac828a3ixhv3l9nlv8ambk3w3g3djmmkmfqi5972iiyd9xhi0",
       "depends": []
     },
     "pd_atdschip_tiling": {
       "name": "pd.atdschip.tiling",
-      "version": "0.45.0",
-      "sha256": "16yirj2w2rgq0b1cij5ajw8ya0q95i77gryxmbs97qprq7g1cx1c",
+      "version": "0.46.0",
+      "sha256": "0qndw42gcf1s93125i2929j2s9214r2a1fp2l4a4mc98adqymnds",
       "depends": ["Biostrings", "DBI", "IRanges", "RSQLite", "S4Vectors", "oligo", "oligoClasses"]
     },
     "pepDat": {
       "name": "pepDat",
-      "version": "1.27.0",
-      "sha256": "174lq7rxc9cmns80k4r69n3zm4bmpl68spl1d55cyhfng6a7ww7l",
+      "version": "1.28.0",
+      "sha256": "1nw1dhzzkffm7lr34wzg6nhlxhwkldsn1kcsck28ld6jj3sk0k8k",
       "depends": ["GenomicRanges"]
     },
     "plotgardenerData": {
       "name": "plotgardenerData",
-      "version": "1.13.0",
-      "sha256": "0vrsic758gr6cagxf0zbcxd2kiikj2sc9dp13bsjk3yl0iciqqdn",
+      "version": "1.14.0",
+      "sha256": "13g2cjs1g16sr2b9zwv395bckfqz94qzk7imqp6lx4hqxqs2gvrg",
       "depends": []
     },
     "prebsdata": {
       "name": "prebsdata",
-      "version": "1.43.0",
-      "sha256": "0xdajinw9zk92ka2id2kj9cd9hl8wwgpxiy6vxi85sidi13q2l3w",
+      "version": "1.44.0",
+      "sha256": "1jvdp8a08ym58ar81ncwbppl6q8iahzj6lxdxk0z5csbdb7rvg1f",
       "depends": []
     },
     "preciseTADhub": {
       "name": "preciseTADhub",
-      "version": "1.15.0",
-      "sha256": "0fkyknvc83kfcxwgklplrjfyavh6ypjr3l0jh7qcfisr746rn9qw",
+      "version": "1.16.0",
+      "sha256": "0fkyb12hjw6kc8kadhhvsxcbk33q828mhp367zwjjswv1j1gw329",
       "depends": ["ExperimentHub"]
     },
     "prostateCancerCamcap": {
       "name": "prostateCancerCamcap",
-      "version": "1.35.0",
-      "sha256": "0jdlnz0ip52h72zarv1bfqvcq1j903q6mmvsjz0h6wlw5fkr236r",
+      "version": "1.36.0",
+      "sha256": "0ppb3kiwqf66j3n28pdlrdij364hfkknxp25nx7mj2mmmnzcy1h5",
       "depends": ["Biobase"]
     },
     "prostateCancerGrasso": {
       "name": "prostateCancerGrasso",
-      "version": "1.35.0",
-      "sha256": "17idxfllkpqrzygakchya59vgsks0rjj77arbah4pd51bcscjg9j",
+      "version": "1.36.0",
+      "sha256": "0qa3icymasqsqpp5528cdjg1fakc0vf90nq89f3bqr0g6xrc5nxg",
       "depends": ["Biobase"]
     },
     "prostateCancerStockholm": {
       "name": "prostateCancerStockholm",
-      "version": "1.35.0",
-      "sha256": "03rwhfy4ndm5nalyvb890v2x56kx1rwnz0qvfykpxvhz3mlbg6qh",
+      "version": "1.36.0",
+      "sha256": "0xbynk0p9z4wa8g9crczy01kv8if4gg088x30nrzlck1i7qspgss",
       "depends": ["Biobase"]
     },
     "prostateCancerTaylor": {
       "name": "prostateCancerTaylor",
-      "version": "1.35.0",
-      "sha256": "1v2xi60xhwzgb85ha6v46fyfi78vwn2n3zr8ah8bis9nl1k6v827",
+      "version": "1.36.0",
+      "sha256": "15gxc0jf6s24z2pwzq5a051wahkw72csybdfm4fwgz3knqhiq330",
       "depends": ["Biobase"]
     },
     "prostateCancerVarambally": {
       "name": "prostateCancerVarambally",
-      "version": "1.35.0",
-      "sha256": "15ypkmvky9kb7siymsrbgj8p0q6i5ydk5rxvjhdfx69sj8fzbqlv",
+      "version": "1.36.0",
+      "sha256": "1kbxcs4iz61nz5snjhj0zjmnkqm9nqkq7y077r5h9qmxfv2z35am",
       "depends": ["Biobase"]
     },
     "ptairData": {
       "name": "ptairData",
-      "version": "1.15.0",
-      "sha256": "0i03k4srgy9s034i9h38drvhm240rs3c7la276zcjm8mcj95jcz8",
+      "version": "1.16.0",
+      "sha256": "0d38vsmjswdm5196adknd83nrrwbdnbygydbbmkzdmk1qk8ipwk1",
       "depends": ["rhdf5", "signal"]
     },
     "pumadata": {
       "name": "pumadata",
-      "version": "2.43.0",
-      "sha256": "11895s03vlnq1cypkh8n65w1lb863v5zyaqg2yc6r0qcm4lafnnx",
+      "version": "2.44.0",
+      "sha256": "0pnpfdzb2nh1c7l7yaw7rn6j02j23ykfgnfymb5yvql1jir5ajcx",
       "depends": ["Biobase", "oligo", "puma"]
     },
     "qPLEXdata": {
       "name": "qPLEXdata",
-      "version": "1.25.0",
-      "sha256": "1m1m16wqfyg9rs5ilmyxdv3ly73ijr983m29rcl2shc1aq8q45s6",
+      "version": "1.26.0",
+      "sha256": "1nwpknbz4lkv4nlfpxx52phwl5898iqm24lzhjqa7p2r3v6ky2pb",
       "depends": ["MSnbase", "dplyr", "knitr", "qPLEXanalyzer"]
     },
     "rRDPData": {
       "name": "rRDPData",
-      "version": "1.27.0",
-      "sha256": "0cww8wcf976xdc4qi0ijbwnvxc1ydz4g3q9idpph1iljdr1ck90y",
+      "version": "1.28.0",
+      "sha256": "1xcwa7gwrpppmxlzn9l3m1rs9h4w6i55jkk48718kb75jir8xz31",
       "depends": ["rRDP"]
     },
     "raerdata": {
       "name": "raerdata",
-      "version": "1.5.0",
-      "sha256": "1vrmx5gwb9a77la83hajfbwbqw0jh2mzymcxv8brm2ijpi338vjy",
+      "version": "1.6.0",
+      "sha256": "1y2qd4fr71dmm9safnhsli96dsl6gh21wah39iy6r3sispi23m7c",
       "depends": ["BiocGenerics", "ExperimentHub", "Rsamtools", "SingleCellExperiment", "rtracklayer"]
     },
     "rcellminerData": {
       "name": "rcellminerData",
-      "version": "2.29.0",
-      "sha256": "01rpzsplwjz4y3s57cidj6bbxnh7ghnq1816n0ivk2n90wdb127s",
+      "version": "2.30.0",
+      "sha256": "0dvxjg3p15hwg6vhn1icc709n00f04yx1s4hjla4j7mifw3b5aa1",
       "depends": ["Biobase"]
     },
     "rheumaticConditionWOLLBOLD": {
       "name": "rheumaticConditionWOLLBOLD",
-      "version": "1.45.0",
-      "sha256": "1qip8wxn4v1mb6wdc8asvmsrv634rdkvsjx34wdxh23g5bvqibsl",
+      "version": "1.46.0",
+      "sha256": "1x09lwyhgvp5b95ga2zi2ys7711vzd8r8ykxmjz4chwf649pd6nf",
       "depends": []
     },
     "sampleClassifierData": {
       "name": "sampleClassifierData",
-      "version": "1.31.0",
-      "sha256": "02lzjnz6zi7xhgihz8sdpylsxaw25lhlajjmwgcllgmv7cyhkykx",
+      "version": "1.32.0",
+      "sha256": "07yqg64ynm6f88ng9g5lgi2jvvvzjijw9vp253b4nara71pff9wb",
       "depends": ["SummarizedExperiment"]
     },
     "scATAC_Explorer": {
       "name": "scATAC.Explorer",
-      "version": "1.13.0",
-      "sha256": "0a81hd49mzqbg3v24ljyzd1aqn3c0w9zm0iy3v015rh94l2mig2a",
+      "version": "1.14.0",
+      "sha256": "1yyrh5rvnk2zl7wf4myc1pf43daj9gvsygzbn70cbqyrj484rp2p",
       "depends": ["BiocFileCache", "Matrix", "S4Vectors", "SingleCellExperiment", "data_table", "zellkonverter"]
     },
     "scMultiome": {
       "name": "scMultiome",
-      "version": "1.7.3",
-      "sha256": "1d4rpl26qbbrknpd21pjyd666y945098q2z6wk7cpwspvq7nih38",
+      "version": "1.8.0",
+      "sha256": "09vnh0d0n7d1b2g63pxms68ya92xsihmca2dwys3n1pww2f3dbhm",
       "depends": ["AnnotationHub", "AzureStor", "ExperimentHub", "GenomicRanges", "HDF5Array", "MultiAssayExperiment", "S4Vectors", "SingleCellExperiment", "SummarizedExperiment", "alabaster_matrix", "checkmate", "rhdf5"]
     },
     "scRNAseq": {
       "name": "scRNAseq",
-      "version": "2.21.1",
-      "sha256": "0sgr8cqzmsx1fl386qh6bs8minagjhxmfdp2kjhiwlrz7fysy0q3",
+      "version": "2.22.0",
+      "sha256": "0x487kv698lxcp2rq7n9j1bik0n0w9m1n1bllm209cx8xh96dm8v",
       "depends": ["AnnotationDbi", "AnnotationHub", "BiocGenerics", "DBI", "DelayedArray", "ExperimentHub", "GenomicFeatures", "GenomicRanges", "Matrix", "RSQLite", "S4Vectors", "SingleCellExperiment", "SparseArray", "SummarizedExperiment", "alabaster_base", "alabaster_matrix", "alabaster_sce", "ensembldb", "gypsum", "jsonlite"]
     },
     "scTHI_data": {
       "name": "scTHI.data",
-      "version": "1.19.0",
-      "sha256": "03ix5d6mra5a6fn87grk6i45ia0x6p8ypkk11wq9fm42qj80v5yl",
+      "version": "1.20.0",
+      "sha256": "13z5z1qa4njil51h2in8pl5nf0q0ff66aa81m4927jprmgbh377v",
       "depends": []
     },
     "scaeData": {
       "name": "scaeData",
-      "version": "1.3.0",
-      "sha256": "0p964m8fvh3gm53hmjvimyizspaay1agd80aka3ijmww2dy8nrbb",
+      "version": "1.4.0",
+      "sha256": "0hq1pylgf03fblz520a23dbp23i3sqdfh43qwv5kzm9677kla8yb",
       "depends": ["ExperimentHub"]
     },
     "scanMiRData": {
       "name": "scanMiRData",
-      "version": "1.13.0",
-      "sha256": "1x8hpdfnnd4ag1xssxyrvvr1x6pz1i46dj772jh5jh6ya3d3b74q",
+      "version": "1.14.0",
+      "sha256": "1l91s9bwcip3g7ml4s2my50d1fgg20r5ps5c519z8cnw6p1kgq2n",
       "depends": ["scanMiR"]
     },
     "scpdata": {
@@ -2387,200 +2387,200 @@
     },
     "seq2pathway_data": {
       "name": "seq2pathway.data",
-      "version": "1.39.0",
-      "sha256": "0mly7d53g0clms18qkya98bmxkxda0kib0viqfh469gj6d1d6h5a",
+      "version": "1.40.0",
+      "sha256": "02r3cslprmhhjga5252c6r5i7yiqmv6bb8ivmldbk1ixmbf28n36",
       "depends": []
     },
     "seqc": {
       "name": "seqc",
-      "version": "1.41.0",
-      "sha256": "0c708lrynn4xfj10ifwj0vdda1vzcry4gqmsnw66d22hzi0l8bmk",
+      "version": "1.42.0",
+      "sha256": "03m8q3r0v7qnng6gqylbhmr3sb9f57i19ybwnxw48p6hnz58vnpy",
       "depends": ["Biobase"]
     },
     "serumStimulation": {
       "name": "serumStimulation",
-      "version": "1.43.0",
-      "sha256": "159rb4sq4ny4h3cgk2lra4n59jdmp8fd7i4w2s9j0hi39cgm7fqk",
+      "version": "1.44.0",
+      "sha256": "18pjck8wlak6yyhpwjqmh3wm0svlgllv80s4mv17vvgq51k66ri6",
       "depends": []
     },
     "sesameData": {
       "name": "sesameData",
-      "version": "1.25.0",
-      "sha256": "1j174casrqd1wnk0v082ln37m1kbzm4x0ggis5ypg5267k94vlzr",
+      "version": "1.26.0",
+      "sha256": "1kq3w4gh6ka66wlh39hik82adysbkfxyq0rqqm2hdi5cv83kvv4f",
       "depends": ["AnnotationHub", "ExperimentHub", "GenomeInfoDb", "GenomicRanges", "IRanges", "S4Vectors", "readr", "stringr"]
     },
     "seventyGeneData": {
       "name": "seventyGeneData",
-      "version": "1.43.0",
-      "sha256": "0x15fvy4vgsr9hwgfn79xg252lv7cqdmwkcl7k15naw07h0bsvvk",
+      "version": "1.44.0",
+      "sha256": "0x5lnrmlb7861657hjlc4i38bqsiar7dcypi639vyinh84lx8xcj",
       "depends": []
     },
     "shinyMethylData": {
       "name": "shinyMethylData",
-      "version": "1.27.0",
-      "sha256": "0czglfj1vi2p2allvl3g5bzkix15k8x8sx0kxyny9cxs2rrr1j4v",
+      "version": "1.28.0",
+      "sha256": "03znpbrm7h4xr5xi9rca13ym91601w5fg1721g194pzm5r0vny55",
       "depends": []
     },
     "signatureSearchData": {
       "name": "signatureSearchData",
-      "version": "1.21.0",
-      "sha256": "04jiri95v8q3x6kmfsdni5fmg3f559wsv3p21k2a6wphc79d3j1x",
+      "version": "1.22.0",
+      "sha256": "06lh2sy6f53g4ay6y4zp2hxdd6b5rfy9gkyap99mww5xgpa2ndn3",
       "depends": ["Biobase", "ExperimentHub", "R_utils", "affy", "dplyr", "limma", "magrittr", "rhdf5"]
     },
     "simpIntLists": {
       "name": "simpIntLists",
-      "version": "1.43.0",
-      "sha256": "0bksnpwmhnrlrf2jxh772n62rmn2jg3zcpzd05wjxkyyr5n9lxww",
+      "version": "1.44.0",
+      "sha256": "0838iizglcdsrgyksbplrxcq0sp1j6g9iqljl656yxcx98vsix3b",
       "depends": []
     },
     "smokingMouse": {
       "name": "smokingMouse",
-      "version": "1.5.1",
-      "sha256": "1ripqq7xcd8x1i9azyc8ha4hsf2b84wv65qyrd21r5s923p9sfd7",
+      "version": "1.6.0",
+      "sha256": "14n6g69wf0pr10vq92g4d1vd0gn2g7dnhppb5cx92mkyv1cgsyqn",
       "depends": []
     },
     "spatialDmelxsim": {
       "name": "spatialDmelxsim",
-      "version": "1.13.0",
-      "sha256": "1q2hw2n6xjp170i8mb0x6rnfb2jz1s92b0srvhxfad722fzagrf4",
+      "version": "1.14.0",
+      "sha256": "0d8vy2njhk43pr9bsbxs87l5w5l62ipahsy4ygy0ga1n6hr4s333",
       "depends": ["ExperimentHub", "SummarizedExperiment"]
     },
     "spatialLIBD": {
       "name": "spatialLIBD",
-      "version": "1.19.12",
-      "sha256": "0ivwn1rphaip61f8b9gp4lr35wdn0iq773mdlhdk7kcq4jxx9aad",
+      "version": "1.20.0",
+      "sha256": "0v2s195jvz6vx3wzb5gpf0d6vvlnaa6w0j6fmk573ga5iy44xk42",
       "depends": ["AnnotationHub", "BiocFileCache", "BiocGenerics", "ComplexHeatmap", "DT", "ExperimentHub", "GenomicRanges", "IRanges", "Matrix", "MatrixGenerics", "S4Vectors", "SingleCellExperiment", "SpatialExperiment", "SummarizedExperiment", "benchmarkme", "circlize", "cowplot", "dplyr", "edgeR", "ggplot2", "golem", "jsonlite", "limma", "magick", "paletteer", "plotly", "png", "rlang", "rtracklayer", "scater", "scuttle", "sessioninfo", "shiny", "shinyWidgets", "statmod", "tibble", "viridisLite"]
     },
     "spqnData": {
       "name": "spqnData",
-      "version": "1.19.0",
-      "sha256": "1822pm0lb8irf9in47qaf34s1kxyvj4wgiaclvzp1fc22i602dvn",
+      "version": "1.20.0",
+      "sha256": "0vsz5mnbjbwr1x1pcy6dm4ff68wnsnl23w10z7i68sc1ri2mg9gm",
       "depends": ["SummarizedExperiment"]
     },
     "stemHypoxia": {
       "name": "stemHypoxia",
-      "version": "1.43.0",
-      "sha256": "0dn6iay0z5f0psrs2mqd3rs12xqhc4nza848yyh1hh3n9llgy864",
+      "version": "1.44.0",
+      "sha256": "063dx9skc9rw3k3lkj6ds8dssl863immj14dxk3r1lv2ljkk28av",
       "depends": []
     },
     "synapterdata": {
       "name": "synapterdata",
-      "version": "1.45.1",
-      "sha256": "1587sl3msak2xd7bljn2mqkhl3jyxgan15vyjlihp8p52bq3agai",
+      "version": "1.46.0",
+      "sha256": "0jhqwwrqcq2g1iwpfwac08b0ir2ipm8bcdx6p8vma982pcb9hs8z",
       "depends": ["synapter"]
     },
     "systemPipeRdata": {
       "name": "systemPipeRdata",
-      "version": "2.11.0",
-      "sha256": "02dbhq138asfwmxd573jwsrshkncc7801l3xdcb3gcr5x8za08lf",
+      "version": "2.12.0",
+      "sha256": "04xxwdcznxdhxhmn73b9njj0mrd5bn3bwznnx5wf3p5qkfdckl9g",
       "depends": ["BiocGenerics", "Biostrings", "jsonlite", "remotes"]
     },
     "tartare": {
       "name": "tartare",
-      "version": "1.21.0",
-      "sha256": "1iaag1p01hnzk64dyfsj6g85m5wrp6lc4y17z5sfd3mx7v41r7ai",
+      "version": "1.22.0",
+      "sha256": "0jvavhxl763y70r6fqfny57b1bl9c4vy0pqkr36mzdyzy0y1s104",
       "depends": ["AnnotationHub", "ExperimentHub"]
     },
     "timecoursedata": {
       "name": "timecoursedata",
-      "version": "1.17.0",
-      "sha256": "026avbzn7p5yhm7fh4qwq0xilgx42qhyplmfzcpzx13kq08jp25w",
+      "version": "1.18.0",
+      "sha256": "02qd7gywjhrf3l2rxj6glz9jvr0flvwkxs952di3nzais1xxh8m1",
       "depends": ["SummarizedExperiment"]
     },
     "tinesath1cdf": {
       "name": "tinesath1cdf",
-      "version": "1.45.0",
-      "sha256": "0zq4r0qfdrwh0a8hk4pkav8abs112dhszf2n1n51zlwvysvkz7w4",
+      "version": "1.46.0",
+      "sha256": "0nyrrpmh1pklwgyqz9zb91g8j52v45pm9xdpwx44147fw0mc5ki3",
       "depends": []
     },
     "tinesath1probe": {
       "name": "tinesath1probe",
-      "version": "1.45.0",
-      "sha256": "00cmv0dgwhszir2ljmbxzr6fkrv0xqk6i7jkjkjqsgjzbxwf78c3",
+      "version": "1.46.0",
+      "sha256": "1j5l5342blbnb6xa2ycv5zxk4vwx23s99pb9k5x4w5cs33w9d6ax",
       "depends": ["AnnotationDbi"]
     },
     "tissueTreg": {
       "name": "tissueTreg",
-      "version": "1.27.0",
-      "sha256": "1wsiwd8f9njpl6jpxbx9y52vd8012pg975xxbh4jyv47sck3b90f",
+      "version": "1.28.0",
+      "sha256": "1wqnw3xnac6n4295h8gni4sc6h2cr0djkas3iqiplavfi8l4nw06",
       "depends": []
     },
     "tofsimsData": {
       "name": "tofsimsData",
-      "version": "1.35.0",
-      "sha256": "1pqv30v9i3br6x8cj3605pcds1a5a6xnibcmqh8w7bsdgwka8scj",
+      "version": "1.36.0",
+      "sha256": "1783qqf53mjding2p7zw8q8adi2fsw23p6v3ld19f5ggnh07q1yk",
       "depends": []
     },
     "topdownrdata": {
       "name": "topdownrdata",
-      "version": "1.29.0",
-      "sha256": "0d7wqn1k1izk6b3pc5gqcaghwnsfwczb4aidxllykbx366pkc2aq",
+      "version": "1.30.0",
+      "sha256": "1d70z799qblvni8b04yf7nwapsd7xjilargsh3zv4nzw48ficv2g",
       "depends": ["topdownr"]
     },
     "tuberculosis": {
       "name": "tuberculosis",
-      "version": "1.13.0",
-      "sha256": "067089k6jvdrp7jjclfwwvxfg3zmqf8bj52x60m3w5pdk8wqj144",
+      "version": "1.14.0",
+      "sha256": "1q2f3jxapl1gjjp7bqnbhb0kblfgxh0g7zrarjvd2v5kbf3w2nc2",
       "depends": ["AnnotationHub", "ExperimentHub", "S4Vectors", "SummarizedExperiment", "dplyr", "magrittr", "purrr", "rlang", "stringr", "tibble", "tidyr"]
     },
     "tweeDEseqCountData": {
       "name": "tweeDEseqCountData",
-      "version": "1.45.0",
-      "sha256": "1ga0iz05a25ffbmwns5ffgrxdhzhvaksp7rdl79840h00751f4r8",
+      "version": "1.46.0",
+      "sha256": "1cf7v7s474q08c7bmnrmdx5rv5wrwjk84xs1hdk7pbm2vq89g12v",
       "depends": ["Biobase"]
     },
     "tximportData": {
       "name": "tximportData",
-      "version": "1.35.0",
-      "sha256": "0ah5c6qkca7gb8g02d8yc2rc9kcvcmprs8pv81vqdbrwgyssg9kq",
+      "version": "1.36.0",
+      "sha256": "1h7jdmkzlyxa3bwzgw0k0y6nnsj6chbphxvdi8rclrd3r3j4vjpl",
       "depends": []
     },
     "vulcandata": {
       "name": "vulcandata",
-      "version": "1.29.0",
-      "sha256": "0hirplqv2di1b6jq7cyzn2szmhhrmyf7550qirxbbirqarrp5l3l",
+      "version": "1.30.0",
+      "sha256": "15v9v4cchjlpm0wjd7jl1hp8r5wf8xzgnz6d095c5m8bihgf6hbx",
       "depends": []
     },
     "xcoredata": {
       "name": "xcoredata",
-      "version": "1.11.0",
-      "sha256": "192jiad9dfxrixyw1z23s5r7r5a2hdmb4c9n2jq3mgxvrb64j59y",
+      "version": "1.12.0",
+      "sha256": "0b1hwnn0kvv4bq4k2qr3l251iljqk93wbhqzrvi6ax1i3vf217m5",
       "depends": ["ExperimentHub"]
     },
     "yeastCC": {
       "name": "yeastCC",
-      "version": "1.47.0",
-      "sha256": "1qf2daamqk1qg802878f3bmlwsbs8072dnpja4579dzcr2r47f39",
+      "version": "1.48.0",
+      "sha256": "00205z90ydybirpji60x8fqj3c53c2pcm5bavinc4jyb4dvfqn2y",
       "depends": ["Biobase"]
     },
     "yeastExpData": {
       "name": "yeastExpData",
-      "version": "0.53.0",
-      "sha256": "0935764p7msqmkdz0ihnxqbpdpd5qrhj6bp9qx37v492hh26qay8",
+      "version": "0.54.0",
+      "sha256": "0g2a61kaafz1ckym67dnn2azhdd06akvrprsxm5myg268mfvb1wc",
       "depends": ["graph"]
     },
     "yeastGSData": {
       "name": "yeastGSData",
-      "version": "0.45.0",
-      "sha256": "0xqdcpnih9y3677v1i14h3r5dx353366gi9lh1m5b72ikdq80p1f",
+      "version": "0.46.0",
+      "sha256": "0gv8pi1mvchip895pm770hgnwbk7y9748py46vfjhj0jh9ykr041",
       "depends": []
     },
     "yeastNagalakshmi": {
       "name": "yeastNagalakshmi",
-      "version": "1.43.0",
-      "sha256": "0dgm0zl07iic2mhifncdfspqhfr5ir2rwqffibp09v6482jclqmw",
+      "version": "1.44.0",
+      "sha256": "1208pb425cbm34paqcx6waq79cxrsw0h2ja9ahv8x6c1nq3ij1a7",
       "depends": []
     },
     "yeastRNASeq": {
       "name": "yeastRNASeq",
-      "version": "0.45.0",
-      "sha256": "1cg65l4ghdqr43698829v13dpddqnzrz5ybnp54sr2jh52sp16pa",
+      "version": "0.46.0",
+      "sha256": "1ldxibqfl3y8ww1a6xcybjzpi90sy8cv4qlg84rki5kzd6lpjdl0",
       "depends": []
     },
     "zebrafishRNASeq": {
       "name": "zebrafishRNASeq",
-      "version": "1.27.0",
-      "sha256": "1iz3p4klv54s6r2y4wafxzzriyzrlqhkrfy3gm21bmiq6aisx7xl",
+      "version": "1.28.0",
+      "sha256": "0mif3j7jd9knkfjy9pw8gznckfx5k9xvypav8kkzn76awrxs7rbm",
       "depends": []
     },
     "ABAData": {
