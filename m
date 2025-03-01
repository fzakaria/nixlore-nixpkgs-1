From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 22:04:20 +0000
Message-ID: <386013.c2692441160@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#issuecomment-2692441160
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 386013`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13608772972

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-386013-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s7kv8a4x8z5bx89qklcb0fnlk7aw9wrw-authentik-2024.12.2 \
  /nix/store/g9257civyj79jgqgfisgl8vy681lchpx-glitchtip-4.2.5 \
  /nix/store/4z86lis5kj8lnq9gwlh99pj3fxmcbpcm-python3.12-mailman_web-0.0.9 \
  /nix/store/ci0axy2g5xxglyf897zalnfpb5c07lpi-python3.12-mailman_web-0.0.9-dist \
  /nix/store/jdi2bh9gg6w08g6924fx7gsmzk2pl3jd-netbox-4.1.7 \
  /nix/store/sg4w6fdkhh4v3a1rvi3s2fm0gvpgnq4d-paperless-ngx-2.14.7 \
  /nix/store/1f47835ar5qq9dnqajq3qcjh2xq2k54r-peering-manager-1.8.3 \
  /nix/store/r3155wcjy651ihwg5qw0qbhcrsl6k622-python3.12-anonymizeip-1.0.0 \
  /nix/store/rr8158z18il47jc29rm216wkcr7x5nc4-python3.12-anonymizeip-1.0.0-dist \
  /nix/store/ipjs8l16s33fav9508dj8xzb1yq9xv93-python3.12-celery-batches-0.9 \
  /nix/store/lvh8h9w232mdr3f0p5g0p1pj7w7zwrvr-python3.12-celery-batches-0.9-dist \
  /nix/store/av5kpbjd483kr9kjk7fjvs6p49v584fm-python3.12-dj-rest-auth-7.0.1 \
  /nix/store/2shyrcaadc0c36fqdqlmskpmxmrf8jly-python3.12-dj-rest-auth-7.0.1-dist \
  /nix/store/dss43b1dvgjlgwjchgzspi7lm8p68b4d-python3.12-dj-stripe-2.9.0 \
  /nix/store/sk4nbp6s9cp3yps88g05qj9vxs16hygd-python3.12-dj-stripe-2.9.0-dist \
  /nix/store/4wrin90dkzysa13zlichzr2804zgjrqq-python3.12-django-allauth-65.4.1 \
  /nix/store/8ggn3f9hzcxfnnfmdns7r1kwjarybrbn-python3.12-django-allauth-65.4.1-dist \
  /nix/store/3ijc8ximcr3rfz89lpcxh1fpxvh9prr5-python3.12-django-organizations-2.5.0 \
  /nix/store/f1zgljrqcj36r1br8iic51ds6kvx8alr-python3.12-django-organizations-2.5.0-dist \
  /nix/store/0gbidpbd09zxsch6zsb5qkvc84wbcl1h-python3.12-django-rest-mfa-1.2.2 \
  /nix/store/kgnmvm1vxwz5rcq8s6hgsq3c4ka7bbw7-python3.12-django-rest-mfa-1.2.2-dist \
  /nix/store/n9hzn70y1rxhx2n43fyzpi31rarsh64q-python3.12-django-sql-utils-0.7.0 \
  /nix/store/jmmllcixpw48fi9zr4mxm6wqi0vyhixz-python3.12-django-sql-utils-0.7.0-dist \
  /nix/store/ca67bn3nh0scwhfj0555jjbbpqd2fxmi-python3.12-drf-spectacular-0.28.0 \
  /nix/store/n1j6p8p2p23ifjsvsm7as5kkyw8r4sh0-python3.12-drf-spectacular-0.28.0-dist \
  /nix/store/qsf4khyyij9lcm998mq6sp7sxl1b5f8y-python3.12-drf-standardized-errors-0.14.1 \
  /nix/store/klsvbsb844afxxp7fzw8xl3iy6n472ca-python3.12-drf-standardized-errors-0.14.1-dist \
  /nix/store/nvibak08pbj19g3d81z5bfjw8i1hh90p-python3.12-netbox-bgp-0.15.0 \
  /nix/store/p32xb8b6zkkvk276yqlvn19zsihi56hg-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/jyzv2j8hisg4g2rkdd4cgnnyqax2g15v-python3.12-netbox-documents-0.7.1 \
  /nix/store/vg8d1b4kyvi3f5svlys4m58qfnab6k8v-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/shvf9bx9z97yw7csskja31si1pqwvprk-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/qcznsl8sinfshfwdv3shzid1qwd7s5zp-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/0adkckjsqhqw1mg85fw1kg47g6gd460b-python3.12-netbox-interface-synchronization-4.1.6 \
  /nix/store/jcw3pf5sw2hg1q65c75d1049k6hifcsr-python3.12-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/a5d0rsf5wmy4s89hjgfw0dvy4fl7bbjd-python3.12-netbox-napalm-plugin-0.3.1 \
  /nix/store/xhfmp9scivaz1rydhmwxgg4bz7nzrvab-python3.12-netbox-napalm-plugin-0.3.1-dist \
  /nix/store/i1yjhg0zmxm6z8rybr1s3xiv02jsgf2c-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/k9clnpnqiw70dmbqsy8425zjg49l5b29-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/ha73px9dmivpzrqm9k0aps53sw73l1fp-python3.12-netbox-qrcode-0.0.16 \
  /nix/store/b9jw6ng33lbfcb48h7c3lhr3dygmvpv3-python3.12-netbox-qrcode-0.0.16-dist \
  /nix/store/gqxkr59gsyhwha7hlz8whp4bai1mi512-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/b8qrlanyh55ikqg9q6dfvrxyn6az2p4n-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/ph20f49r4cnqciavfmxsbqrivqvic1wk-python3.12-netbox-topology-views-4.2.0 \
  /nix/store/kakx0zcmdl9rqf6mr5xyh3fjiapkwb0l-python3.12-netbox-topology-views-4.2.0-dist \
  /nix/store/dqyd3yr43lh7gysv14ljk8d56c65ds7l-python3.12-symbolic-10.2.1 \
  /nix/store/jjlc0bq76jx87dshswq3rmnjkn8d2dfg-python3.12-symbolic-10.2.1-dist \
  /nix/store/4n09dx5ywddi8924gg3mdk5mdpblk52v-python3.12-uwsgi-chunked-0.1.8 \
  /nix/store/qj86b5i8mfn8w4xb0klsagzjh96ygvqi-python3.12-uwsgi-chunked-0.1.8-dist \
  /nix/store/n9k0278swglihvs5m98a3m3bfzkbffb3-python3.13-anonymizeip-1.0.0 \
  /nix/store/p2jjr4zmax4hgmna4b69x9b4cnwx51ry-python3.13-anonymizeip-1.0.0-dist \
  /nix/store/p2rvbf79z7950dwvbs9g1zmjnslc9q38-python3.13-celery-batches-0.9 \
  /nix/store/jjz60w3b3n1vkijdv9alny27jhavkamz-python3.13-celery-batches-0.9-dist \
  /nix/store/8n02kgrdfwq9y3gmnz97aw4ma010j2hy-python3.13-dj-rest-auth-7.0.1 \
  /nix/store/6gi4iky28hgfn73ih86z765jb7nhrbxv-python3.13-dj-rest-auth-7.0.1-dist \
  /nix/store/jxg09mnjnlpj5a4a2lman75sb8f409ws-python3.13-dj-stripe-2.9.0 \
  /nix/store/nk0rf21d6fjgdncpciiwcnpp4iki0v7p-python3.13-dj-stripe-2.9.0-dist \
  /nix/store/w45zqhyqs44r0ahjhbsarr9m2bngc3zv-python3.13-django-allauth-65.4.1 \
  /nix/store/92mph5knmvj53j8qphi9xbcccwsx7x8h-python3.13-django-allauth-65.4.1-dist \
  /nix/store/0b23ba2f474jym4f3yq91lmz1lf4lyj6-python3.13-django-organizations-2.5.0 \
  /nix/store/qxb4zf0b9qqpd1y4yf7ff43pchxxi28b-python3.13-django-organizations-2.5.0-dist \
  /nix/store/5h5hnqfpwya0qqcw9fqblfcy1wp1iwrr-python3.13-django-rest-mfa-1.2.2 \
  /nix/store/6fzk216kayiswrjymm9fhnbjb5cqhbnh-python3.13-django-rest-mfa-1.2.2-dist \
  /nix/store/0k3hmayy6wv62pavwsxfyxx658m31k9c-python3.13-django-sql-utils-0.7.0 \
  /nix/store/62asqgwkdzcssj68kp770nfa7wi5wq80-python3.13-django-sql-utils-0.7.0-dist \
  /nix/store/dr2r1p3any5q1a7ajc4ridljglr27bb7-python3.13-drf-spectacular-0.28.0 \
  /nix/store/swvn0m6fz3n5y0an18ha6ccgzrjm9k51-python3.13-drf-spectacular-0.28.0-dist \
  /nix/store/kxcwrsixs8wvqxdw5mzrqbmk0ngw8qp7-python3.13-drf-standardized-errors-0.14.1 \
  /nix/store/yda1qx9ph13fkcq12ijs5k7hwpdrb4bf-python3.13-drf-standardized-errors-0.14.1-dist \
  /nix/store/vqry0rb8349gvvs248ymgcp7zdvb4fd5-python3.13-netbox-bgp-0.15.0 \
  /nix/store/qg1pnq60fsfivk0dv51bvlhkaiqxbc1g-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/7ic7z16h4hkhzilbd96y45j4cin5c8vb-python3.13-netbox-documents-0.7.1 \
  /nix/store/fqypfvvb836ii1jr9yk5wnp31w9h43rn-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/pn67w8i1hppjyvlf3qvci7wl2dbncf02-python3.13-netbox-interface-synchronization-4.1.6 \
  /nix/store/74zriw5xlqkar2qyh8a6j3dvz4mn67fp-python3.13-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/859xc2108j901qpgw8m55w9gvmz28j3j-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/25q9y5klwwnkmywpl3rwadd6xznm07r6-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/7271f62ylwp070m8ykz8blb47sn598pz-python3.13-netbox-qrcode-0.0.16 \
  /nix/store/hmhxcv8piv37y2sm1wz6973spl7zj4mv-python3.13-netbox-qrcode-0.0.16-dist \
  /nix/store/jav81117g7rlndj97nqlqi8q4zq9l4v5-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/1fskj9l4x2zasdfp0yp0hwq1d5xqxyvw-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/8gb8bpbmfpdv5izi6f7zq63jcwavc1gi-python3.13-symbolic-10.2.1 \
  /nix/store/0jz7av02plzp106023rbcrnkp7bjj22k-python3.13-symbolic-10.2.1-dist \
  /nix/store/bcvj9bgbmyclmnx7kcwr1bzn02yrl1qk-python3.13-uwsgi-chunked-0.1.8 \
  /nix/store/a0xic40gby3lra24s7gxbgn6xk5awm31-python3.13-uwsgi-chunked-0.1.8-dist \
  /nix/store/csh923jdp51cpizaqx9x5pg51raxqyar-python3.12-tandoor-recipes-1.5.31 \
  /nix/store/3zxc6zmkgsyspmsr44vhj1y1kwb1qlnv-weblate-5.10.2 \
  /nix/store/py20jzkk33r4kbinvd83p22pm35gny7c-weblate-5.10.2-dist \
  /nix/store/ks737ckahyk1lps5mk2s002gxcadf7xh-weblate-5.10.2-static
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-386013-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8yr416w4zhlkahv5lli3dvbhla7y3mj4-authentik-2024.12.2 \
  /nix/store/q9f2jbbbc4ryrj7r525dyg22s3bd52wh-glitchtip-4.2.5 \
  /nix/store/vxbkp5kdw1dpf2p9jkw02qvwf2v1xcf0-python3.12-mailman_web-0.0.9 \
  /nix/store/x4lyksip1amj9gz4hnalwxvf3iyn041j-python3.12-mailman_web-0.0.9-dist \
  /nix/store/01ap6mrpxzgn71si313qfs7qz935dr47-netbox-4.1.7 \
  /nix/store/ka3j7z9l5ra52f1pysjg7dn7rgz6gf41-paperless-ngx-2.14.7 \
  /nix/store/lw8v0jk3w799qpg4vvh6s16nvjv3f7xc-peering-manager-1.8.3 \
  /nix/store/56ayq4qzdzm7s6hqa3kmyhakqxmq00sc-python3.12-anonymizeip-1.0.0 \
  /nix/store/0hz6zx0lb4p1j6b4qaw6pgqj2b1bwhry-python3.12-anonymizeip-1.0.0-dist \
  /nix/store/agc2jms6m012hk89s2wlbr548dx6zapb-python3.12-celery-batches-0.9 \
  /nix/store/ikrc9dpapph2rgchsaswa0q9dmf7nrik-python3.12-celery-batches-0.9-dist \
  /nix/store/1c7yhxd6i0525vq02m844x6b7bdqrvq6-python3.12-dj-rest-auth-7.0.1 \
  /nix/store/1wli10iszpc4wim61fcpzrglkld9br7y-python3.12-dj-rest-auth-7.0.1-dist \
  /nix/store/1z14xfb5vwn0ic64d2hwfrywyqpphab0-python3.12-dj-stripe-2.9.0 \
  /nix/store/y0r4ff9nxxj0zx2p29zmlk9rismhngrc-python3.12-dj-stripe-2.9.0-dist \
  /nix/store/nvsj7jmqjhz1blszjsrkh0xgapd04929-python3.12-django-allauth-65.4.1 \
  /nix/store/ipxcf2k49mhqdwhk6ibcj7b7wcim8z72-python3.12-django-allauth-65.4.1-dist \
  /nix/store/bmc7dk0fhgwz9rzg0mnyf7d9qkfvr710-python3.12-django-organizations-2.5.0 \
  /nix/store/xk4nw3d04p3iqcjfbyxh1hcjavx8z70w-python3.12-django-organizations-2.5.0-dist \
  /nix/store/ppr7b6djbsj3q632md5ym88x1z0bh1n5-python3.12-django-rest-mfa-1.2.2 \
  /nix/store/mhkf9kdq0w74hv2wkyg5lcvk6cb8yld9-python3.12-django-rest-mfa-1.2.2-dist \
  /nix/store/rcd28vb93mp0hd1hw7rdqybvafhajl4r-python3.12-django-sql-utils-0.7.0 \
  /nix/store/xd795vkrvr0pz40wlkmwv139bhvaz427-python3.12-django-sql-utils-0.7.0-dist \
  /nix/store/x7kilfx98da9plmlmsh3cai1lv8qh603-python3.12-drf-spectacular-0.28.0 \
  /nix/store/z0pjrl5fr5p69v2l6hdw7iz2a7swf44x-python3.12-drf-spectacular-0.28.0-dist \
  /nix/store/v3qz5q607nb8gaq0a0c14pfzdb20xvln-python3.12-drf-standardized-errors-0.14.1 \
  /nix/store/i5339ps9f5dcwjbbfabmigmsxa0aa603-python3.12-drf-standardized-errors-0.14.1-dist \
  /nix/store/m0jwalyn0qnwdh026pcds84dx94k2wsc-python3.12-netbox-bgp-0.15.0 \
  /nix/store/218h978xfn06lrvj33986vcsbq7vl62w-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/7gnmjjrgxswh05z37lsgm6l4rvvsc54v-python3.12-netbox-documents-0.7.1 \
  /nix/store/0j1apc5727ixx6az47ig42ibplfg680x-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/9qi88g7yi10130h6qmrcp7kqfsbmfwgc-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/qsx2zjiz7gn2jd82hkk9j0ppk7bf2cfd-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/sjgh1lbi6byf9a7yvcdv9wddrpa91iff-python3.12-netbox-interface-synchronization-4.1.6 \
  /nix/store/nn6hmpnk609575czhiyhs2881dv8ivsd-python3.12-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/y97nrs098wgmn1spql70lnh2bhb2764b-python3.12-netbox-napalm-plugin-0.3.1 \
  /nix/store/8psh9fsc2kh5cp1d552my7n43iz763wv-python3.12-netbox-napalm-plugin-0.3.1-dist \
  /nix/store/2hn97035dcnsx2ax9iplyl68x07x95yn-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/mn6q1x4w8a4b0h952gnm9crxrnfvb6x1-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/jpjhq47zydif8rms03kdqcjvps490b77-python3.12-netbox-qrcode-0.0.16 \
  /nix/store/a3pw8h7ddkvdvbbl0rikl624xasr0dcl-python3.12-netbox-qrcode-0.0.16-dist \
  /nix/store/i8nhkjpw6r8givhfi2mk25caz7jrivba-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/xpw7lmaxn0rlaay7mn5g1cm8m16k57b5-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/yd6fl0b9ca8rmfy67d46bj9x9bimc26r-python3.12-netbox-topology-views-4.2.0 \
  /nix/store/n3vwgljrlcmwhb9l4dzni4lzdsb6qrjk-python3.12-netbox-topology-views-4.2.0-dist \
  /nix/store/7aknw5i3qq0383jqpzgia9yxjhm8bq5i-python3.12-symbolic-10.2.1 \
  /nix/store/z8sig6x0mbkk8bv21vbaq0phahbhgfxp-python3.12-symbolic-10.2.1-dist \
  /nix/store/sa1z1rgg9rp1bpzyy0brs8q412fzjwwp-python3.12-uwsgi-chunked-0.1.8 \
  /nix/store/7m4kr83b66bl5x6mfpaymdfqhgkf5cmv-python3.12-uwsgi-chunked-0.1.8-dist \
  /nix/store/6ah2wzykf08ql80m2wvv3kwq8cf7qryk-python3.13-anonymizeip-1.0.0 \
  /nix/store/fbl3zp3m6b7dfqghv09hpcpvzi53kf6h-python3.13-anonymizeip-1.0.0-dist \
  /nix/store/j5f3hh5cfsxz03pd38mjskz0198dwsin-python3.13-celery-batches-0.9 \
  /nix/store/k89s2zxfzfljwhrf20sc27bx07jg916v-python3.13-celery-batches-0.9-dist \
  /nix/store/8vgisj7xyl4kald7idkb9vfxf585h0j2-python3.13-dj-rest-auth-7.0.1 \
  /nix/store/35q5nl0q91hgm4rafx58sm407k17chqc-python3.13-dj-rest-auth-7.0.1-dist \
  /nix/store/lmfaazh2rpmvm2ijkrnc13rdg9lk86g6-python3.13-dj-stripe-2.9.0 \
  /nix/store/c2sqg4wwpyzhi4pf0y2c19i2gkcajbfd-python3.13-dj-stripe-2.9.0-dist \
  /nix/store/dkdk1sm9h2k3rx3rpm7f4vmz8nvfy08b-python3.13-django-allauth-65.4.1 \
  /nix/store/ylfnhcc1dq7scim22g8rd6rzxk6y9ihm-python3.13-django-allauth-65.4.1-dist \
  /nix/store/6jsiini5198a7vsx7vx4jh5jgq6n3vym-python3.13-django-organizations-2.5.0 \
  /nix/store/yxa59mx8gmmh81d7phgwhd9ygkm68ci8-python3.13-django-organizations-2.5.0-dist \
  /nix/store/m6xbrdqqv94l3cg1qxadibiwkcpqgzbl-python3.13-django-rest-mfa-1.2.2 \
  /nix/store/wkdllqiyj70zjsnm8p6p4mjmg0raq9p5-python3.13-django-rest-mfa-1.2.2-dist \
  /nix/store/yjx78ilxblfxykbfqkb91p4qxnlpf6ik-python3.13-django-sql-utils-0.7.0 \
  /nix/store/50w1dqrki082hfzs6cmhgykyi4gi35hk-python3.13-django-sql-utils-0.7.0-dist \
  /nix/store/rh69bdspns4dch0fip35mq94hgqxy1m5-python3.13-drf-spectacular-0.28.0 \
  /nix/store/16ifcxglqvfzlqzx7mgax09m5paq2j55-python3.13-drf-spectacular-0.28.0-dist \
  /nix/store/jwgf4k25985s1jkrzm2qqfijhqd16rzz-python3.13-drf-standardized-errors-0.14.1 \
  /nix/store/q2z7zm7p0z7mg1nq9clla2gcwdlsy788-python3.13-drf-standardized-errors-0.14.1-dist \
  /nix/store/flb9qi5q9zmahzjaikggm5415cq232fv-python3.13-netbox-bgp-0.15.0 \
  /nix/store/lk3avdp5lg8l1wcp5nci6lnkikdb69r7-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/w2pmhvi3b6jyp7mv0njc7p4l2v4a2k4y-python3.13-netbox-documents-0.7.1 \
  /nix/store/cl2yhpicfz80sdk9a7f80ayagzzlbl4f-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/ri1x58vjyck09j3s2cna6iv82cdfkj6f-python3.13-netbox-interface-synchronization-4.1.6 \
  /nix/store/230i25xjav5i4s9vs9fgh4v6z4qxpvp5-python3.13-netbox-interface-synchronization-4.1.6-dist \
  /nix/store/hkl8ak2n6nj3l4n62r88b2pcl370d2hp-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/yvs2ad30aggg2lyadxa1m5ir3gdk3lcz-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/prmy6a0a2fjn92d02039bz2rds4lzcay-python3.13-netbox-qrcode-0.0.16 \
  /nix/store/dw4c7gs2k4444mm30pqh86v963xkfs9n-python3.13-netbox-qrcode-0.0.16-dist \
  /nix/store/shw0s6y559vj65hmjq9pfalhgwn1nwaj-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/j4bppf80w2dnfac1g18rwc76i4cd6zkh-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/20426gg8xfmj9frk9ixw88mxyjal3n04-python3.13-symbolic-10.2.1 \
  /nix/store/bx1asxawgzbp1ib91k1qc445zl58irai-python3.13-symbolic-10.2.1-dist \
  /nix/store/fc5h2wqfkdz6z9ckbf0i8wa5qk5s9xxv-python3.13-uwsgi-chunked-0.1.8 \
  /nix/store/2azl1vsiq6k2r4hkvb90qv21ksdm0ppr-python3.13-uwsgi-chunked-0.1.8-dist \
  /nix/store/4bqa2cp7q2smd3k41if9dlag6fwqphrh-python3.12-tandoor-recipes-1.5.31 \
  /nix/store/ndgrg36bq8y77sv6gjmkljvfxk9z3j0k-weblate-5.10.2 \
  /nix/store/d6y2ligdgsn6wc0na1bm90jccapjxkkj-weblate-5.10.2-dist \
  /nix/store/5xj4yny2w2r8z4qawazk1yr3z5jrw8y2-weblate-5.10.2-static
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-386013-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8jvb9v1i64wai0v8314whaslqbq365yc-netbox-4.1.7 \
  /nix/store/a4fy59nlqwrmclwb8x6zb26zi91drg8h-python3.12-anonymizeip-1.0.0 \
  /nix/store/p7ay6bgc68x8nlim2jppw99ziv1xqa46-python3.12-anonymizeip-1.0.0-dist \
  /nix/store/bdnjqh8wp2792bjk232374vdj5b9z6qd-python3.12-celery-batches-0.9 \
  /nix/store/2c4n7qd384jkhrzksdszi0v6d5p032x8-python3.12-celery-batches-0.9-dist \
  /nix/store/f27n6405d7jz89yi1sfrm6hhnisyjb39-python3.12-dj-rest-auth-7.0.1 \
  /nix/store/df86k5kbr641j42ga9xm5k418ixdj0zm-python3.12-dj-rest-auth-7.0.1-dist \
  /nix/store/6kbdv5m3fimgc20lv8vi9y8i4k0x45yx-python3.12-dj-stripe-2.9.0 \
  /nix/store/0c5yw13rm7km8gn62svjkbkwp3saf46f-python3.12-dj-stripe-2.9.0-dist \
  /nix/store/bvscp4lf3bzsy4g4319hp490qnxyy6nf-python3.12-django-allauth-65.4.1 \
  /nix/store/rnkjqynq1jxl10wksf3mb54297layh2l-python3.12-django-allauth-65.4.1-dist \
  /nix/store/26nx8skjl0nbjh1hwill4hp323174b9s-python3.12-django-organizations-2.5.0 \
  /nix/store/i71pqbs3ck17sj0ial96qsaslgi5hpv1-python3.12-django-organizations-2.5.0-dist \
  /nix/store/x68l37fiashqsrg7pxavr0s55i0m4vzx-python3.12-django-rest-mfa-1.2.2 \
  /nix/store/zwqpqcgs2vby18dnzgv6a8g33riv38i3-python3.12-django-rest-mfa-1.2.2-dist \
  /nix/store/jvc6r4sficwl38nwpqsyzcz30sia2j50-python3.12-django-sql-utils-0.7.0 \
  /nix/store/wkfb3lrh074p25fz1g73ks5kn6rv0dal-python3.12-django-sql-utils-0.7.0-dist \
  /nix/store/rcb47x5jm6dkgp9gpypfqmfn5b6rpfk5-python3.12-drf-spectacular-0.28.0 \
  /nix/store/qnlaqmhjfbxh254sv154a3md2kbp6320-python3.12-drf-spectacular-0.28.0-dist \
  /nix/store/4fwz3k1429as1fp7dzq6ykiwi1pykg73-python3.12-drf-standardized-errors-0.14.1 \
  /nix/store/avf0a4b7wk2rf09n2izmqawv0hzp1mph-python3.12-drf-standardized-errors-0.14.1-dist \
  /nix/store/r1q863gh3nm6kqb7jrpsicpb5cf6lxyz-python3.12-netbox-bgp-0.15.0 \
  /nix/store/0wi3nal9szrlgh9rc4c4il3l0k0h87wq-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/wnx8p7dh3hif707rjilc7f0wal8g9jga-python3.12-netbox-documents-0.7.1 \
  /nix/store/x7791zzz6707vsqwaj4q65si7xzjc06w-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/3lw0x27w6nxi4bb2ak39zjvfc4y666p8-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/fpx80iw5raq6c09f2bmq7h9z2fjv7kkx-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/m941pr4qr56a630l8jnhb6kn2lsl2qsl-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/h1y5lac5kfzj10dlz5bwiczx82fswpc1-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/m22k920hy1kpcnnz2r9iflw63qr1j3s3-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/zq2aw2fdamrni3fj654m0wql7bl7cayj-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/56drjy7f27k3db6inrdf6j6kxv88vmli-python3.12-symbolic-10.2.1 \
  /nix/store/b3k1qad8l9gxdp3pm3j7hrfj77bxi1a3-python3.12-symbolic-10.2.1-dist \
  /nix/store/9xnaqbdina6kpq7wbv3ni51whmy8aqb3-python3.12-uwsgi-chunked-0.1.8 \
  /nix/store/ypgq8drrc2b61k5bcg2pz1k8y3iw2d04-python3.12-uwsgi-chunked-0.1.8-dist \
  /nix/store/bz33b4vygdf616ik46dcidjdzcyhdann-python3.13-anonymizeip-1.0.0 \
  /nix/store/nd5zcb5n7y30sgfljvha252gqhhgzvjc-python3.13-anonymizeip-1.0.0-dist \
  /nix/store/1nnqyrz86jzgm1bnxf07bs19isi2v09k-python3.13-dj-rest-auth-7.0.1 \
  /nix/store/xmgvkg2zm7a3sih3svk309h5mv852zqr-python3.13-dj-rest-auth-7.0.1-dist \
  /nix/store/c2g4ywg34lfg66nf81pq04wydywf3q7a-python3.13-dj-stripe-2.9.0 \
  /nix/store/gi0ahcq2jrrk4n438f5mwz72mcxwhs7n-python3.13-dj-stripe-2.9.0-dist \
  /nix/store/rg0yvrh0q0sfrs4cn0lvrapm07vkchmn-python3.13-django-allauth-65.4.1 \
  /nix/store/ni4sc8vbcfb45sbsis6p98dkq8dc9k37-python3.13-django-allauth-65.4.1-dist \
  /nix/store/yw7ccgpg6ljz4qmwzkvb1g6a15a4cg5q-python3.13-django-organizations-2.5.0 \
  /nix/store/vrjcqfvp3a9xlvhn99sx97xv6yjxqvv8-python3.13-django-organizations-2.5.0-dist \
  /nix/store/h8ppf9852fl7dc97zlgbk3jw9mdlkcws-python3.13-django-rest-mfa-1.2.2 \
  /nix/store/ma5fp2q1kkf4la3z11nfscs0fbbmxr4q-python3.13-django-rest-mfa-1.2.2-dist \
  /nix/store/7wanp15hq927lf8kzs9jainmrc2ci6py-python3.13-django-sql-utils-0.7.0 \
  /nix/store/ig7fwxlcyrzydmhz845zma39kmiwvyl2-python3.13-django-sql-utils-0.7.0-dist \
  /nix/store/7d8kknxkgy4b2zv52q82jx80fxij2zz3-python3.13-drf-spectacular-0.28.0 \
  /nix/store/yd8fva73lzl3fg0rqkdwsmh66mnjkdzq-python3.13-drf-spectacular-0.28.0-dist \
  /nix/store/q1p8g1zic9p4skzsqiph65w67isa07pd-python3.13-drf-standardized-errors-0.14.1 \
  /nix/store/yyhhwqcfkjqbgafy5z5f4r60c0hlbdy5-python3.13-drf-standardized-errors-0.14.1-dist \
  /nix/store/84ih8ww2sw3xa6l4kyn4sl79i08wm96s-python3.13-netbox-bgp-0.15.0 \
  /nix/store/ngr7n6a2arkbi284j6km7hc7a86k6sf5-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/sbvwa7mgmjzqidq5k189grdpz9yg9mm7-python3.13-netbox-documents-0.7.1 \
  /nix/store/pw5873si0yw4a22jy72xncvvcdp8dcn1-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/rgs948j5mfziwn75sw4bcg3y59lng716-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/5j9zxafkfi7inp9vrm810nw8pzb5xm0g-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/yh2fwyvybrdad08y7fqn1m8hwl5r7mxm-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/chbshn4nlb89q84kywlmvswg935hjris-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/nxgj6lhcyd1krfwfaaf4mghd6idprq96-python3.13-symbolic-10.2.1 \
  /nix/store/g4y5r5b9qfjvvqhw4pk2w032g06xnchv-python3.13-symbolic-10.2.1-dist \
  /nix/store/5r0kfz4368pfs3a0avwzd54078xgfl5x-python3.13-uwsgi-chunked-0.1.8 \
  /nix/store/pam39p1ndsbkfxji002gwn6160kbc28v-python3.13-uwsgi-chunked-0.1.8-dist \
  /nix/store/c18mg2p5jzlcql9yzc7xf66sp76vwryv-python3.12-tandoor-recipes-1.5.31
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-386013-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dxp0mb83kcgwxrq7n70bf7pmz2vdahn9-glitchtip-4.2.5 \
  /nix/store/93md6hmc8r96qvwybcaj7z5jz1xb9afp-netbox-4.1.7 \
  /nix/store/3rd4j8ns3xs1fikgsgqy585kiclgzm3b-paperless-ngx-2.14.7 \
  /nix/store/d7qpmbpin9h11w67gyafjz0kg4zm0pnd-python3.12-anonymizeip-1.0.0 \
  /nix/store/ywlips8q3hf7khan2pqpz0bhn49n6bd5-python3.12-anonymizeip-1.0.0-dist \
  /nix/store/4x72ck324wqw8hxl6gx6mpl3va6awqp2-python3.12-celery-batches-0.9 \
  /nix/store/11w8dvzxxkny6ny6jm3049i0jqmh6m36-python3.12-celery-batches-0.9-dist \
  /nix/store/wl0x4zw2yc0nq0yh3abw218w11cq9agx-python3.12-dj-rest-auth-7.0.1 \
  /nix/store/n0qivngnfcl61m79rsmj09jl96lc61hl-python3.12-dj-rest-auth-7.0.1-dist \
  /nix/store/lbvcbirr4wx3fa4la7y2x6fdbpb34gh5-python3.12-dj-stripe-2.9.0 \
  /nix/store/hpykvm3vad7i7i1hdavxbgw4qnma2as7-python3.12-dj-stripe-2.9.0-dist \
  /nix/store/5kzxf3rjxkgdigp3rm332gr3h5qgs5m8-python3.12-django-allauth-65.4.1 \
  /nix/store/63182qcq5vxknj3vx6p4iyj04vz2p7gn-python3.12-django-allauth-65.4.1-dist \
  /nix/store/wv732nl3i7b8n0dz9wrbwgnb0wsk6n6k-python3.12-django-organizations-2.5.0 \
  /nix/store/i6w5w89n19ci7ms2xncq6yrjpyhcwwch-python3.12-django-organizations-2.5.0-dist \
  /nix/store/p93k8ikm0xv5f6vjwz2h9fpvmj251sns-python3.12-django-rest-mfa-1.2.2 \
  /nix/store/y195pdyl1c7rxx3rk9n71s90l8xzyimd-python3.12-django-rest-mfa-1.2.2-dist \
  /nix/store/hld86vf84fckcnhy82x7lqvhqyz3idd4-python3.12-django-sql-utils-0.7.0 \
  /nix/store/r9ys81y8slf4f7dbpwcwbgcbavkbr7j0-python3.12-django-sql-utils-0.7.0-dist \
  /nix/store/n21gndsydmbzqwap2kcyisqgl0wv5z52-python3.12-drf-spectacular-0.28.0 \
  /nix/store/vvlyfj9mn8hrd7jka4dzjiqwzqwnd4av-python3.12-drf-spectacular-0.28.0-dist \
  /nix/store/ljb0r07flwrpc84cv5xzknli7d2q4n25-python3.12-drf-standardized-errors-0.14.1 \
  /nix/store/jifwa004sh41f73cqianrqssdjkbcfr1-python3.12-drf-standardized-errors-0.14.1-dist \
  /nix/store/z90plmwz94r6d0rmvr65pv903jcq0gdp-python3.12-netbox-bgp-0.15.0 \
  /nix/store/p1qxm30ymksig9jp7d5iyi02rjzfl5k0-python3.12-netbox-bgp-0.15.0-dist \
  /nix/store/am7gxri3y347vhgfpx24qns24lnk57sd-python3.12-netbox-documents-0.7.1 \
  /nix/store/fsd6lw55n958pgc80h0pcs3ac2r6clj9-python3.12-netbox-documents-0.7.1-dist \
  /nix/store/6a0qrl1d56jakds01gp7q8jh9h9dj4sg-python3.12-netbox-floorplan-plugin-0.6.0 \
  /nix/store/g30v5nkcan89x3ibgxni7xnpsn7bh9m0-python3.12-netbox-floorplan-plugin-0.6.0-dist \
  /nix/store/dd6q7hlp1fvhz25xlb5fnkl1gzghiprp-python3.12-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/wbp9j3bwg7zb24y73pffiah39nfdfp5s-python3.12-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/jgqj39vsfw4pj3yp8vs948bfa424chi2-python3.12-netbox-reorder-rack-1.1.3 \
  /nix/store/knyi1fhd3lmn3ny4bvd99f46adi33dyf-python3.12-netbox-reorder-rack-1.1.3-dist \
  /nix/store/nx7vi0c3b2r01walx5ba29zgf2il45ky-python3.12-symbolic-10.2.1 \
  /nix/store/jsh9dr3fm2bi54b3gcqc2zxp6plbc7gh-python3.12-symbolic-10.2.1-dist \
  /nix/store/hk7yqmkwbwkvlsmjn47by8ydzxakll2g-python3.12-uwsgi-chunked-0.1.8 \
  /nix/store/1gb3jl0vdbj2075x3yy0wh71342hwfqq-python3.12-uwsgi-chunked-0.1.8-dist \
  /nix/store/wa3mn6gmbld6v2d4y4rr0rg8hr170h9j-python3.13-anonymizeip-1.0.0 \
  /nix/store/w386i6k82dsjb8cj0q16x8rzbh029wwx-python3.13-anonymizeip-1.0.0-dist \
  /nix/store/by1n7kp8w55n4c6w7fhf7r5w2dx7b16f-python3.13-celery-batches-0.9 \
  /nix/store/ysymnb39xdjjbkwwn4l56zfad1m9kbgp-python3.13-celery-batches-0.9-dist \
  /nix/store/1r8srvbwr59n0pq8x9jbwhlsd48wh81y-python3.13-dj-rest-auth-7.0.1 \
  /nix/store/fjj3q0x3dgcvi2b4kwdl0v592w2bprxw-python3.13-dj-rest-auth-7.0.1-dist \
  /nix/store/34icc5m3nrxpw9vqakfsyf40cmhg4875-python3.13-dj-stripe-2.9.0 \
  /nix/store/z58a890885b3ra043415k29pknq8brfq-python3.13-dj-stripe-2.9.0-dist \
  /nix/store/zlbxqg7206cf9c7d9gmjni7is4c91lm5-python3.13-django-allauth-65.4.1 \
  /nix/store/wqy7qr691r2j2x623a9w3w2j2m9vazsc-python3.13-django-allauth-65.4.1-dist \
  /nix/store/83ddvxiz9022qim85v6vghdxxvlbiw5c-python3.13-django-organizations-2.5.0 \
  /nix/store/bxhsx5jxx130gvdvj12dr777w8v1wsvk-python3.13-django-organizations-2.5.0-dist \
  /nix/store/drbanyw61g09nzdzqrkdccm1r7caw1m1-python3.13-django-rest-mfa-1.2.2 \
  /nix/store/zaj3kryz7cw66x6jk3li1n966dxrng1n-python3.13-django-rest-mfa-1.2.2-dist \
  /nix/store/0mnkc4vdcrdwlpdnjbfbk4am8hk0vv39-python3.13-django-sql-utils-0.7.0 \
  /nix/store/snx9kwqwc1kf1ipsdff3v55lj74g2s71-python3.13-django-sql-utils-0.7.0-dist \
  /nix/store/zv9m4gbpfj9f73lyy1y5qidids9fi992-python3.13-drf-spectacular-0.28.0 \
  /nix/store/0pnyrl2gc1x729kh1kia35ksgdny57rf-python3.13-drf-spectacular-0.28.0-dist \
  /nix/store/yqk9fqb2mq7zr4k0fhh8knyxm7ji8hly-python3.13-drf-standardized-errors-0.14.1 \
  /nix/store/ps41f8q9iyj3232h1v0ai2amd27r0jxk-python3.13-drf-standardized-errors-0.14.1-dist \
  /nix/store/b1p0j3324isvqll1ccg7ixx15cv69svx-python3.13-netbox-bgp-0.15.0 \
  /nix/store/h1blz6c8jn65rx8277vb2rxslm00l311-python3.13-netbox-bgp-0.15.0-dist \
  /nix/store/bjacs8457pa5z22ybcfki1wrnvx26zg5-python3.13-netbox-documents-0.7.1 \
  /nix/store/csjyi9vxr854k420wawxisml7x350xpz-python3.13-netbox-documents-0.7.1-dist \
  /nix/store/c4r51h2djf1x1w4agj4xbx6z1bl11pzv-python3.13-netbox-plugin-prometheus-sd-1.1.1 \
  /nix/store/rlsz1nhch4xagjzw7x606c8bbj22w5p9-python3.13-netbox-plugin-prometheus-sd-1.1.1-dist \
  /nix/store/d6y1wx3mdi2wf4qydr68s6b0c57ac8sc-python3.13-netbox-reorder-rack-1.1.3 \
  /nix/store/8if215zwqg619x6pcxzalxnp0mszgjy9-python3.13-netbox-reorder-rack-1.1.3-dist \
  /nix/store/rnz2lxdn2wvhbzsisrnmjwsn3xd2vn65-python3.13-symbolic-10.2.1 \
  /nix/store/xjj3rs0b7kk917q7klf9b7k5z49z4dz2-python3.13-symbolic-10.2.1-dist \
  /nix/store/90695m15dx6yzql2swyvlyy9n27srzf9-python3.13-uwsgi-chunked-0.1.8 \
  /nix/store/87q7ay5yiv0hpmwq6xh8b57d9c27dg3h-python3.13-uwsgi-chunked-0.1.8-dist \
  /nix/store/0k8q59l3z59qzkrmn01jg2qbn3zvxacq-python3.12-tandoor-recipes-1.5.31
```
---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide.dist
- netbox_3_7
- netbox_4_0
- python312Packages.django-mailman3
- python312Packages.django-mailman3.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-mailman3
- python313Packages.django-mailman3.dist

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 89 packages built:

- authentik
- glitchtip
- mailman-web
- mailman-web.dist
- netbox (netbox_4_1)
- paperless-ngx
- peering-manager
- python312Packages.anonymizeip
- python312Packages.anonymizeip.dist
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.dj-stripe
- python312Packages.dj-stripe.dist
- python312Packages.django-allauth
- python312Packages.django-allauth.dist
- python312Packages.django-organizations
- python312Packages.django-organizations.dist
- python312Packages.django-rest-mfa
- python312Packages.django-rest-mfa.dist
- python312Packages.django-sql-utils
- python312Packages.django-sql-utils.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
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
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python312Packages.uwsgi-chunked
- python312Packages.uwsgi-chunked.dist
- python313Packages.anonymizeip
- python313Packages.anonymizeip.dist
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.dj-stripe
- python313Packages.dj-stripe.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-organizations
- python313Packages.django-organizations.dist
- python313Packages.django-rest-mfa
- python313Packages.django-rest-mfa.dist
- python313Packages.django-sql-utils
- python313Packages.django-sql-utils.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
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
- python313Packages.symbolic
- python313Packages.symbolic.dist
- python313Packages.uwsgi-chunked
- python313Packages.uwsgi-chunked.dist
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide.dist
- netbox_3_7
- netbox_4_0
- python312Packages.django-mailman3
- python312Packages.django-mailman3.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-mailman3
- python313Packages.django-mailman3.dist

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 89 packages built:

- authentik
- glitchtip
- mailman-web
- mailman-web.dist
- netbox (netbox_4_1)
- paperless-ngx
- peering-manager
- python312Packages.anonymizeip
- python312Packages.anonymizeip.dist
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.dj-stripe
- python312Packages.dj-stripe.dist
- python312Packages.django-allauth
- python312Packages.django-allauth.dist
- python312Packages.django-organizations
- python312Packages.django-organizations.dist
- python312Packages.django-rest-mfa
- python312Packages.django-rest-mfa.dist
- python312Packages.django-sql-utils
- python312Packages.django-sql-utils.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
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
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python312Packages.uwsgi-chunked
- python312Packages.uwsgi-chunked.dist
- python313Packages.anonymizeip
- python313Packages.anonymizeip.dist
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.dj-stripe
- python313Packages.dj-stripe.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-organizations
- python313Packages.django-organizations.dist
- python313Packages.django-rest-mfa
- python313Packages.django-rest-mfa.dist
- python313Packages.django-sql-utils
- python313Packages.django-sql-utils.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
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
- python313Packages.symbolic
- python313Packages.symbolic.dist
- python313Packages.uwsgi-chunked
- python313Packages.uwsgi-chunked.dist
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---
### `x86_64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide.dist
- netbox_3_7
- netbox_4_0
- python312Packages.froide
- python312Packages.froide.dist

  :x: 4 packages failed to build:

- glitchtip
- paperless-ngx
- python313Packages.celery-batches
- python313Packages.celery-batches.dist

  :white_check_mark: 66 packages built:

- netbox (netbox_4_1)
- python312Packages.anonymizeip
- python312Packages.anonymizeip.dist
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.dj-stripe
- python312Packages.dj-stripe.dist
- python312Packages.django-allauth
- python312Packages.django-allauth.dist
- python312Packages.django-organizations
- python312Packages.django-organizations.dist
- python312Packages.django-rest-mfa
- python312Packages.django-rest-mfa.dist
- python312Packages.django-sql-utils
- python312Packages.django-sql-utils.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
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
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python312Packages.uwsgi-chunked
- python312Packages.uwsgi-chunked.dist
- python313Packages.anonymizeip
- python313Packages.anonymizeip.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.dj-stripe
- python313Packages.dj-stripe.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-organizations
- python313Packages.django-organizations.dist
- python313Packages.django-rest-mfa
- python313Packages.django-rest-mfa.dist
- python313Packages.django-sql-utils
- python313Packages.django-sql-utils.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist
- python313Packages.uwsgi-chunked
- python313Packages.uwsgi-chunked.dist
- tandoor-recipes

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide.dist
- netbox_3_7
- netbox_4_0
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 70 packages built:

- glitchtip
- netbox (netbox_4_1)
- paperless-ngx
- python312Packages.anonymizeip
- python312Packages.anonymizeip.dist
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.dj-stripe
- python312Packages.dj-stripe.dist
- python312Packages.django-allauth
- python312Packages.django-allauth.dist
- python312Packages.django-organizations
- python312Packages.django-organizations.dist
- python312Packages.django-rest-mfa
- python312Packages.django-rest-mfa.dist
- python312Packages.django-sql-utils
- python312Packages.django-sql-utils.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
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
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python312Packages.uwsgi-chunked
- python312Packages.uwsgi-chunked.dist
- python313Packages.anonymizeip
- python313Packages.anonymizeip.dist
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.dj-stripe
- python313Packages.dj-stripe.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-organizations
- python313Packages.django-organizations.dist
- python313Packages.django-rest-mfa
- python313Packages.django-rest-mfa.dist
- python313Packages.django-sql-utils
- python313Packages.django-sql-utils.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist
- python313Packages.uwsgi-chunked
- python313Packages.uwsgi-chunked.dist
- tandoor-recipes
