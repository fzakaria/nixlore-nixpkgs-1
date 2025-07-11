From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwd: 0.3 -> 0.4
Date: Fri, 11 Jul 2025 18:12:27 +0000
Message-ID: <409452.c3063262973@nixpkgs.nixlore.dev>
In-Reply-To: <409452@nixpkgs.nixlore.dev>
References: <409452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409452#issuecomment-3063262973
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409452`
Commit: `23a4bcc447259c88eee923abf39a73d08a441c4b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- docfd

---
### `aarch64-linux`

  :x: 1 package failed to build:

- docfd

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- docfd

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- docfd

---

Error logs: `x86_64-linux`

docfd
<pre>Done: 94% (400/424, 24 left, 1 failed) (jobs: 6)

Done: 94% (402/424, 22 left, 1 failed) (jobs: 4)

Done: 95% (403/424, 21 left, 1 failed) (jobs: 4)

Done: 95% (404/424, 20 left, 1 failed) (jobs: 4)

Done: 95% (407/424, 17 left, 1 failed) (jobs: 3)

Done: 96% (408/424, 16 left, 1 failed) (jobs: 2)

Done: 96% (410/424, 14 left, 1 failed) (jobs: 2)

Done: 96% (411/424, 13 left, 1 failed) (jobs: 1)

Done: 97% (412/424, 12 left, 1 failed) (jobs: 1)

Done: 97% (413/424, 11 left, 1 failed) (jobs: 1)
                                                </pre>

---

Error logs: `aarch64-linux`

docfd
<pre>source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Warning: Cache directories could not be created: Permission denied; disabling
cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
(cd _build/default && /nix/store/a9mx84hyxrj164b1nn0q8qpkzpjd9hi9-ocaml-5.3.0/bin/ocamlc.opt -w +a-4-9-29-37-40-42-44-48-50-32-30-70@8 -g -g -bin-annot -bin-annot-occurrences -I bin/.docfd.eobjs/byte -I /nix/store/04h7zv1ca1vah7xqclqxfwism4irrcnd-ocaml5.3.0-checkseum-0.5.2/lib/ocaml/5.3.0/site-lib/checkseum/c -I /nix/store/0affkp4x2lfb5dms2s897l3jd4909daz-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full -I /nix/store/0qa7wr8bilm15v389pi0z5bxp5gzimyh-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio -I /nix/store/0qa7wr8bilm15v389pi0z5bxp5gzimyh-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/core -I /nix/store/0qa7wr8bilm15v389pi0z5bxp5gzimyh-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/runtime_events -I /nix/store/0qa7wr8bilm15v389pi0z5bxp5gzimyh-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/unix -I /nix/store/0qa7wr8bilm15v389pi0z5bxp5gzimyh-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/utils -I /nix/store/1r6fqnmicx0dir47hnkqp6042b3f0nxj-ocaml5.3.0-vector-1.0.0/lib/ocaml/5.3.0/site-lib/vector -I /nix/store/220vffxhl2dph041rzp9x578b8fiazg5-ocaml5.3.0-uucp-16.0.0/lib/ocaml/5.3.0/site-lib/uucp -I /nix/store/2sby9hpf888fcksgmid17inh0d1sss17-ocaml5.3.0-fmt-0.10.0/lib/ocaml/5.3.0/site-lib/fmt -I /nix/store/2x0xcida23h4ghj4cqiz98gh8wbs8ncr-ocaml5.3.0-lwd-0.4/lib/ocaml/5.3.0/site-lib/lwd -I /nix/store/34h5w73qrxwz95fpkkahllmr4rrsyrlx-ocaml5.3.0-psq-0.2.1/lib/ocaml/5.3.0/site-lib/psq -I /nix/store/851nmm7ydzxk4j3r48x8k604cn2mysxa-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf -I /nix/store/a9mx84hyxrj164b1nn0q8qpkzpjd9hi9-ocaml-5.3.0/lib/ocaml/runtime_events -I /nix/store/a9mx84hyxrj164b1nn0q8qpkzpjd9hi9-ocaml-5.3.0/lib/ocaml/threads -I /nix/store/a9mx84hyxrj164b1nn0q8qpkzpjd9hi9-ocaml-5.3.0/lib/ocaml/unix -I /nix/store/adsd88x9ql4x93m5r4q4h7yyfv85qnar-ocaml5.3.0-iomux-0.3/lib/ocaml/5.3.0/site-lib/iomux -I /nix/store/ar5b4pd01b4frsin38fz7bf76gmzslcx-ocaml5.3.0-stdlib-shims-0.3.0/lib/ocaml/5.3.0/site-lib/stdlib-shims -I /nix/store/bklaadab83djsx1kr7rdjavci7mzsaki-ocaml5.3.0-terminal-0.4.0/lib/ocaml/5.3.0/site-lib/terminal -I /nix/store/bklaadab83djsx1kr7rdjavci7mzsaki-ocaml5.3.0-terminal-0.4.0/lib/ocaml/5.3.0/site-lib/terminal/ansi -I /nix/store/c8dwb5ngp9c4xmgac315c8a1ycmk5z1m-ocaml5.3.0-decompress-1.5.3/lib/ocaml/5.3.0/site-lib/decompress/de -I /nix/store/c8dwb5ngp9c4xmgac315c8a1ycmk5z1m-ocaml5.3.0-decompress-1.5.3/lib/ocaml/5.3.0/site-lib/decompress/gz -I /nix/store/d71svcvw6lmm61d3m7488a5cxhnsjhyx-ocaml5.3.0-ppx_deriving-6.0.3/lib/ocaml/5.3.0/site-lib/ppx_deriving/runtime -I /nix/store/dfd7ak51vi55h3hvhrhig73payky0rip-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct -I /nix/store/f7243kvm56z0ydr8bvgs4gzahwf4zz7h-ocaml5.3.0-mtime-2.1.0/lib/ocaml/5.3.0/site-lib/mtime -I /nix/store/f7243kvm56z0ydr8bvgs4gzahwf4zz7h-ocaml5.3.0-mtime-2.1.0/lib/ocaml/5.3.0/site-lib/mtime/clock -I /nix/store/fmhldvx09hmfrwjdqsdx476lgvydrdq6-ocaml5.3.0-domain-local-await-1.0.1/lib/ocaml/5.3.0/site-lib/domain-local-await -I /nix/store/hiq5rd1gkksvppn29l7ggcka6rnvhgc1-ocaml5.3.0-oseq-0.5.1/lib/ocaml/5.3.0/site-lib/oseq -I /nix/store/hvn7lp454nh7nrdqrs72r14xrpz5y37d-ocaml5.3.0-diet-0.4/lib/ocaml/5.3.0/site-lib/diet -I /nix/store/jjc0qdnmg5n5p8vwsb782kcms6zhij86-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c -I /nix/store/k91p8jgcjf4l27n6zia7g82r9bjh2msa-cmdliner-1.3.0/lib/ocaml/5.3.0/site-lib/cmdliner -I /nix/store/k9mgfbk1v1kzvphdzikv3qkhnh92slfp-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re -I /nix/store/ki1qh1g4crxl54a0xdsqrfndi6c4v8dq-ocaml5.3.0-eio_main-1.2/lib/ocaml/5.3.0/site-lib/eio_main -I /nix/store/kkf8vkchy2lvvl131lmirkk0dgiyfa4c-ocaml5.3.0-eio_posix-1.2/lib/ocaml/5.3.0/site-lib/eio_posix -I /nix/store/kl16mkkzrzg32s8y4n4c2b3db20mv98i-ocaml5.3.0-eio_linux-1.2/lib/ocaml/5.3.0/site-lib/eio_linux -I /nix/store/larkalqfxaabvlgg9lcsjs1jpchnvnvr-ocaml5.3.0-sqlite3-5.3.1/lib/ocaml/5.3.0/site-lib/sqlite3 -I /nix/store/lki4p9iv0ms2d6iqj5idfgbj5rig6vzq-ocaml5.3.0-containers-data-3.16/lib/ocaml/5.3.0/site-lib/containers-data -I /nix/store/lq43880lva8n0n28s7l5985kh39830fh-ocaml5.3.0-nottui-0.4/lib/ocaml/5.3.0/site-lib/nottui -I /nix/store/lria6sw6jy5zvdq0yd8s59gvmgay2rpk-ocaml5.3.0-either-1.0.0/lib/ocaml/5.3.0/site-lib/either -I /nix/store/mcj7ipc62flwlh0rikf10vq8ghan0w4g-ocaml5.3.0-progress-0.4.0/lib/ocaml/5.3.0/site-lib/progress -I /nix/store/mcj7ipc62flwlh0rikf10vq8ghan0w4g-ocaml5.3.0-progress-0.4.0/lib/ocaml/5.3.0/site-lib/progress/engine -I /nix/store/nc7arhn7hfk9bd18kc5cy9kn504dr2ff-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime -I /nix/store/nfvdc5prjkmfpv12zr46jwlxnd40m75r-ocaml5.3.0-seq-0.1/lib/ocaml/5.3.0/site-lib/seq -I /nix/store/nlm3a9j1nm1yahx8c00xd7ks3irq9byn-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs -I /nix/store/nlm3a9j1nm1yahx8c00xd7ks3irq9byn-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs/fmt -I /nix/store/qpm3cfyqlwmk7k9b666yfv03q5fvss1b-ocaml5.3.0-thread-table-1.0.0/lib/ocaml/5.3.0/site-lib/thread-table -I /nix/store/qr7k40vys0rczdqbnzm4kw5m09dsa3is-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom -I /nix/store/qsdfik69nzdlmh2dhdb0vgybcf7jdx87-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf -I /nix/store/qxjqzgxdl51ldmidjw6rndhlv9jfa88b-ocaml5.3.0-lwt-dllist-1.0.1/lib/ocaml/5.3.0/site-lib/lwt-dllist -I /nix/store/sdjvva7hx76mzmkr1pv8k29q61xklcbl-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc -I /nix/store/svl1b4817p3hsfs4b2gwfmh41i16miqs-ocaml5.3.0-hmap-0.8.1/lib/ocaml/5.3.0/site-lib/hmap -I /nix/store/vb1bxqxwz7hwaz5bw3rxmkmcz6djisq8-ocaml5.3.0-uuseg-16.0.0/lib/ocaml/5.3.0/site-lib/uuseg -I /nix/store/vkjm0gd9jnqyb053bl9lymxcvy190bk7-ocaml5.3.0-spelll-0.4/lib/ocaml/5.3.0/site-lib/spelll -I /nix/store/wf0cabfwc0cyngl75ckhx7a65a7vydr9-ocaml5.3.0-uring-0.9/lib/ocaml/5.3.0/site-lib/uring -I /nix/store/wmb1ngkf5akdgnv3asx3d6lsqa6hmiyb-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc -I /nix/store/xs44yfi8s9w0q53bah57764zlr9csjld-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf -I /nix/store/y0sw954d6gdn3fv5pd0zmq26y7n5krxh-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint -I /nix/store/yaw76s6ylvzf86wh1h5sz0hanza11yjr-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers -I /nix/store/yaw76s6ylvzf86wh1h5sz0hanza11yjr-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers/monomorphic -I /nix/store/yaw76s6ylvzf86wh1h5sz0hanza11yjr-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers/unix -I /nix/store/zgc00jvvggpzwknxc7qms21fjgymz3hl-ocaml5.3.0-notty-0.2.3/lib/ocaml/5.3.0/site-lib/notty -I /nix/store/zgc00jvvggpzwknxc7qms21fjgymz3hl-ocaml5.3.0-notty-0.2.3/lib/ocaml/5.3.0/site-lib/notty/unix -I lib/.docfd_lib.objs/byte -no-alias-deps -open Dune__exe -o bin/.docfd.eobjs/byte/dune__exe__Ui_base.cmo -c -impl bin/ui_base.pp.ml)
File "bin/ui_base.ml", line 590, characters 6-25:
590 |       Nottui.Ui_loop.step
            ^^^^^^^^^^^^^^^^^^^
Error: Unbound module Nottui.Ui_loop
                                                </pre>

---

Error logs: `x86_64-darwin`

docfd
<pre>@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/xxq7ggn4dbqz9bjk1v0w1sniqim2sqll-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Warning: Cache directories could not be created: Operation not permitted;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
(cd _build/default && /nix/store/pyskl1jdajvcv9qs3xwiwp75pn6wzq53-ocaml-5.3.0/bin/ocamlc.opt -w +a-4-9-29-37-40-42-44-48-50-32-30-70@8 -g -g -bin-annot -bin-annot-occurrences -I bin/.docfd.eobjs/byte -I /nix/store/15c84rk0f8dxx6a7ynhyqsnvgs6khjn5-ocaml5.3.0-ppx_deriving-6.0.3/lib/ocaml/5.3.0/site-lib/ppx_deriving/runtime -I /nix/store/1r7014didjfglq0b0kmdq044sgdpcrhn-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc -I /nix/store/2jql8mpk9j1q9nbi1y4m2b5w183gavj8-ocaml5.3.0-iomux-0.3/lib/ocaml/5.3.0/site-lib/iomux -I /nix/store/3h0x600dy1qcsvfpxqvs35ypi1jqmkqy-ocaml5.3.0-either-1.0.0/lib/ocaml/5.3.0/site-lib/either -I /nix/store/3ilv4548y64hx2094wqq8yzj70cv2m8d-ocaml5.3.0-lwd-0.4/lib/ocaml/5.3.0/site-lib/lwd -I /nix/store/44gaxjfliwhsfzvv02izc5xbrv49rppf-ocaml5.3.0-uucp-16.0.0/lib/ocaml/5.3.0/site-lib/uucp -I /nix/store/4amkav2z4j3p6005vbm6y49yw54lnqli-ocaml5.3.0-terminal-0.4.0/lib/ocaml/5.3.0/site-lib/terminal -I /nix/store/4amkav2z4j3p6005vbm6y49yw54lnqli-ocaml5.3.0-terminal-0.4.0/lib/ocaml/5.3.0/site-lib/terminal/ansi -I /nix/store/652d1p2p21ycyvd3r0vsd9y2hc53jlky-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio -I /nix/store/652d1p2p21ycyvd3r0vsd9y2hc53jlky-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/core -I /nix/store/652d1p2p21ycyvd3r0vsd9y2hc53jlky-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/runtime_events -I /nix/store/652d1p2p21ycyvd3r0vsd9y2hc53jlky-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/unix -I /nix/store/652d1p2p21ycyvd3r0vsd9y2hc53jlky-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/utils -I /nix/store/8r7r4a2ikscjrs999lza00w3407f2j6r-ocaml5.3.0-psq-0.2.1/lib/ocaml/5.3.0/site-lib/psq -I /nix/store/90i2l401yvdf9x0h9jn29b0y4qjjcbdd-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re -I /nix/store/9casvvcaai3rkqib7qb7gnignmhvwgxf-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf -I /nix/store/9gz6m6i5b03fwxqygippnlal3mnxl80f-cmdliner-1.3.0/lib/ocaml/5.3.0/site-lib/cmdliner -I /nix/store/9nkf64vrbhsnf8ccx3f68c5mw9jr7ns4-ocaml5.3.0-lwt-dllist-1.0.1/lib/ocaml/5.3.0/site-lib/lwt-dllist -I /nix/store/9rl760pxsdsx32vpka95w0yi7gbzpr7l-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom -I /nix/store/9vx4vf3srj7fr03bxyssqj8grii9x463-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct -I /nix/store/9yv3r5mj4506148zcwd9licw8g2k19ak-ocaml5.3.0-thread-table-1.0.0/lib/ocaml/5.3.0/site-lib/thread-table -I /nix/store/a11d742c8nbwavhnba2mx33q5pgyvbp0-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs -I /nix/store/a11d742c8nbwavhnba2mx33q5pgyvbp0-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs/fmt -I /nix/store/ad1ymai3yprbg23pmgawyq7yzagpw2qk-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf -I /nix/store/bd2qjyjc4hngh47i2jrfbxi2x5wyvvr0-ocaml5.3.0-eio_posix-1.2/lib/ocaml/5.3.0/site-lib/eio_posix -I /nix/store/bvkkrsgf45nxi09nvhws344yaffcmckk-ocaml5.3.0-mtime-2.1.0/lib/ocaml/5.3.0/site-lib/mtime -I /nix/store/bvkkrsgf45nxi09nvhws344yaffcmckk-ocaml5.3.0-mtime-2.1.0/lib/ocaml/5.3.0/site-lib/mtime/clock -I /nix/store/g1a30yf11jkjnd9chxwjmz0z8dqynxmv-ocaml5.3.0-nottui-0.4/lib/ocaml/5.3.0/site-lib/nottui -I /nix/store/gj5nc1ycdy4kac5l55mrk9lrs4gfsx80-ocaml5.3.0-vector-1.0.0/lib/ocaml/5.3.0/site-lib/vector -I /nix/store/gnnkx0cndqwa49ack7l7sxiz07lwgvhg-ocaml5.3.0-domain-local-await-1.0.1/lib/ocaml/5.3.0/site-lib/domain-local-await -I /nix/store/gp9vxqa6iry5nys62nkrcgv2g8ixdblj-ocaml5.3.0-hmap-0.8.1/lib/ocaml/5.3.0/site-lib/hmap -I /nix/store/higi7r99dyyw6zvsk9y8wghadjc8n349-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full -I /nix/store/hk8cvdp4wp2ki59jbl2vfnwq78ifm201-ocaml5.3.0-seq-0.1/lib/ocaml/5.3.0/site-lib/seq -I /nix/store/hrdgdjbihjskw66n4al3b7asx3fa9qiy-ocaml5.3.0-spelll-0.4/lib/ocaml/5.3.0/site-lib/spelll -I /nix/store/hyr6ll57ckc21x79c2sd5s9yqcrylvq5-ocaml5.3.0-sqlite3-5.3.1/lib/ocaml/5.3.0/site-lib/sqlite3 -I /nix/store/jajvl9shn7p2zh9k8678bmagkqnp8qy0-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c -I /nix/store/jsvnym0v7h0n9avd0g09scaz9ib77824-ocaml5.3.0-diet-0.4/lib/ocaml/5.3.0/site-lib/diet -I /nix/store/k81sjw53ap5q22lmncmmfkfbnhsfx96s-ocaml5.3.0-uuseg-16.0.0/lib/ocaml/5.3.0/site-lib/uuseg -I /nix/store/kj9qpfng0zbyfswjmnkd0hwr9nzidj07-ocaml5.3.0-fmt-0.10.0/lib/ocaml/5.3.0/site-lib/fmt -I /nix/store/kqv06azndxz1ml7w6fhrl006rw3y991b-ocaml5.3.0-containers-data-3.16/lib/ocaml/5.3.0/site-lib/containers-data -I /nix/store/n77n5h05bd16dsqpigbd6zxijbfy69p2-ocaml5.3.0-checkseum-0.5.2/lib/ocaml/5.3.0/site-lib/checkseum/c -I /nix/store/njrcmj46gb12sv5b24vd6g2q5r0538vh-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf -I /nix/store/pyskl1jdajvcv9qs3xwiwp75pn6wzq53-ocaml-5.3.0/lib/ocaml/runtime_events -I /nix/store/pyskl1jdajvcv9qs3xwiwp75pn6wzq53-ocaml-5.3.0/lib/ocaml/threads -I /nix/store/pyskl1jdajvcv9qs3xwiwp75pn6wzq53-ocaml-5.3.0/lib/ocaml/unix -I /nix/store/q517nrmrxxxz883ydvqh36v2m5xbwi1b-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers -I /nix/store/q517nrmrxxxz883ydvqh36v2m5xbwi1b-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers/monomorphic -I /nix/store/q517nrmrxxxz883ydvqh36v2m5xbwi1b-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers/unix -I /nix/store/qyg2wkwq6wzq0khl6lccvnpvyw9ajxj8-ocaml5.3.0-progress-0.4.0/lib/ocaml/5.3.0/site-lib/progress -I /nix/store/qyg2wkwq6wzq0khl6lccvnpvyw9ajxj8-ocaml5.3.0-progress-0.4.0/lib/ocaml/5.3.0/site-lib/progress/engine -I /nix/store/v414ks269hdqd7qc8zyr6xjhmjcc9py5-ocaml5.3.0-eio_main-1.2/lib/ocaml/5.3.0/site-lib/eio_main -I /nix/store/vk1mhzm2crigp6rs9wh0g6l1lwyap4v3-ocaml5.3.0-notty-0.2.3/lib/ocaml/5.3.0/site-lib/notty -I /nix/store/vk1mhzm2crigp6rs9wh0g6l1lwyap4v3-ocaml5.3.0-notty-0.2.3/lib/ocaml/5.3.0/site-lib/notty/unix -I /nix/store/wpzr9d700lb4hch5d77d5df3jznwfh9f-ocaml5.3.0-decompress-1.5.3/lib/ocaml/5.3.0/site-lib/decompress/de -I /nix/store/wpzr9d700lb4hch5d77d5df3jznwfh9f-ocaml5.3.0-decompress-1.5.3/lib/ocaml/5.3.0/site-lib/decompress/gz -I /nix/store/wrdbnq4fg7harvxl013xchlrj5jlw16z-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc -I /nix/store/x6bw64nbilfd3flchbq5h85gjjdizg49-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint -I /nix/store/x6f3gxhkx6np9a02r0r6sq7yz6057w2q-ocaml5.3.0-oseq-0.5.1/lib/ocaml/5.3.0/site-lib/oseq -I /nix/store/xqq0caxmfijnqmvvcy94631hslhkxrdl-ocaml5.3.0-stdlib-shims-0.3.0/lib/ocaml/5.3.0/site-lib/stdlib-shims -I /nix/store/zvg943bzrhsyz9r1ggwqab463p1cgm4k-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime -I lib/.docfd_lib.objs/byte -no-alias-deps -open Dune__exe -o bin/.docfd.eobjs/byte/dune__exe__Ui_base.cmo -c -impl bin/ui_base.pp.ml)
File "bin/ui_base.ml", line 590, characters 6-25:
590 |       Nottui.Ui_loop.step
            ^^^^^^^^^^^^^^^^^^^
Error: Unbound module Nottui.Ui_loop
                                                </pre>

---

Error logs: `aarch64-darwin`

docfd
<pre>source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Warning: Cache directories could not be created: Operation not permitted;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
(cd _build/default && /nix/store/g1748gsbrhsamjkb35k0f3lkgy025ffm-ocaml-5.3.0/bin/ocamlc.opt -w +a-4-9-29-37-40-42-44-48-50-32-30-70@8 -g -g -bin-annot -bin-annot-occurrences -I bin/.docfd.eobjs/byte -I /nix/store/17w6rpb6hlsbkbs9i4zw448wslv5bc8q-ocaml5.3.0-fmt-0.10.0/lib/ocaml/5.3.0/site-lib/fmt -I /nix/store/315asl8vhdvfmpfrjc9gp8nvwi6xnbqg-ocaml5.3.0-either-1.0.0/lib/ocaml/5.3.0/site-lib/either -I /nix/store/3n5bdc6cf0n4lcc584q0yp5bhlx47gbd-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc -I /nix/store/3z0zyaq4sm44c0c55ikvfa278l7z3592-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re -I /nix/store/55grj1dhvgq33282vkhfzhba9zz40c8i-ocaml5.3.0-psq-0.2.1/lib/ocaml/5.3.0/site-lib/psq -I /nix/store/5rs4psrdnpa56r6gm91nhy64mlmf7nsn-ocaml5.3.0-oseq-0.5.1/lib/ocaml/5.3.0/site-lib/oseq -I /nix/store/6383p28vs1dcmm80xnwzkj3hxg8pmaqd-ocaml5.3.0-containers-data-3.16/lib/ocaml/5.3.0/site-lib/containers-data -I /nix/store/8bsxyxvnnh2fq84pmvxlqnmxjj8yhmjh-ocaml5.3.0-lwd-0.4/lib/ocaml/5.3.0/site-lib/lwd -I /nix/store/8fw5hbamv7v6drs09ln7is80d2pcswac-ocaml5.3.0-seq-0.1/lib/ocaml/5.3.0/site-lib/seq -I /nix/store/92byh61lfa5c6cp7y6496jqbvj7ywkcq-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct -I /nix/store/92q5i5vszjjgydrpczk0ahg17sg518h1-ocaml5.3.0-uuseg-16.0.0/lib/ocaml/5.3.0/site-lib/uuseg -I /nix/store/9m2mhq5h5cwjdiddka3x543k5k9ixcc4-ocaml5.3.0-terminal-0.4.0/lib/ocaml/5.3.0/site-lib/terminal -I /nix/store/9m2mhq5h5cwjdiddka3x543k5k9ixcc4-ocaml5.3.0-terminal-0.4.0/lib/ocaml/5.3.0/site-lib/terminal/ansi -I /nix/store/9wyf9ps5db2knzb1fyd9n7s3c1ij2jdy-ocaml5.3.0-vector-1.0.0/lib/ocaml/5.3.0/site-lib/vector -I /nix/store/al1203py78627qww6vpqxz869dda1fbf-ocaml5.3.0-progress-0.4.0/lib/ocaml/5.3.0/site-lib/progress -I /nix/store/al1203py78627qww6vpqxz869dda1fbf-ocaml5.3.0-progress-0.4.0/lib/ocaml/5.3.0/site-lib/progress/engine -I /nix/store/aq2zdz0by59ihbqb7j6df52q1agq7fa2-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime -I /nix/store/bmnr76djbzqk7nmm3xclr1ljngrnba1y-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf -I /nix/store/f3smxrzdfmxq701k1ml87cpjkii3mznn-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers -I /nix/store/f3smxrzdfmxq701k1ml87cpjkii3mznn-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers/monomorphic -I /nix/store/f3smxrzdfmxq701k1ml87cpjkii3mznn-ocaml5.3.0-containers-3.16/lib/ocaml/5.3.0/site-lib/containers/unix -I /nix/store/fqpc25yxdwvrf1rc3vmxh4ddf511vabl-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf -I /nix/store/fyghmmb0xp6y0kqx1n0da8jqv0xjd3v1-ocaml5.3.0-thread-table-1.0.0/lib/ocaml/5.3.0/site-lib/thread-table -I /nix/store/g1748gsbrhsamjkb35k0f3lkgy025ffm-ocaml-5.3.0/lib/ocaml/runtime_events -I /nix/store/g1748gsbrhsamjkb35k0f3lkgy025ffm-ocaml-5.3.0/lib/ocaml/threads -I /nix/store/g1748gsbrhsamjkb35k0f3lkgy025ffm-ocaml-5.3.0/lib/ocaml/unix -I /nix/store/g4wl7mrigrgzy092zjjda1zffmfxgcsw-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf -I /nix/store/gb1gx4f5rk9viq8frcrw2gvysgspz8mv-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs -I /nix/store/gb1gx4f5rk9viq8frcrw2gvysgspz8mv-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs/fmt -I /nix/store/i1vk5nv1nzb96jn4ffnivpy2x56fn0ar-ocaml5.3.0-notty-0.2.3/lib/ocaml/5.3.0/site-lib/notty -I /nix/store/i1vk5nv1nzb96jn4ffnivpy2x56fn0ar-ocaml5.3.0-notty-0.2.3/lib/ocaml/5.3.0/site-lib/notty/unix -I /nix/store/ic5s5dx3r369cby8kfp5pggy3ligizai-ocaml5.3.0-eio_main-1.2/lib/ocaml/5.3.0/site-lib/eio_main -I /nix/store/iryhqdzka65jdbnyli8dfxmnp33hx1n5-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom -I /nix/store/j7xyjacjgmwbcfkm8gwvmfdzckznlxcy-ocaml5.3.0-sqlite3-5.3.1/lib/ocaml/5.3.0/site-lib/sqlite3 -I /nix/store/jkcg4x8mjm4jrqj5ky97r25ris7a1x8p-ocaml5.3.0-lwt-dllist-1.0.1/lib/ocaml/5.3.0/site-lib/lwt-dllist -I /nix/store/kv6fjj80cp07x60vniqlq3xqzzgpsinx-ocaml5.3.0-iomux-0.3/lib/ocaml/5.3.0/site-lib/iomux -I /nix/store/l0myqdd6ba9kf1wiza0f026xbar0nhp5-ocaml5.3.0-ppx_deriving-6.0.3/lib/ocaml/5.3.0/site-lib/ppx_deriving/runtime -I /nix/store/lmb2wf1di05pqfifgplwgrva0wh05rh1-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint -I /nix/store/mi7abjspn7ndr0x55lck0nhxya9fdvrh-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c -I /nix/store/mpqjhip794adczs2n6740lwf3kn5x8s7-ocaml5.3.0-stdlib-shims-0.3.0/lib/ocaml/5.3.0/site-lib/stdlib-shims -I /nix/store/mqdmfc5mgw3cfadr34l9qah0bk49widd-ocaml5.3.0-uucp-16.0.0/lib/ocaml/5.3.0/site-lib/uucp -I /nix/store/mvg1qc8kffdhmnb16v24hwgz34visak5-cmdliner-1.3.0/lib/ocaml/5.3.0/site-lib/cmdliner -I /nix/store/n981pz50scyp4zjzp29xkyrxnxzh45lb-ocaml5.3.0-checkseum-0.5.2/lib/ocaml/5.3.0/site-lib/checkseum/c -I /nix/store/n99s4v923q2slic8vha9ma7sj988dhfq-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc -I /nix/store/pai7s5frkxf46vajri9q9ff87mgvp95h-ocaml5.3.0-decompress-1.5.3/lib/ocaml/5.3.0/site-lib/decompress/de -I /nix/store/pai7s5frkxf46vajri9q9ff87mgvp95h-ocaml5.3.0-decompress-1.5.3/lib/ocaml/5.3.0/site-lib/decompress/gz -I /nix/store/pmfn3i7y0zz7wzij69bwr9wnsz78azp1-ocaml5.3.0-spelll-0.4/lib/ocaml/5.3.0/site-lib/spelll -I /nix/store/rpmfgdp1vln7v4xl1dh7xqdfzlg0hqgg-ocaml5.3.0-mtime-2.1.0/lib/ocaml/5.3.0/site-lib/mtime -I /nix/store/rpmfgdp1vln7v4xl1dh7xqdfzlg0hqgg-ocaml5.3.0-mtime-2.1.0/lib/ocaml/5.3.0/site-lib/mtime/clock -I /nix/store/rqxcpjk2wrsm29wj4d2v7ba28xvwva3v-ocaml5.3.0-eio_posix-1.2/lib/ocaml/5.3.0/site-lib/eio_posix -I /nix/store/shk190cz9lzwqmibwpibc7b4xa31nbw0-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio -I /nix/store/shk190cz9lzwqmibwpibc7b4xa31nbw0-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/core -I /nix/store/shk190cz9lzwqmibwpibc7b4xa31nbw0-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/runtime_events -I /nix/store/shk190cz9lzwqmibwpibc7b4xa31nbw0-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/unix -I /nix/store/shk190cz9lzwqmibwpibc7b4xa31nbw0-ocaml5.3.0-eio-1.2/lib/ocaml/5.3.0/site-lib/eio/utils -I /nix/store/vfbwbislpba1xqjharymgr05i1lwmfdg-ocaml5.3.0-hmap-0.8.1/lib/ocaml/5.3.0/site-lib/hmap -I /nix/store/vpa9jh0r2mkk0fa0k0wm3j8cy9vrj4gg-ocaml5.3.0-domain-local-await-1.0.1/lib/ocaml/5.3.0/site-lib/domain-local-await -I /nix/store/w5j439d41pnaivral3pzdfpkygz4662y-ocaml5.3.0-nottui-0.4/lib/ocaml/5.3.0/site-lib/nottui -I /nix/store/x3d14pm1w3p38nlrpbjzjv86rd05m59x-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full -I /nix/store/zka5w7xd4574dbsbjcxc4xl7a0zz6pn5-ocaml5.3.0-diet-0.4/lib/ocaml/5.3.0/site-lib/diet -I lib/.docfd_lib.objs/byte -no-alias-deps -open Dune__exe -o bin/.docfd.eobjs/byte/dune__exe__Ui_base.cmo -c -impl bin/ui_base.pp.ml)
File "bin/ui_base.ml", line 590, characters 6-25:
590 |       Nottui.Ui_loop.step
            ^^^^^^^^^^^^^^^^^^^
Error: Unbound module Nottui.Ui_loop
                                                </pre>
