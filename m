From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.django_5: fix django-import-export and indirectly glitchtip
Date: Tue, 11 Mar 2025 01:54:47 +0000
Message-ID: <388847.c2712289660@nixpkgs.nixlore.dev>
In-Reply-To: <388847@nixpkgs.nixlore.dev>
References: <388847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388847#issuecomment-2712289660
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388847`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13777464714

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388847-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zhgh83l5rw9wl79yv7hjpzkfgigkmag8-glitchtip-4.2.5 \
  /nix/store/ax54k9bsqdzszfwmi01ndmlkdsjh19y8-healthchecks-3.9 \
  /nix/store/hxv5pp5ra44z3919yds6l3dh11aqr8wd-netbox-4.2.3 \
  /nix/store/37vr42f9h4684siicprnyyx6c86wjcg7-netbox-4.1.7 \
  /nix/store/j4g4z2v73xq06gsqqrdvlr9kmfcnrmj1-paperless-ngx-2.14.7 \
  /nix/store/zkc0cpsnbvddi8sp3grzyi0gj8p4x6zl-pretalx-2024.3.1 \
  /nix/store/5xvjmvnbjd09p83c32zx5x022fp66fc9-pretalx-2024.3.1-dist \
  /nix/store/msw0xfl26z15s4347hxkfq4knn3chdib-pretalx-2024.3.1-static \
  /nix/store/7v4zfpl9wiygjpgh22kk8d35hzd0zfbj-python3.12-django-apscheduler-0.7.0 \
  /nix/store/mn45v04vqmrjfsif4aqpcmq09fcac3an-python3.12-django-apscheduler-0.7.0-dist \
  /nix/store/2rqrrbrcjdn8mw100db1bk46czcl91n0-python3.12-django-5.1.7 \
  /nix/store/w13irrih4b4vfwr3kz1whkdaavc1jfja-python3.12-django-5.1.7-dist \
  /nix/store/c2qvnsvq8dz9jihbp9rxh2ylccq1fa3b-python3.12-netbox-bgp-0.15.0 \
  /nix/store/p2lylb51waiqwpw5cwdw1k0qnlb762p5-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/05746zdl7xpaiv6b37g6z11yvaxfjv2s-python3.12-netbox-documents-0.7.1 \
  /nix/store/jnqqmkpj9x0p8dcbbcbdpdfapz4scgaf-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/nbs6az73k9iay34r3n8psjglj9pfxhg8-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/znf4zz3ck2ivykjsmj1b8y2sxz1bcq5w-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/gh4pai47q70vm42xqc64s0j6ndgpn1sj-python3.12-netbox-interface-synchronization-4.1.6 \
  /nix/store/xfs185zyqi914xhrwp6d2ijf2z7320fg-python3.12-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/zl5w7921qq7jjw8ikkzixw4zff5z19n1-python3.12-netbox-napalm-plugin-0.3.1 \
  /nix/store/v8fza44cd6dvll95jixb346brxhnidqz-python3.12-netbox-napalm-plugin-0.3.1-dist \
  /nix/store/g1cvf3309bx92fjlnf7b2pa4rwjb5ba2-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/0lb1k0y2glpk1lvxm5rk1rkbs2nli15q-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/ccyn1r4adqj5ws4jgknr9mp32dm679p6-python3.12-netbox-qrcode-0.0.16 \
  /nix/store/0kazyx121pxjpl2g7x9jn5v8lnsqznvh-python3.12-netbox-qrcode-0.0.16-dist \
  /nix/store/g7v8vxxcnri1r1mvxhc8x5gwqjgv3s69-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/0j3hwqrmlj6rci5f3zqkaq6cj12cfgas-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/m3n62m008rsp6jccaqpccqjrhnn395c3-python3.12-netbox-routing-0.3.0 \
  /nix/store/xjhpxw0fh4nrhx4bhrfnpmx7px13qjfm-python3.12-netbox-routing-0.3.0-dist \
  /nix/store/pc2jbsvkx2z1nghjxa1bxqs0njss6b9a-python3.12-netbox-topology-views-4.2.0 \
  /nix/store/7axsvcs6kaxjy5s5a6cqiyhna4wmldyf-python3.12-netbox-topology-views-4.2.0-dist \
  /nix/store/rxk7rn99779fdxx14p5wf17z1n01j8q6-python3.13-django-apscheduler-0.7.0 \
  /nix/store/5dc5r2w6fk521913mcw03i4csqz9iz6n-python3.13-django-apscheduler-0.7.0-dist \
  /nix/store/4apvcq9cvk333fqrmi1aq1j3mh8jwcn7-python3.13-django-5.1.7 \
  /nix/store/mvxcnig302942yv3b1llxpqf1gnvncc4-python3.13-django-5.1.7-dist \
  /nix/store/py6r6y487y6f4b5f7l9hv16lsaqjzc3h-python3.13-netbox-bgp-0.15.0 \
  /nix/store/ag9sxaa4h43k00h25yjq7444fsh4m84f-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/5fs15z7jqgnw4xf47xyq2792cxlczg54-python3.13-netbox-documents-0.7.1 \
  /nix/store/fll48if6cm4gc7yz3kq80niwinkkyca9-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/g8q0fknvvxwma9044q6vwhw7ngwn3jx4-python3.13-netbox-interface-synchronization-4.1.6 \
  /nix/store/67k8akf92d5lhqxq7xdz5g96f1zj3v48-python3.13-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/70a3v0g7i64qp1alkj5iazlwgl5y0l4q-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/z011y53n50afl5l12qnq9rj8yfw23n5r-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/xif28wmqp6lrrapfbn5a4nkcly2sh19c-python3.13-netbox-qrcode-0.0.16 \
  /nix/store/b5zs7pzp6c8isnxkn0f0qbl1cmps28l6-python3.13-netbox-qrcode-0.0.16-dist \
  /nix/store/i9r501kw54igqhajn4swz2kqp10cf8sz-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/b9h4vdln0fmglvrabqnfhacgjk749282-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/brcfjg1xzc6wyglxqhk40rm55i73pxq9-python3.13-netbox-routing-0.3.0 \
  /nix/store/kvqfj8w8m6kmi8cayc87ppfalbhj840n-python3.13-netbox-routing-0.3.0-dist \
  /nix/store/mmjbdvj1r54mi8ggrc0n26jgldw4365q-weblate-5.10.2 \
  /nix/store/mi5qm0zqjpr6rpl6kslm09h1bqcl5ivj-weblate-5.10.2-dist \
  /nix/store/6m4l7rsann54hykpbkl73zdayz2xig14-weblate-5.10.2-static
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388847-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8vif608vvs3yvl5zkrscxgfci71gkgjk-glitchtip-4.2.5 \
  /nix/store/xr3ljz12mcg179iwpyf950c3prb91xpr-healthchecks-3.9 \
  /nix/store/h1276csz12mwrb3i9v8klfdqy0yaqlxg-netbox-4.2.3 \
  /nix/store/5kjx6dszmg06qfa81j85qxx6b1i0n4gd-netbox-4.1.7 \
  /nix/store/gydcfiyiwd2j73wz9fsip53425s0lcng-paperless-ngx-2.14.7 \
  /nix/store/1pkah3ri89piipncw1n30cbl04yizj9x-pretalx-2024.3.1 \
  /nix/store/7bckxygpyf2832rvv5zgcx6z0wdln4j9-pretalx-2024.3.1-dist \
  /nix/store/s572r66g2gn3snsfmks8qmx0jfhk3jh8-pretalx-2024.3.1-static \
  /nix/store/6hp7i80i7ykw1pglmsxb8f6vq9jirpna-python3.12-django-apscheduler-0.7.0 \
  /nix/store/zmks7mmvc8ir9s2mi1aq7c9v7i2fby94-python3.12-django-apscheduler-0.7.0-dist \
  /nix/store/s29dwb9v0z0xf8vaqrx7lj3wwc4q9q6h-python3.12-django-5.1.7 \
  /nix/store/mr0358a51r3l0c4n3icy82d5qhnk4wqp-python3.12-django-5.1.7-dist \
  /nix/store/5pg3yk2bdvs013prv8v9fmxzr82mb87q-python3.12-netbox-bgp-0.15.0 \
  /nix/store/w6m8lc1bmh06mx7abg3yd291ldi80f1n-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/3k1dp0pvwajyhgygzj51d6rrbrgwmmrc-python3.12-netbox-documents-0.7.1 \
  /nix/store/rpxvpv0qa2gp7wmx7k1h172qvfxfmya3-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/rqql2jg6i81c4ylvpgb0c2bczrzmaw4n-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/yzq1avbrc8jsznik46y3aq9bck3l9x8j-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/86hgabx7nmzk30bq2c763nbqm4mqyv9v-python3.12-netbox-interface-synchronization-4.1.6 \
  /nix/store/aw2mbj3mzyawpi8nqxxjzz59w3d876n5-python3.12-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/bdi8hl3lsjdlc52c4jih0jzsqd5w8d3q-python3.12-netbox-napalm-plugin-0.3.1 \
  /nix/store/sq2y5mkjg2dj0fjxy10kibnaibqa9zgn-python3.12-netbox-napalm-plugin-0.3.1-dist \
  /nix/store/m1iiv1ij8nawza7dcwpmys97vpz1293j-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/mqmjqpfarfl7dsny2652l6fd5sqmj4zb-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/vgkm9vxyr7yvp71lk8kdngiz013qgjr9-python3.12-netbox-qrcode-0.0.16 \
  /nix/store/l7iam3d655vv3xdr2im08dqkkhnlnqgj-python3.12-netbox-qrcode-0.0.16-dist \
  /nix/store/kwfwp1dbcill9c6kzq5d7xzxswg7vvvl-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/gbz1n6j827a6qjww2jkldjf03s7mn7bb-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/yvkld8f5xxv0pirkvvyd1fm5v0kpzq73-python3.12-netbox-routing-0.3.0 \
  /nix/store/v829082xl6kzns4vsg1gcrbhgxw1hvp6-python3.12-netbox-routing-0.3.0-dist \
  /nix/store/fsgf0nk143f62bwb442rwp31ivs5yh5y-python3.12-netbox-topology-views-4.2.0 \
  /nix/store/22n1aw43jq9qh5cnbnq266vd0kyjgd3y-python3.12-netbox-topology-views-4.2.0-dist \
  /nix/store/0b1m2mp425qgd14pvfgn1x4fpycjilcd-python3.13-django-apscheduler-0.7.0 \
  /nix/store/9bh7q0kz036n222zzgk1b6fwxwj3izki-python3.13-django-apscheduler-0.7.0-dist \
  /nix/store/a861pfi6p83lv04la6gh6pdyc6mwqwsp-python3.13-django-5.1.7 \
  /nix/store/j1pwp2cx8n562a4jyild1hvnihrpcsq6-python3.13-django-5.1.7-dist \
  /nix/store/ibcckxasp3gjgjhkgvlzhgh1fjaah7z9-python3.13-netbox-bgp-0.15.0 \
  /nix/store/lpp6q04q08vmw6q3940yqmf8gx2rbp9m-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/8mqjjfvqz61wj3vryivm6zcngnpsc6ah-python3.13-netbox-documents-0.7.1 \
  /nix/store/64cy05qn92g6yyhl05wsh2mq6c4fddx4-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/symlchr0nf277mw9rxy9s5qbb956i0af-python3.13-netbox-interface-synchronization-4.1.6 \
  /nix/store/z8awsb4inhcspqcij8rcxxmmr7srn6rn-python3.13-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/7vd3qdy4skd5qg6ik01fa39gbn369bb8-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/ccrsy8p6ckjcvw5rfj6myg5s90a1hn9g-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/6dq7bv5n9smckm9bvqmpawnwi509d6l9-python3.13-netbox-qrcode-0.0.16 \
  /nix/store/lywnyn53g6vhfxg18x134y3x9qgwn9na-python3.13-netbox-qrcode-0.0.16-dist \
  /nix/store/r4s7ipjpk1ddh35wxy3xa0g6kj8758c3-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/giy412ndgp671l77l2g6fmfgwbr91aic-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/314jjd2sfl48f3x8ajc9yh6lg5vy0c6q-python3.13-netbox-routing-0.3.0 \
  /nix/store/37wciqllbn9spsz69abnwx14gxl75c75-python3.13-netbox-routing-0.3.0-dist \
  /nix/store/x91il92dzgxjvy8adm09lag1jvis3r0x-weblate-5.10.2 \
  /nix/store/nmicw6l4y2505cbly6921mcwb80caqda-weblate-5.10.2-dist \
  /nix/store/zlff0kdpsiwvn0skg705g76p56dsiwpd-weblate-5.10.2-static
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388847-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1vwqb3d90lxg596s0mc2lszk3jb49k57-healthchecks-3.9 \
  /nix/store/9i987dsg6qi8vficn61kp8dn7d2dwqyz-netbox-4.2.3 \
  /nix/store/phxv5lp8fd75zlidryph638jgf2ng2f7-netbox-4.1.7 \
  /nix/store/sm3df34iaq8m46a8rxqqzyinphvni7qm-python3.12-django-apscheduler-0.7.0 \
  /nix/store/clabhj779g2lm1r55ksh0jbyy2hb5j5c-python3.12-django-apscheduler-0.7.0-dist \
  /nix/store/amx7xccpy0xaipp78n0wsbzvkclq3skx-python3.12-django-5.1.7 \
  /nix/store/gbrgs5p55sb4l4dw4wgsb5k7kvjzxh3r-python3.12-django-5.1.7-dist \
  /nix/store/fc0q6lfd8a4gvw7n3wx803m37xwwfcnx-python3.12-netbox-bgp-0.15.0 \
  /nix/store/q4v4zyl5ksdxrhxb4q1yf1mjhdhz6d4j-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/a0bf4l8n6d9im703aap6pz0q1p0grcrl-python3.12-netbox-documents-0.7.1 \
  /nix/store/jznkqvwr5bcmkywndyzsqcmx0x2jd4r5-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/zjvp96bbcslp8hz901qdwnlrqig7473q-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/1kwsfkx4y1pa8gl3pm72za0xp5q4j4qx-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/hk8igx20dv4a3228w9sx6yirwwgad068-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/qj060zlhjzraj00pwm33dvcxxbcwip4n-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/0701saihqx5l6jn2ijdzczcjfhxa79rf-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/2nlnfrc1idfz28rnja964l77srp46asn-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/af17cklsc53gw8jiah3yfm23yr3jgshd-python3.12-netbox-routing-0.3.0 \
  /nix/store/aa4ffxbmzgd4j0qfd4kpddm1ws5c64h0-python3.12-netbox-routing-0.3.0-dist \
  /nix/store/6dwxbysyffc6j97whwqggl77s4bxjjqa-python3.13-django-apscheduler-0.7.0 \
  /nix/store/19jp7ja43mbqsmf9rk50hk9igiwjpvmg-python3.13-django-apscheduler-0.7.0-dist \
  /nix/store/pbsm60q8834nffw3q98p7mr1f1rxv7k8-python3.13-django-5.1.7 \
  /nix/store/11zl5ym66l4bi5pkvhcwcwk5xx4kkvdz-python3.13-django-5.1.7-dist \
  /nix/store/6awkd5lam1q67zlp2appxx4nivdasfqc-python3.13-netbox-bgp-0.15.0 \
  /nix/store/8rrmm1j23046xx54nqnhxg61alvchrk2-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/1ah4apr8qg0lx2ihhxbi4yvc0hxi5xi9-python3.13-netbox-documents-0.7.1 \
  /nix/store/pcqqgr3gcybgm27gasxighg6h86jj67k-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/8iybm7vlbwfmy7329fsshvsd3rqqxk84-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/c0y5pl4m1i0w5jc3h3pxhj9lizijjp63-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/mx7djl7g95bqcav1x1nh7ib1x9q0r372-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/jjb9vw5kwg5l8d2fp9zk449sn4kn0x55-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/hvc0bjz74b3vk1rdxqhja4903ds3k017-python3.13-netbox-routing-0.3.0 \
  /nix/store/c2k2k9ihllk184fk0vj5qmhixlwnyyjv-python3.13-netbox-routing-0.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388847-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9hm02v1x136rl5y4gn11h942arbsilq4-glitchtip-4.2.5 \
  /nix/store/g1v3aax7zxjmvvhj92a2x3yxyyr5x2sd-healthchecks-3.9 \
  /nix/store/7y933k0v2brj6zp8vl9qz5q5bng9d2a3-netbox-4.2.3 \
  /nix/store/ny7y9x8ai13zzx9zjqyb64f3xpha3zp3-netbox-4.1.7 \
  /nix/store/3cqmj3p80brsp6vl5yigxl3pxq92m0bj-paperless-ngx-2.14.7 \
  /nix/store/mixzad70rzxp53b7fg06dy0qrwg673yy-python3.12-django-apscheduler-0.7.0 \
  /nix/store/q59wsxb0ypravkdfxshqkzmjyl9sf9gy-python3.12-django-apscheduler-0.7.0-dist \
  /nix/store/icy6mb65wqjia33r4da9aangx6z6m4gz-python3.12-django-5.1.7 \
  /nix/store/njqbv5nakhw4f1hd06x6dajnzgf4d72s-python3.12-django-5.1.7-dist \
  /nix/store/7nsgrnvh475wg4k2h68g1gy89xv5wqh9-python3.12-netbox-bgp-0.15.0 \
  /nix/store/njc14pn4ixjp12ahbc42p1x0hzyxh60c-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/fzfsax31qf8ai95pj87ljixyvzqmlhbj-python3.12-netbox-documents-0.7.1 \
  /nix/store/2g4gznmmy92y70s0w1jqdq1n6mwn6wmz-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/dl8pcsy8fnsvw0bbi103cx0ni3mlqjwb-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/1vgaxnc26ldpnp5dk603rhvs9j45i6dy-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/i56jy471rcnc4sp6hdzdk60ya5yivglr-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/rp2y0lsl8pr8m6h5afbfzg4qapmwsw00-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/gyiajshc5n36zc86fkdrimnvn16fjk72-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/26y7qflcd73g3sfrcwdx3z0hz57wc4fs-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/4pczw2rksh2j25vrzgi0zmiizh8bzl6b-python3.12-netbox-routing-0.3.0 \
  /nix/store/k73ixm1z9rhb230dmywmc3x5wfig9l37-python3.12-netbox-routing-0.3.0-dist \
  /nix/store/p075yxhdh9k9jyjdhg40g2qpzxr7b2q2-python3.13-django-apscheduler-0.7.0 \
  /nix/store/xlf57w36wx0i47nyn9jdmb3x40vvypli-python3.13-django-apscheduler-0.7.0-dist \
  /nix/store/p0vv6s5bzw7ikr8jjfmgz4c54l5ahz4f-python3.13-django-5.1.7 \
  /nix/store/8cpai01cfjh8azkdls13cjslacs228np-python3.13-django-5.1.7-dist \
  /nix/store/bagqrpvqkza27yfw3f4y5xvwhzdgaisg-python3.13-netbox-bgp-0.15.0 \
  /nix/store/fvcjbc9q8kj0flddghhx4jfc1dxbr0gr-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/nhf9q8jfd1jymhkmpckf6yg2812m6rfx-python3.13-netbox-documents-0.7.1 \
  /nix/store/36m7pr3vi0a79qnc6lr70r1y5nngv7fb-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/hpf6b7skq6sgvlbrzbf97lp1rys9zlb8-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/5zqg3c54y53100sbf2hjdym7nljyirq5-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/3mzdai1562wciyxfpr6ladyr8a4mblra-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/a0983jncqwk2clab1pfr51girjcb9y71-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/bknhmzy1mmhfd5kwn9lpfdnpiflpy52j-python3.13-netbox-routing-0.3.0 \
  /nix/store/cdv6ir0rp3pfzryiv2sgqniagll9yp5i-python3.13-netbox-routing-0.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 53 packages built:

- glitchtip
- healthchecks
- netbox (netbox_4_2)
- netbox_4_1
- paperless-ngx
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.django-apscheduler
- python312Packages.django-apscheduler.dist
- python312Packages.django_5
- python312Packages.django_5.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python313Packages.django-apscheduler
- python313Packages.django-apscheduler.dist
- python313Packages.django_5
- python313Packages.django_5.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- weblate
- weblate.dist
- weblate.static

---
### `aarch64-linux`

  :white_check_mark: 53 packages built:

- glitchtip
- healthchecks
- netbox (netbox_4_2)
- netbox_4_1
- paperless-ngx
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.django-apscheduler
- python312Packages.django-apscheduler.dist
- python312Packages.django_5
- python312Packages.django_5.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python313Packages.django-apscheduler
- python313Packages.django-apscheduler.dist
- python313Packages.django_5
- python313Packages.django_5.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- weblate
- weblate.dist
- weblate.static

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- glitchtip
- paperless-ngx

  :white_check_mark: 33 packages built:

- healthchecks
- netbox (netbox_4_2)
- netbox_4_1
- python312Packages.django-apscheduler
- python312Packages.django-apscheduler.dist
- python312Packages.django_5
- python312Packages.django_5.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django-apscheduler
- python313Packages.django-apscheduler.dist
- python313Packages.django_5
- python313Packages.django_5.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist

---
### `aarch64-darwin`

  :white_check_mark: 35 packages built:

- glitchtip
- healthchecks
- netbox (netbox_4_2)
- netbox_4_1
- paperless-ngx
- python312Packages.django-apscheduler
- python312Packages.django-apscheduler.dist
- python312Packages.django_5
- python312Packages.django_5.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django-apscheduler
- python313Packages.django-apscheduler.dist
- python313Packages.django_5
- python313Packages.django_5.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
