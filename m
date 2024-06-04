From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.4.554 -> 1.4.555
Date: Tue, 04 Jun 2024 08:50:59 +0000
Message-ID: <317073.r2095758445@nixpkgs.nixlore.dev>
In-Reply-To: <317073@nixpkgs.nixlore.dev>
References: <317073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317073#pullrequestreview-2095758445
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86-64_linux and darwin (on GA), built a qmd and typst file successfully

lgtm

```
Quarto 1.4.555
[✓] Checking versions of quarto binary dependencies...
      Pandoc version 3.1.11: OK
      Dart Sass version 1.77.4: OK
      Deno version 1.43.6: OK
[✓] Checking versions of quarto dependencies......OK
[✓] Checking Quarto installation......OK
      Version: 1.4.555
      Path: /nix/store/7q42nq[9](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/9363955658/job/25775877746#step:6:10)2926ys00v96daa6l6m3bbg9nh-quarto-1.4.555/bin
(|) Checking tools....................
[✓] Checking tools....................OK
      TinyTeX: (not installed)
      Chromium: (not installed)
(|) Checking LaTeX....................
[✓] Checking LaTeX....................OK
      Using: Installation From Path
      Path: /nix/store/r8hycrsj444schlir04y13n5kvpdfqm8-texlive-combined-2023/bin
      Version: undefined
⚠️  The `Deno.dlopen` API was used with `--unstable` flag. The `--unstable` flag is deprecated and will be removed in Deno 2.0. Use granular `--unstable-ffi` instead.
Learn more at: https://docs.deno.com/runtime/manual/tools/unstable_flags
(|) Checking basic markdown render....
[✓] Checking basic markdown render....OK

[✓] Checking Python 3 installation....OK
      Version: 3.11.9
      Path: /nix/store/74vxhzld0yrr9nbayznaaw5jgx7pwafd-python3-3.11.9-env/bin/python3.11
      Jupyter: 5.7.2
      Kernels: python3
(|) Checking Jupyter engine render....
[✓] Checking Jupyter engine render....OK
(|) Checking R installation...........
[✓] Checking R installation...........OK
      Version: 4.3.3
      Path: /nix/store/ijmjjnhnyzyfp6f63v3xhll27pf86899-R-4.3.3/lib/R
      LibPaths:
        - /nix/store/4jfbh9z32badw3w5r0pqi[10](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/9363955658/job/25775877746#step:6:11)78kyymbf7-r-boot-1.3-30/library
        - /nix/store/mf4yp61bl8yqj05aggw5amgk971cm2h2-r-class-7.3-22/library
        - /nix/store/qf7b7gi27dvbkq03aa74jk6acisqr3kr-r-MASS-7.3-60.0.1/library
        - /nix/store/lkir0wwwaj7h2cjx15n135j2cs20s8s7-r-cluster-2.1.6/library
        - /nix/store/rc1f5brn48sbx10q62yy3i3x34kxcgx3-r-codetools-0.2-19/library
        - /nix/store/fcz03z9w63pfh39n7587z85vmcnibv5v-r-foreign-0.8-86/library
        - /nix/store/fk19mpp069y53djhj0kkxlb2yfxaq99s-r-KernSmooth-2.23-22/library
        - /nix/store/pz6zbjslc8bbx2zh62azjsdp6rj8wz1x-r-lattice-0.22-6/library
        - /nix/store/sfbprbx3s2pnpl3mfl3q8wi1nb5mi33p-r-Matrix-1.6-5/library
        - /nix/store/ygdd6bwscdgpdwci12j020hy6am45qnx-r-mgcv-1.9-1/library
        - /nix/store/1z3asklbd9c86i2p5dz4hlg938rp4wh4-r-nlme-3.1-164/library
        - /nix/store/ad4q096v8b1zl44svah5mvpwyl4g7m0d-r-nnet-7.3-19/library
        - /nix/store/1kvrsq418ljcbx5h8bkb4virqqzsr8fl-r-rpart-4.1.23/library
        - /nix/store/492pf4grjn8cgw1bm5zpm41bq3jy1d03-r-spatial-7.3-17/library
        - /nix/store/cbxz5556xbw83q7m39fng8rj955dy10q-r-survival-3.5-8/library
        - /nix/store/j[11](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/9363955658/job/25775877746#step:6:12)gqb5bmaqsgqf1qsck19f5014ka343-r-rmarkdown-2.26/library
        - /nix/store/gxjj456cbsvna8rszd89cvswz617c3cm-r-bslib-0.6.2/library
        - /nix/store/0nhznhk32m8wlgn08hfhmwjfpw40yljc-r-base64enc-0.1-3/library
        - /nix/store/39px6x9bhj437d6p4pznnqkp08ch9s4l-r-cachem-1.0.8/library
        - /nix/store/3hspjdzkdrpggj1q1s9yjs8s77mlabwj-r-fastmap-1.1.1/library
        - /nix/store/0ssmsbid4b2cy8pl6c9rpc7rwabwdhd2-r-rlang-1.1.3/library
        - /nix/store/c8jwd5mxx6hk7dhgbdw27jfbjw0zkqws-r-htmltools-0.5.7/library
        - /nix/store/xdxb152x55an22f4hwhybwc5g648ms77-r-digest-0.6.35/library
        - /nix/store/d0p28rjfah4gn6dc5hs0a9whm0maisdx-r-ellipsis-0.3.2/library
        - /nix/store/mi5yfvhrz39p29vc0mwx9wm91hib1g10-r-jquerylib-0.1.4/library
        - /nix/store/q23wxvidz8w5qjwmymqskxkbk6q88f1i-r-jsonlite-1.8.8/library
        - /nix/store/pww2cmz9aqqsv5717y8w6h7gic6fipxi-r-lifecycle-1.0.4/library
        - /nix/store/dv2mi65jpw9jica47x78sya2fwi415b0-r-cli-3.6.2/library
        - /nix/store/lv7ahzjwa7wpmb1acqiaykd4hx9b47i6-r-glue-1.7.0/library
        - /nix/store/rwy0vh46v5fdrqj1xr2irzcmvj4z8w61-r-memoise-2.0.1/library
        - /nix/store/2wac182y746bi0jdlpf4wm39qmb40fj0-r-mime-0.[12](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/9363955658/job/25775877746#step:6:13)/library
        - /nix/store/jrva9n9kski25cgbgp4r2v6r7p5ng5dc-r-sass-0.4.9/library
        - /nix/store/adyh9pfns3fb8spbaxmmsl5i0x9g10as-r-fs-1.6.3/library
        - /nix/store/ax1crlmwi33cwanm3z2pba33npmbpff8-r-R6-2.5.1/library
        - /nix/store/h5vsz54f6qxink65g8bfhynm5lvlasvg-r-rappdirs-0.3.3/library
        - /nix/store/8[13](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/9363955658/job/25775877746#step:6:14)a3iksgpajfpqdcmdm6r80di7r78aa-r-evaluate-0.23/library
        - /nix/store/l6641ny81131shfc2300qlxmqzkzbmzb-r-fontawesome-0.5.2/library
        - /nix/store/nyn9x78v7hbg3l0c3lydsqrp6fs6pnbc-r-knitr-1.45/library
        - /nix/store/bxb42k217kszhpx7g6d83plfc4d978dq-r-highr-0.10/library
        - /nix/store/skj6gpha51mzr45l6npipb9v48xw1ncm-r-xfun-0.42/library
        - /nix/store/108iypim1sbp4m5q04ppy2icn6pryr9b-r-yaml-2.3.8/library
        - /nix/store/qz7gbwc0p21x24h4cj39mam823pb0304-r-tinytex-0.50/library
        - /nix/store/kayicyg0di6n4w5qmh35shbnvwhpn6l5-r-quarto-1.4/library
        - /nix/store/w1606bkjmj4asfgyxpwq9nj10inswnny-r-later-1.3.2/library
        - /nix/store/pphn74svwjcsgsydmvr31hf4h165jjpq-r-Rcpp-1.0.12/library
        - /nix/store/mqyzkg0rrxb061blpliysinixrnm0ayb-r-processx-3.8.4/library
        - /nix/store/7q521z94cpx64dg105q3xx7rr77b7q2m-r-ps-1.7.6/library
        - /nix/store/7xc7bd2k5zyk6bvjjap59w3qbjjwqdwf-r-rstudioapi-0.16.0/library
        - /nix/store/5cvddf8wxb7v9bz13pmrz39da7sf0ymz-r-reticulate-1.35.0/library
        - /nix/store/zci0ali173n6dar8w2ga3jvlalivd0s1-r-here-1.0.1/library
        - /nix/store/zr4gshb6ywzkdxkz22pylsd7jld1p5sc-r-rprojroot-2.0.4/library
        - /nix/store/zgv2fj94qdnpj1n00m6qms677ggy3ylk-r-png-0.1-8/library
        - /nix/store/6zni4kncjk4f5cx2amphw6qfjsfv53jx-r-RcppTOML-0.2.2/library
        - /nix/store/bb5lkd79bb888w5a26h83w42[15](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/9363955658/job/25775877746#step:6:16)7mjcx1-r-withr-3.0.0/library
        - /nix/store/ijmjjnhnyzyfp6f63v3xhll27pf86899-R-4.3.3/lib/R/library
      knitr: 1.45
      rmarkdown: 2.26
(|) Checking Knitr engine render......
[✓] Checking Knitr engine render......OK
```

Reviewed-by: b-rodrigues <b-rodrigues@users.noreply.github.com>
