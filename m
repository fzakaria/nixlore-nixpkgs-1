From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix build with emacs30
Date: Mon, 03 Mar 2025 20:45:58 +0000
Message-ID: <386738.c2695497271@nixpkgs.nixlore.dev>
In-Reply-To: <386738@nixpkgs.nixlore.dev>
References: <386738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386738#issuecomment-2695497271
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 386738`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13639797237

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-386738-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x80qdbx9p29nicp4dyihlfxxkbprzczn-aerc-0.20.1 \
  /nix/store/6w4p6pr2imbdbgxyznv1z9ghpji4yil5-afew-3.0.1 \
  /nix/store/qc3gs1v88n2gi03zmdzjr1vvc8xq9rgs-afew-3.0.1-dist \
  /nix/store/87396snj0ahfsh4rvb7zc36adxvqgwif-afew-3.0.1-doc \
  /nix/store/f44m79dpxvz3v0dv6vfip68ji7cccjvw-afew-3.0.1-man \
  /nix/store/q36dzsq32d04v9h430y3n78cigfg4j9c-alot-0.11 \
  /nix/store/jgqf56wl72i98h1mdllf9vgqpf2y2pyz-alot-0.11-dist \
  /nix/store/s7r1sp61akfcz4ck78ljpf70lfxsghxg-notmuch-0.3.1.1 \
  /nix/store/bhlsy6mffv4x1rxrpflawi30kpdk4k1m-notmuch-0.3.1.1-doc \
  /nix/store/w1ifnzg4l3jh0gldxknfbwsz3375lk14-i3status-rust-0.33.2 \
  /nix/store/kwvnrxy5f18viibi1dmbqp51hbgisa1m-lieer-1.6 \
  /nix/store/yr6zfvjrgh800pg98hf68ayk0m3i9367-lieer-1.6-dist \
  /nix/store/m3zqnhxssz5qb9hf8hwfcla57sp80qrr-muchsync-7 \
  /nix/store/0g012qaz4r5k40farmcajfwcxxhs6xcp-mujmap-0.2.0 \
  /nix/store/l1m7808l01y4y2h97jbddxiy5pls5agq-neomutt-20250113 \
  /nix/store/603dd7qkjr1a0r20a84c6050sjw13d29-notifymuch-0.1 \
  /nix/store/nar1px2l6wz0pnhmm1k50i5bhgabxj8m-notifymuch-0.1-dist \
  /nix/store/fn01iwiqdgmn9m1rdhjv6cirp8s1xgyk-notmuch-addrlookup-10 \
  /nix/store/jja0fbsc326g315564hyd3829rmcx5jh-notmuch-mailmover-0.6.0 \
  /nix/store/kmvdk8a7c7yr1i71z89nqd91d30i358s-notmuch-0.38.3 \
  /nix/store/n1a2bm78is8mdzyqzzk832czyhc36k4c-notmuch-0.38.3-bindingconfig \
  /nix/store/v9d9wvd8f5nhbzc7w3j1cfh6376bi5y7-notmuch-0.38.3-emacs \
  /nix/store/ani27ba2lz48ic362pb7kc2529fyw7dj-notmuch-0.38.3-info \
  /nix/store/kviy55k761cgg8vcb2vyx49zd2v23f7s-notmuch-0.38.3-man \
  /nix/store/83w1y6say2is1c6ilhvlwkihmhi2d3gj-notmuch-0.38.3-vim \
  /nix/store/g1lmg8237xyh3486zzs7figvqf36inpx-python3.12-notmuch-0.38.3 \
  /nix/store/f3m1wrk5d99qy94649914bk15q507pwb-python3.12-notmuch-0.38.3-dist \
  /nix/store/n4k440sf9qkz2za1dsby3dln8d5sxxnl-python3.12-notmuch2-0.38.3 \
  /nix/store/9i10blbsix2bg9x5lcp9ksx1y0dw23mp-python3.12-notmuch2-0.38.3-dist \
  /nix/store/s9x86gqaqwny4y5dsp3f28b676ghc5i7-python3.13-notmuch-0.38.3 \
  /nix/store/4ipyg7xkchba8aqqc53pk8yisc4gb0nq-python3.13-notmuch-0.38.3-dist \
  /nix/store/7dxc0hmmj26b5n6hyvx8s57jz6lhc3r8-python3.13-notmuch2-0.38.3 \
  /nix/store/zcjpcg7bmalqdvpw68c4kr5h8zgh6b7m-python3.13-notmuch2-0.38.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-386738-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1m06pwcsv3wbhxg5pgc0nam0bb7kgqcn-aerc-0.20.1 \
  /nix/store/1ky8y11217zyh808g6l0iwmq620n68ih-afew-3.0.1 \
  /nix/store/2vnm0pmlg1jj5m2x85rjwaz2kpq6nyay-afew-3.0.1-dist \
  /nix/store/35k4wm2w66adajyii0d2yckrlv85vcd5-afew-3.0.1-doc \
  /nix/store/lbhyh9q9cnbm8hkf1g1i08dmyh0jjhb7-afew-3.0.1-man \
  /nix/store/20hi305z2cv7n9r643f2f5myqnx6mzzw-alot-0.11 \
  /nix/store/5vgdacwx2vj4nd8mqgb1cps4p5gxh58g-alot-0.11-dist \
  /nix/store/a2ghzaryq241iqfwp0hadcj42z2z2pxc-notmuch-0.3.1.1 \
  /nix/store/ijajdfbsjza9gnpw97ibfrh12gd9xvys-notmuch-0.3.1.1-doc \
  /nix/store/yzjnhf3f8x0i6mf0598psk542z4nzndk-i3status-rust-0.33.2 \
  /nix/store/zcazp17pdhg57hwrg3qhamsrndpxl6r9-lieer-1.6 \
  /nix/store/4dyqxc4d6jn840nrsijmf18dzijr1j8f-lieer-1.6-dist \
  /nix/store/6r04f4a4xd5fyh2ysaqk5i56x5cfjz6y-muchsync-7 \
  /nix/store/p450rj729p3j76hdni4y7lv229m7d64b-mujmap-0.2.0 \
  /nix/store/ra8jwirkwmm6i2gv770vh1l0953i0izi-neomutt-20250113 \
  /nix/store/ml58dpcqnz5d4swb7gf3zsgqpd2mfqcq-notifymuch-0.1 \
  /nix/store/f5bjfmz9rxvl8ap0qmrqihxycn20cs08-notifymuch-0.1-dist \
  /nix/store/n7qq46122gfs4zzn3dca7r7r4860bnzb-notmuch-0.38.3 \
  /nix/store/x1d04ramdxd1zj8fxvpf9s82xrg0zcgx-notmuch-addrlookup-10 \
  /nix/store/br264kqwp1pr1s7c03mamx68xxnmrasl-notmuch-mailmover-0.6.0 \
  /nix/store/j9wm3pq22qj91r5syf9k05hl9md9ac7f-notmuch-0.38.3-bindingconfig \
  /nix/store/kld7yyvcwqyqlb0qslys6r81bbzk8s69-notmuch-0.38.3-emacs \
  /nix/store/7y8kiknqi9x9cc7wmchfnlinpsi4y70d-notmuch-0.38.3-info \
  /nix/store/rbcj0hzsd7fqkrxsida6rh7skf1jllgg-notmuch-0.38.3-man \
  /nix/store/qgp1nh7njvjpj7nkk9da9zn16f1r37f2-notmuch-0.38.3-vim \
  /nix/store/yvv928p5i5mp2k4xjsb948y300jdpbkp-python3.12-notmuch-0.38.3 \
  /nix/store/la2y59y2kxhc9p73xr695b2fmz1kmn3x-python3.12-notmuch-0.38.3-dist \
  /nix/store/wfg5wanfm73hkhyidzj92f2jg8f5np90-python3.12-notmuch2-0.38.3 \
  /nix/store/k6z6ddnhwrjny93xrj6a6kr4adjikp9d-python3.12-notmuch2-0.38.3-dist \
  /nix/store/zq75dm2q4vmkri57zihp6gvrm5a4i1sm-python3.13-notmuch-0.38.3 \
  /nix/store/qii0igy5z42n04rpcpck7vsna7hxqzp1-python3.13-notmuch-0.38.3-dist \
  /nix/store/4zgkc8ypxzlq385waa4s86vw3ipb0rav-python3.13-notmuch2-0.38.3 \
  /nix/store/q03lnx1dwmf26r6qrbkvsjadw9lyhnlh-python3.13-notmuch2-0.38.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-386738-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lif9r8qaqqjivzl3l7q8ix7nqk8qp85n-aerc-0.20.1 \
  /nix/store/a3smmfh9ivwjqz0vbnhx6xlax43xbqya-afew-3.0.1 \
  /nix/store/b4d2g018r6nn9iby619adczkvkrhzl9n-afew-3.0.1-dist \
  /nix/store/y435j98ph826xdqq692zk4n2npsl7wf2-afew-3.0.1-doc \
  /nix/store/zvqkdy28g6gd693mnalpqmbnngh12ywf-afew-3.0.1-man \
  /nix/store/i7h3023rf56kv4ib20wcmrciqa68smbf-notmuch-0.3.1.1 \
  /nix/store/4l8q3xhlsfzs43sljqmp14640zyn382v-notmuch-0.3.1.1-doc \
  /nix/store/w5pidaabi4yrckkaijfni1rybnwfi4n5-lieer-1.6 \
  /nix/store/r7gy80j5i5g8s0lyzcip7ir5l1yr01zs-lieer-1.6-dist \
  /nix/store/j703wld07v0j5ycjsppvjx1ymbjjkw2s-muchsync-7 \
  /nix/store/f57lmjcnrkxp3innr05x1i9vg1k987rf-mujmap-0.2.0 \
  /nix/store/2vqp0dsr3rbaq8zlsyl8k1wdim1w5anp-neomutt-20250113 \
  /nix/store/3ljvv7w73sh5xy0ibsy3hg7b5vcah8c2-notifymuch-0.1 \
  /nix/store/x4x35q74pjkprkaw6ypzwnv7nvmfg8ng-notifymuch-0.1-dist \
  /nix/store/kdb7ab7a94yyphlpch7byv158q3z8pr0-notmuch-addrlookup-10 \
  /nix/store/h5z8chib3qj0vv74fimbwv7qrsskfnqd-notmuch-mailmover-0.6.0 \
  /nix/store/w3yg4dw0m0rl293knkqxziwq3ws1pdnv-notmuch-0.38.3 \
  /nix/store/l86wygdr3zs17jy5lhzdf1fd712q3f6f-notmuch-0.38.3-bindingconfig \
  /nix/store/40k71yjm5l8cjm44dpiwkibkmnn90ycc-notmuch-0.38.3-emacs \
  /nix/store/s761yl2nk9z7y2nx2j1vvjwwps8vvamf-notmuch-0.38.3-info \
  /nix/store/g0rpijjgsp5n6l8famjliimsyicyx3pv-notmuch-0.38.3-man \
  /nix/store/8lzqaqz3j0lhcn0bkz5ddwxc6hiax63b-notmuch-0.38.3-vim \
  /nix/store/6h62h35nhcfjilp8fld9ihg6pyn647pa-python3.12-notmuch-0.38.3 \
  /nix/store/8sa175b8akn9qpnvpl14y29pcs5c0aj5-python3.12-notmuch-0.38.3-dist \
  /nix/store/b2dvfx9z2faci9xb06wrv39m28lipvh6-python3.12-notmuch2-0.38.3 \
  /nix/store/g6phb3y8bj5fy9ddgpcq23sj1ciq4pdc-python3.12-notmuch2-0.38.3-dist \
  /nix/store/c76xjncq449f85l8xvxphnnhfmkbyvg0-python3.13-notmuch-0.38.3 \
  /nix/store/v29arrn0rvn5nnxanpdjhcq21nf2d2va-python3.13-notmuch-0.38.3-dist \
  /nix/store/amvvwrsv42hl2hkwfdiwqd4klzsyd9wp-python3.13-notmuch2-0.38.3 \
  /nix/store/l56k88d3zrra2lm2y78riikrnsy4l33g-python3.13-notmuch2-0.38.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-386738-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a6zawnchmapdig1gsjnsh7zng665q2vr-aerc-0.20.1 \
  /nix/store/r0q4rnxscbaa17xixkzwrfb6hk6zhkkk-afew-3.0.1 \
  /nix/store/xbyc53yvvdpksf53w480w8fmw0h55p83-afew-3.0.1-dist \
  /nix/store/k2w6ls859xswnr6b929g0pd16xcf9y3w-afew-3.0.1-doc \
  /nix/store/vhy3ppzkz4mlbzxnmwvnjri63v7i6d34-afew-3.0.1-man \
  /nix/store/kx1fwk5wpkmgi7y9wp1clkvdq1j0pspj-notmuch-0.3.1.1 \
  /nix/store/g6gmvna55vvpg3w223qi4nnzl722w8l0-notmuch-0.3.1.1-doc \
  /nix/store/cs33h2ljc3bqmx8pggirr7yjgi7knkkq-lieer-1.6 \
  /nix/store/ch2x01ix281az0g16xx8dbnpbbdsygg4-lieer-1.6-dist \
  /nix/store/najdsvia2vjnw69rx2a73g9vkab6zvbd-muchsync-7 \
  /nix/store/czsd16px9ynk3ja0h8shzndmzsh76kfm-mujmap-0.2.0 \
  /nix/store/s4pffd53m4m7x1ziwwfdd48h7n0p5cxp-neomutt-20250113 \
  /nix/store/ca1vik67331lbacgjma23628xz92syfl-notifymuch-0.1 \
  /nix/store/4nq0ixdqk51xsiq3k1yslh228c28qwxy-notifymuch-0.1-dist \
  /nix/store/1639xp8819f1pr9wdwazla6v1vgfsdyx-notmuch-0.38.3 \
  /nix/store/asksxzwydmr4rrsmsv3p1d3ar2zfg09p-notmuch-addrlookup-10 \
  /nix/store/sqnfy4m4ri2i8jasgjlh56v84g5npzy9-notmuch-mailmover-0.6.0 \
  /nix/store/kzf6kz60psaby9b6cpyy36bvayhv494a-notmuch-0.38.3-bindingconfig \
  /nix/store/216pycgxb4qnhi7w3sssy6kfjxzlpfx6-notmuch-0.38.3-emacs \
  /nix/store/461gzq09v2aw21ixj3rfszv302h9i5ls-notmuch-0.38.3-info \
  /nix/store/ypcmzx5wdmisq6p2sy2rybxg6a21y7k7-notmuch-0.38.3-man \
  /nix/store/9ahllpsla0z5yfjks1qvxapbywfjm65r-notmuch-0.38.3-vim \
  /nix/store/mywhvchi33nm750vaxsszs222lvvv84p-python3.12-notmuch-0.38.3 \
  /nix/store/23y2l007ap7y35k8b0vpfsi7c0gga16a-python3.12-notmuch-0.38.3-dist \
  /nix/store/xrqs89m441m0snwzzyjnkbf304nzhmn0-python3.12-notmuch2-0.38.3 \
  /nix/store/67mmrqb02xm3qhrdnfmn1r4b8b8mz8l9-python3.12-notmuch2-0.38.3-dist \
  /nix/store/08fi9y7fwrfn6wgljcjssika6zr95f8f-python3.13-notmuch-0.38.3 \
  /nix/store/anrlqdp12p54rq0ng46d9ff001f9pwmp-python3.13-notmuch-0.38.3-dist \
  /nix/store/ziy5i1df090xipvqr22n32k5rdrjl7sb-python3.13-notmuch2-0.38.3 \
  /nix/store/wvpdd9gyrlxnim99245rf1g1531kx43l-python3.13-notmuch2-0.38.3-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- astroid

  :white_check_mark: 33 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- alot
- alot.dist
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- i3status-rust
- lieer
- lieer.dist
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- astroid

  :white_check_mark: 33 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- alot
- alot.dist
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- i3status-rust
- lieer
- lieer.dist
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist

---
### `x86_64-darwin`

  :white_check_mark: 30 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- lieer
- lieer.dist
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist

---
### `aarch64-darwin`

  :white_check_mark: 30 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- lieer
- lieer.dist
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
