From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Sun, 13 Jul 2025 01:59:39 +0000
Message-ID: <423837.c3066332817@nixpkgs.nixlore.dev>
In-Reply-To: <423837@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#issuecomment-3066332817
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423837`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16244130627

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423837-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/xggjbdzb5n545n30nmvkqgmwm2bc2ms5-dumb-http-signed-tag-source-salted-p5js46p9bpyp \
  /nix/store/q9nd7a9ysskllwnmngs47n73b9j7jj9j-fetchgit-fetch-tags-test-salted-jmakdl7i8n9y \
  /nix/store/bzjz9z240w4091vlmgjvk7ffmnbfx8rd-leave-git-nix-source-salted-c53am7q8qn5v \
  /nix/store/lg3krn8a2c1nhlp5h496qpxm9isfwxzq-simple-nix-source-salted-ncbhhkx82p47 \
  /nix/store/k4yckq5g64qsyrqag6j0ywdb2mfz16g4-sparse-checkout-nix-source-salted-gkvfg410zkkp \
  /nix/store/wvmxzpy9ix431gbc5m0s68gwjzwff3rf-sparse-checkout-non-cone-nix-source-salted-mcav89sj4khh \
  /nix/store/qijsdjm2ab7h339lrws8m3wrbvy39fnc-submodule-deep-source-salted-yxxd4rkr6acv \
  /nix/store/2g7mf99imc13hakc7rrfh5vfxzsrglbl-submodule-leave-git-deep-source-salted-d5fgfqsr8j9k \
  /nix/store/fcp8aifp1kcb0sjpjk0xwsv21q7c8q9w-submodule-leave-git-source-salted-hsix5p9yn0sr \
  /nix/store/cwxcrxgxycf37hjsllr68k4hj7y3v4hi-submodule-simple-source-salted-n510hsazky9i \
  /nix/store/q2ilv87i6w06m72nmb1n9smnk472x333-source-salted-bm4w4kkcnzx1 \
  /nix/store/zxlykh13qbdgwhyhmvjv9cz1yf31k2d4-source-salted-mq8r0lybcabg \
  /nix/store/aas05ndrsjgzp1ifrdmzc83fflz9z4ss-source-salted-a4p28s4km3q2 \
  /nix/store/9bbb5msi59mfw1mmbrbay0v1d4apx39m-localHasDirectReference \
  /nix/store/nzpdqmpwy7mcdf7lkcwl28si15y7ymn8-localHasNoDirectReference \
  /nix/store/75cd16lspyl2n4c9j9pzkhbxz4x6r0xj-bork-pytest-network-salted-72k7gficnjkv
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423837-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/p9n7gc7qrnw7sxgxndg908wzpmw90f0n-dumb-http-signed-tag-source-salted-wvqc4ppk0hnx \
  /nix/store/zc12grgi4l7gfy3kgjvj6j6bj2w4ih7z-fetchgit-fetch-tags-test-salted-j7407varyf5s \
  /nix/store/ciban4h665g520md719asn4fph99ml62-leave-git-nix-source-salted-ra4w3ps6wi7s \
  /nix/store/12m8nbcbd8i76nbld2ikplx7iidvann3-simple-nix-source-salted-k80q7rjqkwfy \
  /nix/store/ymz2q62ajcbf6r32rapwjcbxiridiw6m-sparse-checkout-nix-source-salted-3wlvq34h5w34 \
  /nix/store/m975gvl063zgg4vyygn4bsx73azqvfga-sparse-checkout-non-cone-nix-source-salted-lk53iy2idlin \
  /nix/store/rswzgxi6jn7fdrs45vf50a913gz49cjy-submodule-deep-source-salted-7fyq7sxbzahf \
  /nix/store/4lbbl6h3da7m07sry10cl10skb0580gk-submodule-leave-git-source-salted-z0fwp8lpl2kx \
  /nix/store/4dm3z06zwcrwmybpfy1rzha8yn4lv2c6-submodule-leave-git-deep-source-salted-zx6w96vqfhnr \
  /nix/store/15m5b7gc0zzil93gy6clq70di3pblhd7-submodule-simple-source-salted-9dzdr58gw04g \
  /nix/store/f4f4b3075drf5yxpnr3bvl88zliczdwc-source-salted-qliananahlkf \
  /nix/store/lr3n7i5cw6188av4drl5w36k0aqj7nys-source-salted-xi7x6v5r4yi0 \
  /nix/store/s0dpcx34dgp8c2z5z0ncf7zp9v5a68pp-source-salted-cnm5jvdj106f \
  /nix/store/i01s8h5m97kw6shjfbvsjwyy8qmz6a7a-localHasDirectReference \
  /nix/store/ny42wn0jiydz3xxkrq5ih5xs66n8pz6f-localHasNoDirectReference \
  /nix/store/k31g84gqyylkq4l5pj9q3cyfnx4dvq3a-bork-pytest-network-salted-dr353yhdgbw5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423837-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/6fpc2v0ldi5wbffwq8q6y0bxcgvpk35y-image-search-options-salted-b7sj19s8vbvg \
  /nix/store/6j4rsmczw2fi1xg08hymhvslw591r6w9-source-salted-kz7yfszfyzl0 \
  /nix/store/im84ycp9z8kicc6fb0gnmqkp625sjdz6-dumb-http-signed-tag-source-salted-wsxrlxjgsarc \
  /nix/store/9hr7g7cv9zqdspn82n5b07136gzbf4fc-fetchgit-fetch-tags-test-salted-gz8mrksshc5i \
  /nix/store/df8k6mq03qmj1wf7b1599glmd76hypjg-leave-git-nix-source-salted-9mdxvlaas4si \
  /nix/store/q82ivk6wbda656l1h5njqsprlavww16f-simple-nix-source-salted-y7zyyx65gyj8 \
  /nix/store/rr6dcz05hjhhczszdq42dvl6pdrghbdg-sparse-checkout-nix-source-salted-q4m2jl1yp1h9 \
  /nix/store/8d6i9g3w8qhp9c4qdkmh6dy5liydcp6k-sparse-checkout-non-cone-nix-source-salted-87dnmjd2a408 \
  /nix/store/sm0jpf8fmhk824z8yqjpm66nmd14l4va-submodule-deep-source-salted-qmhvffd9jp10 \
  /nix/store/1jyfyjfpnyf75alx2ss44fjcjybip457-submodule-leave-git-deep-source-salted-jw6j87x92szq \
  /nix/store/mggrl75g1s5cdpjw59qd514qh4whc8nl-submodule-leave-git-source-salted-a8x7rsa17cqr \
  /nix/store/4yqwn82ckva77vxmwzd91j08hb7hl8s3-submodule-simple-source-salted-ph2j3j7fn1cz \
  /nix/store/iljg47iq1kcjdl74c65amrhcz32vgi8v-gcc.patch-salted-x4p4kswmwd4b \
  /nix/store/yx5digyh72i6xb31vp3dsdv9qf5xw5yy-source-salted-wrybll2xrxcc \
  /nix/store/jz6zb2i5p45di8wimp1bgxag1jd3vqzn-source-salted-vw6s5pdzmgq4 \
  /nix/store/d0rjqcfljrgqpn9pc4k3r0b04ryx3gzq-source-salted-5xn6ckjbhs8y \
  /nix/store/zwbgvqz605166xddhm1apf2dinv5j4s5-source-salted-3c4x6cq9jxk7 \
  /nix/store/srimqn28gmljl8k14bxswcgx6g780nf6-source-salted-cvmf6f5z9bl5 \
  /nix/store/q1slaygwzx33dlq5szpdddnz2a29r890-gcc.patch-salted-r0zwd4nk2pyv \
  /nix/store/y4iljbknh58k14988a9l3ay462dgw11i-source-salted-ddjr73dzigqg \
  /nix/store/x9k4g1lpschp5qx5wdx1dhjgg9lwi7q7-source-salted-7h196j95zybk \
  /nix/store/cpsdszq6m07c5sj3dbshd1wzbkgl9d0q-source-salted-09pksxw0717z \
  /nix/store/yysy4a182qp2nl9pmvahlcrzqc9iw3z9-source-salted-cwx4fvx1rvz8 \
  /nix/store/lxg9vr2qnz386r7cddnf673azxjbizqc-source-salted-96zrid3xpi74 \
  /nix/store/5f96831wzcs558lhp8ayv5147f9mbyq8-source-salted-qfixf50ahhqv \
  /nix/store/mwblsjgaa9hk1sw620hazrivmwdfm37x-source-salted-1hcmixxnq3ix \
  /nix/store/cfkcz46gxvhzvayy2n74zhck98ssp22w-source-salted-vmig77zzp5d4 \
  /nix/store/qipwq0vscdk35ldcadgipb6xs0zrvpc8-source-salted-c6h79dbwwg4x \
  /nix/store/1rc8k5akc6lwri7zaij2kwrnfc7g5qp9-source-salted-vvnga13sahgy \
  /nix/store/jfmlnkywjh15b1diipz3q45a7wb4syf8-source-salted-124ll32w3jzd \
  /nix/store/1jhm33kkn4g12y7mfjxvkdgn2np7sxk6-localHasDirectReference \
  /nix/store/gfd72k8d28661vxmbc56nsj84g8skahh-localHasNoDirectReference \
  /nix/store/3mkqwz1mynhqj29i4l9gj498fccaagyc-runCommand-dns-resolution-test-salted-l2yij7089zmn \
  /nix/store/4izm7kvj9hv45rl32i5rw4fb13y0r91w-runCommand-nonDefaultHash-test-salted-ch9qvcxf8308
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423837-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/bi19x9gbqx1ls49ifqkbkafiwccgd0ig-image-search-options-salted-6dg2fyigqcgw \
  /nix/store/xzr5x7v6yf5axi4rbv5gzd6szbif5wrs-source-salted-89nzfasbp5l0 \
  /nix/store/49rbrjq9hhyrhrfrwyva24nqg87damgn-dumb-http-signed-tag-source-salted-lr8g2brbp925 \
  /nix/store/gqzr3q2qifggp5yqghlybdqa0a5i1v0w-fetchgit-fetch-tags-test-salted-9sj7jy5nabk3 \
  /nix/store/lmn0fxxxsfabk5b4s5y9yz8bak8d5l15-leave-git-nix-source-salted-xbafs34kyn33 \
  /nix/store/z4zd5gdn70rsii9d7xzqi6adrfy9mw3p-simple-nix-source-salted-wjd5x28mbfnh \
  /nix/store/wc6378n7y4x27yc7pcxw8bn1qbcqwm78-sparse-checkout-nix-source-salted-g6mbxfsixdaa \
  /nix/store/3s743q9fz611dr173jy0pxc02dqdfdm4-sparse-checkout-non-cone-nix-source-salted-kz8qg5xzzp1l \
  /nix/store/j9pa2nkx06bm8qwrxs2cdpaxd3rjk4yv-submodule-deep-source-salted-77zrkd9ldkxv \
  /nix/store/1sm1b6bf9yg1iggrhawfm6b24g0cvpib-submodule-leave-git-source-salted-xr1bv5q2vi92 \
  /nix/store/27psb8ilihp0yqc04cq8m7s2hbxzma3i-submodule-leave-git-deep-source-salted-ca9x6jdyrajg \
  /nix/store/04aqaj66gfk0srimzpljj15q29s4zkgi-submodule-simple-source-salted-f4nxa5x0my0x \
  /nix/store/as35v07842yiran4mb7km6m360cxqqbi-gcc.patch-salted-mal31mkfpjj6 \
  /nix/store/jf7i4ps4lr4274b45xfdac0zwnak82n0-source-salted-7yb1s0821bxd \
  /nix/store/l40rslh8iijrp296mhcpk00qwlavqcsh-source-salted-rzwfw53z5w14 \
  /nix/store/j2za8x9rhydf2rnhkiwhqgvcbpz3p8x5-source-salted-l1b55rqrxnk9 \
  /nix/store/mipbqdr67awrrxawwh5vkv0nlbyw1bgg-source-salted-rcnk3fdmir6v \
  /nix/store/vshgf985k81z8ppf546p146gswv1w7iq-source-salted-mab5m5vfycc2 \
  /nix/store/kw5xs6kaswlbb4q3hmy8fqlm6m56yb4d-gcc.patch-salted-wcf4xkzrmjaa \
  /nix/store/f9zvpz3k9qfjcw0nxxvnivzs5hlj1hkk-source-salted-lbcj228xbdpz \
  /nix/store/db6c43q5p3gil1gjavj7sqwgp44iy7vy-source-salted-ij4xm30ll2h4 \
  /nix/store/8zr9s2gh6jzcdqiwp73j04qf24a5z3l1-source-salted-4h2w0j4g4j13 \
  /nix/store/83z486jjyhvzlql608kwmrqm52v8fhaw-source-salted-cykrxlr7vbhx \
  /nix/store/hbwa02jkaq9i1ivsa5v4i2ppimf83nis-source-salted-d7lj4dy0xirw \
  /nix/store/smfac5484xhailbw2kxm81yiry293vnh-source-salted-hdkfd71h5fim \
  /nix/store/qbx6y6h65j12g2vfrgli998dgbahmilj-source-salted-mq8fmna6vz33 \
  /nix/store/6fqx111qlv7x7zfd2w48l4hlvlgbcy53-source-salted-cy3dkw9daj98 \
  /nix/store/s3whdpdsvbc3fpcc77n7c5rqq35zdmdq-source-salted-nzq55gqw1hlv \
  /nix/store/d67wny0zk69m9lfk74cbf5w7q3qrinhm-source-salted-8sbg5n42kmxg \
  /nix/store/3y7ajd9y56rn3dds0a8zx1bqwzp5w8ja-source-salted-wsn2x44hjp28 \
  /nix/store/sp4g09w9pgjl2ar1gbb705f9ink5w9wd-localHasDirectReference \
  /nix/store/prbfc3dfzysvh0kld9cw7by76c2v2f7g-localHasNoDirectReference \
  /nix/store/nnp05msbvsgwv9m8kvxfma85b29gd0c5-runCommand-dns-resolution-test-salted-rwf0jpryzs2c \
  /nix/store/y4nv5nbqm60varwj9a2m6ck077a4098c-runCommand-nonDefaultHash-test-salted-g5gc01x9qwsm
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 16 packages built:

- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---

Error logs: `x86_64-linux`

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-13T01:52:08.578845Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-13T01:52:08.580295Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-13T01:52:09.198667Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 21, dead: 7, known: 29}
2025-07-13T01:52:10.199890Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 20, dead: 9, known: 30}
2025-07-13T01:52:11.201507Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 1, dead: 28, known: 30}
2025-07-13T01:52:12.202273Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 0, dead: 29, known: 30}
2025-07-13T01:52:13.202981Z  INFO rqbit: [0]: 4.21% (2.25Mi / 53.47Mi), ↓0.08 MiB/s, ↑0.00 MiB/s (0), ETA: 681.719s, {live: 1, queued: 0, dead: 29, known: 30}
2025-07-13T01:52:14.203941Z  INFO rqbit: [0]: 12.51% (6.68Mi / 53.47Mi), ↓0.81 MiB/s, ↑0.00 MiB/s (0), ETA: 61.455s, {live: 1, queued: 0, dead: 29, known: 30}
2025-07-13T01:52:15.205124Z  INFO rqbit: [0]: 19.64% (10.50Mi / 53.47Mi), ↓1.70 MiB/s, ↑0.00 MiB/s (0), ETA: 26.427s, {live: 2, queued: 0, dead: 28, known: 30}
2025-07-13T01:52:16.205898Z  INFO rqbit: [0]: 27.58% (14.75Mi / 53.47Mi), ↓2.42 MiB/s, ↑0.00 MiB/s (0), ETA: 17.066s, {live: 2, queued: 1, dead: 27, known: 30}
2025-07-13T01:52:17.206936Z  INFO rqbit: [0]: 34.95% (18.68Mi / 53.47Mi), ↓3.25 MiB/s, ↑0.00 MiB/s (0), ETA: 11.452s, {live: 2, queued: 4, dead: 24, known: 30}
2025-07-13T01:52:18.207891Z  INFO rqbit: [0]: 42.90% (22.93Mi / 53.47Mi), ↓3.98 MiB/s, ↑0.00 MiB/s (0), ETA: 8.339s, {live: 2, queued: 4, dead: 24, known: 30}
2025-07-13T01:52:19.209311Z  INFO rqbit: [0]: 51.19% (27.37Mi / 53.47Mi), ↓4.10 MiB/s, ↑0.00 MiB/s (0), ETA: 7.047s, {live: 3, queued: 3, dead: 24, known: 30}
2025-07-13T01:52:20.209940Z  INFO rqbit: [0]: 61.36% (32.81Mi / 53.47Mi), ↓4.22 MiB/s, ↑0.00 MiB/s (0), ETA: 5.665s, {live: 3, queued: 5, dead: 22, known: 30}
2025-07-13T01:52:21.210998Z  INFO rqbit: [0]: 68.49% (36.62Mi / 53.47Mi), ↓4.35 MiB/s, ↑0.00 MiB/s (0), ETA: 4.503s, {live: 3, queued: 3, dead: 24, known: 30}
2025-07-13T01:52:22.212378Z  INFO rqbit: [0]: 77.61% (41.50Mi / 53.47Mi), ↓4.44 MiB/s, ↑0.00 MiB/s (0), ETA: 3.386s, {live: 3, queued: 4, dead: 23, known: 30}
2025-07-13T01:52:23.212959Z  INFO rqbit: [0]: 86.73% (46.37Mi / 53.47Mi), ↓4.62 MiB/s, ↑0.00 MiB/s (0), ETA: 2.197s, {live: 3, queued: 7, dead: 20, known: 30}
2025-07-13T01:52:24.213917Z  INFO rqbit: [0]: 94.91% (50.75Mi / 53.47Mi), ↓4.80 MiB/s, ↑0.00 MiB/s (0), ETA: 1.089s, {live: 3, queued: 7, dead: 20, known: 30}
2025-07-13T01:52:25.061174Z  INFO torrent{id=0}:manage_peer{peer="212.32.48.136:56462"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-13T01:52:25.061262Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-13T01:52:07.835812Z  INFO rqbit: increased open file limit limit=1048576
2025-07-13T01:52:07.901146Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:49260/: error sending request
2025-07-13T01:52:07.901255Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-13T01:52:07.901339Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:53163
2025-07-13T01:52:07.901360Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302dd811eaf9e4a20f741f252f82
2025-07-13T01:52:07.947183Z  INFO rqbit: starting HTTP API at http://127.0.0.1:49260
2025-07-13T01:52:08.490607Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-13T01:52:08.490631Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-13T01:52:08.491363Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-13T01:52:08.948064Z  INFO rqbit: [0]: 60.66% (32.43Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 4, queued: 18, dead: 6, known: 28}
2025-07-13T01:52:09.674825Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-13T01:52:09.675186Z  INFO rqbit: All downloads completed, exiting</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 16 packages built:

- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---

Error logs: `aarch64-linux`

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-13T01:48:56.150440Z  INFO rqbit: increased open file limit limit=1048576
2025-07-13T01:48:56.179937Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:57578/: error sending request
2025-07-13T01:48:56.179995Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-13T01:48:56.180022Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:36407
2025-07-13T01:48:56.180027Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d8ef65338ffc4054cdb8aa29b
2025-07-13T01:48:56.207666Z  INFO rqbit: starting HTTP API at http://127.0.0.1:57578
2025-07-13T01:48:56.332593Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-13T01:48:56.332611Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-13T01:48:56.333019Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-13T01:48:57.208429Z  INFO rqbit: [0]: 0.94% (512.00Ki / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 22, dead: 6, known: 30}
2025-07-13T01:48:58.165301Z  INFO torrent{id=0}:manage_peer{peer="184.23.245.166:54553"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-13T01:48:58.165341Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-13T01:48:58.363476Z  INFO rqbit: increased open file limit limit=1048576
2025-07-13T01:48:58.392736Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:52446/: error sending request
2025-07-13T01:48:58.392800Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-13T01:48:58.392825Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:44129
2025-07-13T01:48:58.392832Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d715ffc0d7c6e71329454e526
2025-07-13T01:48:58.421852Z  INFO rqbit: starting HTTP API at http://127.0.0.1:52446
2025-07-13T01:48:58.732259Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-13T01:48:58.732292Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-13T01:48:58.732715Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-13T01:48:59.422379Z  INFO rqbit: [0]: 63.12% (33.75Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 20, dead: 8, known: 30}
2025-07-13T01:48:59.900565Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-13T01:48:59.900608Z  INFO rqbit: All downloads completed, exiting</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit
- tests.testers.runCommand.bork

  :white_check_mark: 34 packages built:

- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash

---

Error logs: `x86_64-darwin`

tests.fetchDebianPatch.libPackage
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-agb4szldqmay from any mirror</pre>

tests.fetchDebianPatch.simple
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-50b1wa5xclzy from any mirror</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-13T01:55:32.578956Z  INFO rqbit: increased open file limit limit=1048576
2025-07-13T01:55:32.581896Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:59036/: error sending request
2025-07-13T01:55:32.582275Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-13T01:55:32.582450Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:64178
2025-07-13T01:55:32.582468Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d117cff3cde24cdfb1e70975c
2025-07-13T01:55:32.583089Z  INFO rqbit: starting HTTP API at http://127.0.0.1:59036
2025-07-13T01:55:32.641766Z ERROR rqbit: error adding "https://webtorrent.io/torrents/wired-cd.torrent": error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-07-13T01:55:32.642980Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-13T01:55:39.241025Z  INFO rqbit: increased open file limit limit=1048576
2025-07-13T01:55:39.243856Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:62882/: error sending request
2025-07-13T01:55:39.244459Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-13T01:55:39.244651Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:52585
2025-07-13T01:55:39.244666Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d60e4e01696fabe4e4e74a741
2025-07-13T01:55:39.245674Z  INFO rqbit: starting HTTP API at http://127.0.0.1:62882
2025-07-13T01:55:39.805949Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-13T01:55:39.806371Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-13T01:55:39.809310Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-13T01:55:40.249496Z  INFO rqbit: [0]: 50.14% (26.81Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 28, dead: 5, known: 36}
2025-07-13T01:55:40.697608Z  INFO torrent{id=0}:manage_peer{peer="69.61.175.199:5988"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-13T01:55:40.698260Z  INFO rqbit: All downloads completed, exiting</pre>

tests.testers.runCommand.bork
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '['/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/bin/python3.13', '-m', 'bork', 'download', 'gh:duckinator/emanate', 'v7.0.0']' returned non-zero exit status 1.

/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command '['/nix/store/il3s6rjh49l9ccg1nlqm93...
================== 1 failed, 3 passed, 5 deselected in 38.47s ==================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit
- tests.testers.runCommand.bork

  :white_check_mark: 34 packages built:

- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash

---

Error logs: `aarch64-darwin`

tests.fetchDebianPatch.libPackage
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-abiaidnn4fcs from any mirror</pre>

tests.fetchDebianPatch.simple
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-c5q6lm0n94vs from any mirror</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-13T01:54:50.208400Z  INFO rqbit: increased open file limit limit=1048576
2025-07-13T01:54:50.214556Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:54730/: error sending request
2025-07-13T01:54:50.215206Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-13T01:54:50.215944Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:50922
2025-07-13T01:54:50.215954Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302df2296eee5a639b1d824329de
2025-07-13T01:54:50.218506Z  INFO rqbit: starting HTTP API at http://127.0.0.1:54730
2025-07-13T01:54:50.364723Z ERROR rqbit: error adding "https://webtorrent.io/torrents/wired-cd.torrent": error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-07-13T01:54:50.365393Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-13T01:54:56.041563Z  INFO rqbit: increased open file limit limit=1048576
2025-07-13T01:54:56.042018Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:58897/: error sending request
2025-07-13T01:54:56.042196Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-13T01:54:56.042271Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:57426
2025-07-13T01:54:56.042292Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d7cc32ffa50fb14abda3e1f6a
2025-07-13T01:54:56.042593Z  INFO rqbit: starting HTTP API at http://127.0.0.1:58897
2025-07-13T01:54:56.413811Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-13T01:54:56.414657Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-13T01:54:56.416115Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-13T01:54:57.044539Z  INFO rqbit: [0]: 38.22% (20.43Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 4, queued: 22, dead: 8, known: 34}
2025-07-13T01:54:58.045805Z  INFO rqbit: [0]: 86.79% (46.41Mi / 53.47Mi), ↓22.35 MiB/s, ↑0.00 MiB/s (0), ETA: 1.391s, {live: 4, queued: 22, dead: 8, known: 34}
2025-07-13T01:54:58.826389Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-13T01:54:58.826510Z  INFO rqbit: All downloads completed, exiting</pre>

tests.testers.runCommand.bork
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '['/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13', '-m', 'bork', 'download', 'gh:duckinator/emanate', 'v7.0.0']' returned non-zero exit status 1.

/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command '['/nix/store/j1spz18w5a10r9nj4wpkyh...
================== 1 failed, 3 passed, 5 deselected in 18.47s ==================</pre>
