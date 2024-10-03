From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File collision: $out/LICENSE.txt of graalvm-ce and visualvm
Date: Thu, 03 Oct 2024 18:03:22 +0000
Message-ID: <345907.c2392013413@nixpkgs.nixlore.dev>
In-Reply-To: <345907@nixpkgs.nixlore.dev>
References: <345907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345907#issuecomment-2392013413
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, using `nix-locate`:

```
$ nix-locate  -r '^/LICENSE.txt'
visualvm.out                                     19,291 r /nix/store/czmxdpyijd68akv2i70iqhdsyggzklkf-visualvm-2.1.9/LICENSE.txt
vimPlugins.vim-themis.out                           869 r /nix/store/bk0zmp8370ic641vx971zfb6pvlj0vj3-vimplugin-vim-themis-2024-04-06/LICENSE.txt
vimPlugins.vim-tpipeline.out                     35,141 r /nix/store/skgnrbhhhz8rhwz5sw23wdnn9am2a10a-vimplugin-vim-tpipeline-2024-06-13/LICENSE.txt
vimPlugins.vim-wakatime.out                       1,501 r /nix/store/lr1hdkpvkrnbwhmspjqm51gckz8csv45-vimplugin-vim-wakatime-2024-07-20/LICENSE.txt
vimPlugins.wildfire-vim.out                       1,074 r /nix/store/m45aahk41r3pp0cn9jx8zbw4q2nglj8q-vimplugin-wildfire.vim-2023-07-22/LICENSE.txt
vimPlugins.vim-addon-local-vimrc.out              1,023 r /nix/store/ck342jwhxw2p4rsbl9p5v8ravbinfz0w-vimplugin-vim-addon-local-vimrc-2024-07-14/LICENSE.txt
vimPlugins.vim-addon-manager.out                     93 r /nix/store/s41j9nz0g5qm359h73a0325ikbdcvg73-vimplugin-vim-addon-manager-2023-11-01/LICENSE.txt
vimPlugins.vim-auto-save.out                      1,061 r /nix/store/xiagf5hjkvrihibscmkdvnh76x7xnap2-vimplugin-vim-auto-save-2022-08-08/LICENSE.txt
vimPlugins.vim-clojure-static.out                 6,024 r /nix/store/ps9dgqkcs8lq62nv3y2fpqb6nxy1qhbq-vimplugin-vim-clojure-static-2017-10-23/LICENSE.txt
vimPlugins.vim-crystal.out                        1,066 r /nix/store/gic52bshx5h2w2v76mbybjypw60spi97-vimplugin-vim-crystal-2023-03-15/LICENSE.txt
vimPlugins.vim-jsx-pretty.out                     1,067 r /nix/store/9iqd3awbdpl9rdpshhsffz26s14m9rqi-vimplugin-vim-jsx-pretty-2021-01-12/LICENSE.txt
vimPlugins.vim-loves-dafny.out                    2,630 r /nix/store/9fka8xmwvd968wqg0k20l5w03ksfijwp-vimplugin-vim-loves-dafny-2018-09-25/LICENSE.txt
vimPlugins.vim-lsp-cxx-highlight.out              1,052 r /nix/store/y9238c4brsb5qgly3d7hh799lwkddjcd-vimplugin-vim-lsp-cxx-highlight-2021-10-20/LICENSE.txt
vimPlugins.vim-pasta.out                          1,061 r /nix/store/w13ppdshlxa5hfsswr66k53qiqpjiy5h-vimplugin-vim-pasta-2023-08-12/LICENSE.txt
vimPlugins.vim-parinfer.out                       1,079 r /nix/store/fjisxi9m9l0hkqbcjvyffj1mk0ap4qww-vimplugin-vim-parinfer-2022-11-29/LICENSE.txt
vimPlugins.vim-quickrun.out                         869 r /nix/store/xkl40q2ikcwkv2804m36mwvp0mmbzzkf-vimplugin-vim-quickrun-2024-07-12/LICENSE.txt
vimPlugins.vim-slime.out                          1,060 r /nix/store/rl1cp3ni7wjfmh03z0bqp659pvhbvwdn-vimplugin-vim-slime-2024-05-22/LICENSE.txt
vimPlugins.taboo-vim.out                          1,074 r /nix/store/j4apaihpv3s6hq6p1q81j0xpyqrppxn7-vimplugin-taboo.vim-2019-08-27/LICENSE.txt
vimPlugins.tagalong-vim.out                       1,079 r /nix/store/2hdwfd1qd2nincbhbz7zah2n5mz7xpql-vimplugin-tagalong.vim-2023-09-07/LICENSE.txt
vimPlugins.terminus.out                           1,304 r /nix/store/6ri696irqf76139i2kv2iwc7v6k45xb8-vimplugin-terminus-2024-07-30/LICENSE.txt
vimPlugins.phha-zenburn.out                       1,070 r /nix/store/4rpkg7xqzp13f5dsykl2dfrjzsv92n1l-vimplugin-phha-zenburn-2024-01-31/LICENSE.txt
vimPlugins.roslyn-nvim.out                        1,070 r /nix/store/12kz8y3dwlsdsck087wppdbc1wvbbvix-vimplugin-roslyn.nvim-2023-12-19/LICENSE.txt
vimPlugins.lsp_signature-nvim.out                11,357 r /nix/store/kr94s8l88qjh0pd93bnyj9maj1j0y3ld-vimplugin-lsp_signature.nvim-2024-06-15/LICENSE.txt
vimPlugins.nightly-nvim.out                       1,072 r /nix/store/2lk9mf94c1vkbf2vyvwrb6171dj6m9c3-vimplugin-nightly.nvim-2024-03-30/LICENSE.txt
vimPlugins.nvim-dap.out                          35,148 r /nix/store/f7gwxxg1d6rzm5r685cxdy0r1ms8vzbz-vimplugin-nvim-dap-2024-08-01/LICENSE.txt
vimPlugins.nvim-dap-python.out                   35,148 r /nix/store/0vg5v2ql602v09m87ly9y63xmx58dpas-vimplugin-nvim-dap-python-2024-06-26/LICENSE.txt
vimPlugins.nvim-dap-virtual-text.out             35,147 r /nix/store/67hssp689s2k1mavabs2yzswnl4fadak-vimplugin-nvim-dap-virtual-text-2024-07-02/LICENSE.txt
vimPlugins.nvim-jdtls.out                        35,148 r /nix/store/nlk2x89xfi782h603q55ir1fxw4p2wgp-vimplugin-nvim-jdtls-2024-08-01/LICENSE.txt
vimPlugins.nvim-lint.out                         35,148 r /nix/store/fq8ph4nrd4lr5wpkgzk75zxxjnhpcl62-vimplugin-nvim-lint-2024-06-26/LICENSE.txt
vimPlugins.package-info-nvim.out                 35,149 r /nix/store/857bq6b3v3l4yijrybv9prr63sjas89q-vimplugin-package-info.nvim-2024-07-08/LICENSE.txt
vimPlugins.dash-vim.out                           1,080 r /nix/store/5z5dzri4qbyy92j74kkwz82r73xlf0nv-vimplugin-dash.vim-2017-09-12/LICENSE.txt
vimPlugins.far-vim.out                            1,070 r /nix/store/c3sanajrkq8gfjb9zabl89i6lxg30lcx-vimplugin-far.vim-2024-05-14/LICENSE.txt
vimPlugins.ferret.out                             1,304 r /nix/store/y4sr4ddv335pjy5nawjp5ncaaqyakqzp-vimplugin-ferret-2024-03-28/LICENSE.txt
vimPlugins.iceberg-vim.out                        1,069 r /nix/store/v22qa5pg90ajjfivz63lmjxh5hyk6irp-vimplugin-iceberg.vim-2024-06-19/LICENSE.txt
vimPlugins.jedi-vim.out                           1,111 r /nix/store/pvw8gh1v95amz4mcnsczjjz3zd3jjpw8-vimplugin-jedi-vim-2024-07-06/LICENSE.txt
vimPlugins.LanguageClient-neovim.out              1,106 r /nix/store/4b9agq4bn5in90p7hycf510fazcx9ra6-vimplugin-LanguageClient-neovim-0.1.161/LICENSE.txt
vimPlugins.jinja-vim.out                          2,934 r /nix/store/am544940m7fa7pkqj28f10z514rhkxm1-vimplugin-jinja.vim-2024-06-24/LICENSE.txt
vimPlugins.ai-vim.out                               725 r /nix/store/wiw5a9gkf4s6pdllnfc8q28248c0plgx-vimplugin-ai.vim-2023-10-03/LICENSE.txt
vimPlugins.aylin-vim.out                          1,084 r /nix/store/fa7p1gx5k8maa42j1qhw2is03k7bbmkr-vimplugin-aylin.vim-2022-08-13/LICENSE.txt
vimPlugins.cmp-cmdline-history.out                7,048 r /nix/store/z6nz9sqm652sikjjyqqis6jylxpj2l85-vimplugin-cmp-cmdline-history-2022-05-04/LICENSE.txt
vimPlugins.cmp-digraphs.out                       7,048 r /nix/store/3gqpsn90xc2vk27vfil9vickpf865xgv-vimplugin-cmp-digraphs-2021-12-13/LICENSE.txt
vimPlugins.cmp-vim-lsp.out                        7,048 r /nix/store/8px6x82cbw5pr7qykdj3gz8bpacsbqj9-vimplugin-cmp-vim-lsp-2021-10-26/LICENSE.txt
ums.out                                          17,992 r /nix/store/71gbaynr7vxipgwryl3qkbp3lgp1qss8-ums-10.12.0/LICENSE.txt
(ternimal.out)                                   35,147 r /nix/store/q4kklab36hpqrzfgf97i4gqr1v6qzkay-source/LICENSE.txt
(swiftPackages.swift-docc.out)                   11,753 r /nix/store/7n6n6jyqy45nswm758adag68cq1876rx-swift-docc-render-artifact-5.8-src/LICENSE.txt
shen-sources.out                                  1,490 r /nix/store/m8z4hqz48krcl6xs10sab2f7y2rmbswc-shen-sources-22.4/LICENSE.txt
sbclPackages.zpng.out                             1,362 r /nix/store/4lmx13xrdqh3nnlw7b4h1cdl5m47vldd-sbcl-zpng-1.2.2/LICENSE.txt
sbclPackages.zpb-exif.out                         1,441 r /nix/store/0iqj2ad63nwh3xbdr6p94gkkcgqhd60q-sbcl-zpb-exif-release-1.2.5/LICENSE.txt
(sbclPackages.policy-cond.out)                    1,483 r /nix/store/zxqnsjllm1ab03xs179xxd19p6h7mxri-source/LICENSE.txt
sbclPackages.policy-cond.out                      1,483 r /nix/store/ij0gg6a1rh0asc2snsmal3c09p1940jb-sbcl-policy-cond-20231021-git/LICENSE.txt
sbclPackages.proc-parse.out                       1,269 r /nix/store/563idnlng558bs6v5xpv3fsiahg6z0bc-sbcl-proc-parse-20190813-git/LICENSE.txt
(sbclPackages.qlot-cli.out)                       1,269 r /nix/store/109m98ag71wqhig7fwk7xs9mvzk24iyk-source/LICENSE.txt
(sbclPackages.qlot-cli.out)                       1,073 r /nix/store/7dyjksn0ixw0gv0379005ml750dd83y8-source/LICENSE.txt
sbclPackages.qlot-cli.out                         1,073 r /nix/store/wj686b894r08c06hpyaj5yvqmk9bjjhh-sbcl-qlot-1.5.2/LICENSE.txt
(sbclPackages.salza2.out)                         1,384 r /nix/store/zsi8cdf4jwih812d6115rfy0a9aaf2z2-source/LICENSE.txt
sbclPackages.salza2.out                           1,384 r /nix/store/kwi61iv5wp6dirfhvq6hrzwb9b2c1kfi-sbcl-salza2-2.1/LICENSE.txt
(sbclPackages.serapeum.out)                       1,061 r /nix/store/jq9snfi1zzxr2rsmcdrl5l1k0gia1fb5-source/LICENSE.txt
(sbclPackages.sha1.out)                             544 r /nix/store/j3y07n0xcdky45c0syf1hr20b93hckw8-source/LICENSE.txt
sbclPackages.serapeum.out                         1,061 r /nix/store/0wlpfb2yzzwgll4lj4d2hyzypxfndcd0-sbcl-serapeum-20231021-git/LICENSE.txt
sbclPackages.sha1.out                               544 r /nix/store/9y0m7phiqk3zc2nwfraf0jz460v46v2z-sbcl-sha1-20211020-git/LICENSE.txt
(sbclPackages.spinneret.out)                      1,061 r /nix/store/id923w4zwn4gs203p87kq3nfadbmwg1i-source/LICENSE.txt
sbclPackages.spinneret.out                        1,061 r /nix/store/140qfy8dvj6x4byrbinqa18bzr9vmspa-sbcl-spinneret-20231021-git/LICENSE.txt
(sbclPackages.trivial-file-size.out)              1,061 r /nix/store/c4sk8hklhmyb0kg4dn834w4vpmldcszi-source/LICENSE.txt
sbclPackages.trivial-file-size.out                1,061 r /nix/store/5hx0146ppqp14ck0nzb031g0vn6s8b6z-sbcl-trivial-file-size-20221106-git/LICENSE.txt
(sbclPackages.varjo.out)                          1,290 r /nix/store/1ia8x5x62l20lq7j0xhzphfrzyqwq8in-source/LICENSE.txt
sbclPackages.varjo.out                            1,290 r /nix/store/02ny3vmws2w03aim59lwnj14g69gfpa3-sbcl-varjo-release-quicklisp-92f9c75b-git/LICENSE.txt
(sbclPackages.woo.out)                            1,071 r /nix/store/d3284c6dajv0cd3clmghc39fhapwrdh9-source/LICENSE.txt
sbclPackages.woo.out                              1,071 r /nix/store/ywib7af1shhihrr4jnp6gav730f5jszw-sbcl-woo-20231021-git/LICENSE.txt
(sbclPackages.zpb-exif.out)                       1,441 r /nix/store/x7gpv640lyc2d1iif0smc7x3zj6j69s4-source/LICENSE.txt
(sbclPackages.zpng.out)                           1,362 r /nix/store/d5g6rs1yaxgvnb0d73z16mq7w4ffdhjq-source/LICENSE.txt
(sbclPackages.heap.out)                             544 r /nix/store/pc1w6ai1qkax4a2zykqk7vkx135889y4-source/LICENSE.txt
sbclPackages.heap.out                               544 r /nix/store/jdwvblkgwbrjanzmkbfa981q6ssc29l2-sbcl-heap-20181018-git/LICENSE.txt
(sbclPackages.magicl.out)                         1,564 x /nix/store/x9ihys05qmwng68ijcgb55q0d7sq1fv6-sbcl-magicl-v0.9.1-build/LICENSE.txt
sbclPackages.magicl.out                           1,564 x /nix/store/j3k5522xz70z3cwcjh9dd2srcaddk0q2-sbcl-magicl-v0.9.1/LICENSE.txt
(sbclPackages.cl-difflib.out)                     1,056 r /nix/store/8afnsdxxgbj4ccrsplara90cpcllkcbp-source/LICENSE.txt
(sbclPackages.cl-emb.out)                           672 r /nix/store/c9p1lvwvr7qvcjw14gmmwj9jp41kh9fb-source/LICENSE.txt
sbclPackages.cl-difflib.out                       1,056 r /nix/store/12cb7fd7yybvcnblgi7n6qx474srkp6k-sbcl-cl-difflib-20130128-git/LICENSE.txt
sbclPackages.cl-emb.out                             672 r /nix/store/9kqw16f1b78hgwqgx60qaahkbxfiddb4-sbcl-cl-emb-20190521-git/LICENSE.txt
(sbclPackages.cl-geometry.out)                    1,096 r /nix/store/w3d8nv7cz7kf2wvpq4l317pjhcmksmjd-source/LICENSE.txt
sbclPackages.cl-geometry.out                      1,096 r /nix/store/hx29d6wdyq3z5c6xxmxnbxzscik7hhkk-sbcl-cl-geometry-20160531-git/LICENSE.txt
(sbclPackages.cl-html-diff.out)                   1,056 r /nix/store/ws5xlyhw7ck7dn6xyvvwn71yxzdwv4vr-source/LICENSE.txt
sbclPackages.cl-html-diff.out                     1,056 r /nix/store/jgqizp3wzvffhk1ag4r8jb0nh7p5kd0m-sbcl-cl-html-diff-20130128-git/LICENSE.txt
(sbclPackages.coalton.out)                        1,023 r /nix/store/zx2l81lw8hqrg6rh4f0my6rw7h4aj5ax-source/LICENSE.txt
sbclPackages.coalton.out                          1,023 r /nix/store/saxf7rib1y7hnxazmdcjg3lxf0sp20np-sbcl-coalton-trunk/LICENSE.txt
(rustpython.out)                                  1,080 r /nix/store/9irs9lbgwp08p59ky0sqgsab77nj1dqm-twox-hash-1.6.3/LICENSE.txt
(rustpython.out)                                 12,307 r /nix/store/m69dwlfrvnr3d08k6qckbdqm9axr1v9j-chrono-0.4.37/LICENSE.txt
(rustpython.out)                                  1,079 r /nix/store/kcf5xw2hg4awqzv968l237hp56jj90xm-radium-0.7.0/LICENSE.txt
(rustpython.out)                                  1,056 r /nix/store/rra26fzvg7c2l3l2c8xhbk7cwifxyhx9-which-4.4.0/LICENSE.txt
(ringracers.out)                                 18,092 r /nix/store/nvlcx4rgh7711jp3vc47frs40jvjffci-ringracers-2.3-assets/LICENSE.txt
python312Packages.tritonclient.out                1,533 r /nix/store/zwbvvsjj97srr5c8bkhzl7vk7zz6frsg-python3.12-tritonclient-2.35.0/LICENSE.txt
python312Packages.netapp-lib.out                 10,765 r /nix/store/aiac050wshsdqpqq6y94gdv084gmqjs0-python3.12-netapp-lib-2021.6.25/LICENSE.txt
python312Packages.confluent-kafka.out            32,984 r /nix/store/l8hp967gk7zr88dki3nd6mfd215cdjji-python3.12-confluent-kafka-2.4.0/LICENSE.txt
python311Packages.tritonclient.out                1,533 r /nix/store/qvy8vc0a1w5pigi4qdzkdyxbmsvfwprm-python3.11-tritonclient-2.35.0/LICENSE.txt
python311Packages.netapp-lib.out                 10,765 r /nix/store/jxsl2lh0wkh1v1lvp5qh406wyk63wl4j-python3.11-netapp-lib-2021.6.25/LICENSE.txt
python311Packages.confluent-kafka.out            32,984 r /nix/store/l4djwvfjr5r470xq1fmckglg7vz4qdsk-python3.11-confluent-kafka-2.4.0/LICENSE.txt
pig.out                                          11,358 r /nix/store/058ssdmq4xcf3i1zs78hfzc6c31vkpvh-pig-0.17.0/LICENSE.txt
pdfsam-basic.out                                 32,367 r /nix/store/g0x73qdjc5nk6cshaq8x4k68y2h9hbds-pdfsam-basic-5.2.4/LICENSE.txt
(nanopbMalloc.out)                                  898 r /nix/store/r9h9n28q9bzf85aqlv2f5ylgkxqbh9bp-source/LICENSE.txt
librenms.out                                     35,337 r /nix/store/vdk55wj6nvkchm0v2kygdk1x26jxv2pn-librenms-24.8.0/LICENSE.txt
keycloak.out                                     11,358 r /nix/store/z1m1xign7qkr547q6f8mp3s5y25czkhb-keycloak-25.0.4/LICENSE.txt
invoiceplane.out                                  5,087 x /nix/store/g6bpabd2s15p58w5qm5n275w1j8mz3n2-invoiceplane-1.6.1/LICENSE.txt
i2p.out                                          12,620 r /nix/store/vj8n08b18n6a34vpicks4q9ml7v76bns-i2p-2.6.1/LICENSE.txt
rocmPackages_5.hip-common.out                     1,080 r /nix/store/2m22l7g1lymdsxhqqm33lddxxa7hr8wx-hip-common-5.7.1/LICENSE.txt
rocmPackages.hip-common.out                       1,080 r /nix/store/vp4c26i336da3dni50v2vsr2jmxzb6nw-hip-common-6.0.2/LICENSE.txt
hbase.out                                       146,467 r /nix/store/a4i1wsiqa35nmi1bfkk3yp8a5gcwc661-hbase-2.6.0/LICENSE.txt
hbase3.out                                      148,433 r /nix/store/8zlwc9m7ji07plspfvag2c0g41y2w8zq-hbase-3.0.0-beta-1/LICENSE.txt
hbase_2_5.out                                   146,840 r /nix/store/mwwqwdlscnwx68mlssacj527j87vfjyk-hbase-2.5.9/LICENSE.txt
hbase_2_4.out                                   146,489 r /nix/store/12829affi4j17hk9hxphz397zlr04z4r-hbase-2.4.18/LICENSE.txt
hadoop2.out                                     106,210 r /nix/store/sa88cms0zasck5zz7anhjnjj5x7r1247-hadoop-2.10.2/LICENSE.txt
hadoop_3_3.out                                   15,217 r /nix/store/6g2r0nghzg14gx72pc91lrqv13jkl2sm-hadoop-3.3.6/LICENSE.txt
hadoop.out                                       15,696 r /nix/store/wj83kw7bn5a5hzbq0b2643sfq8dzlaq7-hadoop-3.4.0/LICENSE.txt
freshrss.out                                     34,523 r /nix/store/wl1fbgk6qd0scaaz42k96fnj9waw89kg-FreshRSS-1.24.2/LICENSE.txt
dotnetCorePackages.dotnet_9.runtime.out           1,116 r /nix/store/2yijcsc0s7xyrmf7yc6js4z9bq8kyaj8-dotnet-runtime-9.0.0-preview.7.24405.7/LICENSE.txt
dotnetCorePackages.dotnet_8.sdk.out               1,116 r /nix/store/7fcnfw0ipd50lma56y0466cr1pslvchc-dotnet-sdk-8.0.108/LICENSE.txt
dotnetCorePackages.dotnet_8.runtime.out           1,116 r /nix/store/8zishkzr2gwrnxfvps1dxgrlj4kizs22-dotnet-runtime-8.0.8/LICENSE.txt
dotnetCorePackages.dotnet_9.aspnetcore.out          1,116 r /nix/store/mskf6rdmbzp2dq6a54himqybcpabs49a-dotnet-aspnetcore-runtime-9.0.0-preview.7.24406.2/LICENSE.txt
dotnetCorePackages.dotnet_9.sdk.out               1,116 r /nix/store/w65yxnxyvph6k56vaddg29x24wya526h-dotnet-sdk-9.0.100-preview.7.24407.1/LICENSE.txt
dotnetCorePackages.dotnet_8.aspnetcore.out          1,116 r /nix/store/qk4g82ljayyy8nn05rzj98vzkjmfnqzf-dotnet-aspnetcore-runtime-8.0.8/LICENSE.txt
```
