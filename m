From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cdrtools, comical, freedv, freefilesync and 4 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:13:29 +0000
Message-ID: <601005.c7646114830@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005#issuecomment-7646114830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601005`
Commit: [`256e3d773b22da48da5c7abf2eaea4afa5f4b581`](https://github.com/NixOS/nixpkgs/commit/256e3d773b22da48da5c7abf2eaea4afa5f4b581) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/256e3d773b22da48da5c7abf2eaea4afa5f4b581..pull/601005/head))
Merge: [`4de8c73098a5ab470d4d05f784fe6b0f735567d6`](https://github.com/NixOS/nixpkgs/commit/4de8c73098a5ab470d4d05f784fe6b0f735567d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48872614113/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xfx99k4hglblhn4n59rlqnl49vzb8yq-field-monitor-51.0 \
  /nix/store/4fz28738a81bs246ijmn2wzcvf6k59wr-opencflite-635.21.8 \
  /nix/store/asimsc21hzzmjzjfqbn0h9lcaw5imxgp-krdc-26.12.0-devtools \
  /nix/store/fizfyk4div39kqs5kvwar5n2ny6cydz6-quickemu-4.9.10 \
  /nix/store/0hm17zdwryyigihhhfhr4c6d35j2y163-pix-3.4.14 \
  /nix/store/cb2jbq8d8ma3hnrvkdj063gh0xqja99j-nvc-1.23.1 \
  /nix/store/dwfnsgk4yl0r8ji7bbdjz7f49s4b0ym2-dvdstyler-3.3b4 \
  /nix/store/x63mdlygb3jb0pznyhab6ysp2i0drk6d-krdc-26.12.0-debug \
  /nix/store/gy5cs91vylxd8hxam4gf4nx8i6izicji-virt-manager-5.1.0 \
  /nix/store/7cma7hvdhlgvx38p8q1y3vmv4f9wz1ca-spice-glib-0.43-dev \
  /nix/store/47g9mam99fdifmkybw6z1bsw2snh8xik-dvd+rw-tools-7.1 \
  /nix/store/k0skgb95aq06kfap9xy3nll7q554i606-k3b-26.12.0-debug \
  /nix/store/k6nwmfy3kv1frkmr30q11rhdyxzhl88x-maloader-0-unstable-2018-05-02 \
  /nix/store/bzihc7b7grksnwch0p95ny6kfavvwy9h-vmctl-1.00 \
  /nix/store/ws7mz6gv4fp8s2jci9mzcs263n2sr5sk-spice-gtk-0.43-man \
  /nix/store/kvr6fbxlw9ag74p68rhdp6z7xiziwgfg-phodav-3.0-dev \
  /nix/store/7rbrrhjys33yds7jzs4h32gb31vymn60-spice-glib-0.43 \
  /nix/store/zwzzgmrfcb720g5cnkbknsm9plp7mpq3-spice-glib-0.43-man \
  /nix/store/xg9r7q1c4zrbky3n129szpbr4kj031x8-quickgui-1.2.10-pubcache \
  /nix/store/ypp3wqja6p9rraqk9p6556gvq50b12gy-krdc-26.12.0 \
  /nix/store/yymjnf0xqcwq25l2dddnd437ji5krrlf-appvm-0.6 \
  /nix/store/fx6iaysgi8rkv648bx9dmf2l24ybajix-spice-gtk-0.43 \
  /nix/store/bmng894a0g9gq17gz20xm0862byja5cp-gnome-connections-51.0 \
  /nix/store/d6dlvj912l8f0rzx551vlgkc63p95c6n-freefilesync-14.13 \
  /nix/store/w6r7jgri8xzg1gdsjqk1mv2znl5pghal-brasero-3.12.4 \
  /nix/store/j5c13fpgyn2pxhqji2n75xbw8552qap5-quickgui-1.2.10 \
  /nix/store/cgg182rfvvwnxfklw9mz2i5v784jny43-gnome-boxes-50.0 \
  /nix/store/dl7i23zc3a4si7nzihfqg380h5dmcjlw-phodav-3.0-lib \
  /nix/store/bkdrd2in70alwj74y48ifgkjlnj1gcbv-dvd-slideshow-0.8.4-2 \
  /nix/store/2phrrpp8v6hwclp6vf0ang8lfl6pmvvq-phodav-3.0 \
  /nix/store/wb5pdsic9c2fai5z9v79dnqlhzakndxx-k3b-26.12.0 \
  /nix/store/9g74bn3xgnhiz28vz2da5k1qja2cb2sd-comical-0.8 \
  /nix/store/wm1criczmqlgyqkrv4rv277ik8chh272-virt-viewer-11.0 \
  /nix/store/w3mz0aaai8fq16prnxvccab02jjz8ml1-terraform-provider-libvirt-0.8.3 \
  /nix/store/01jqkm0sfm90m6gzq01z3igb6an3vcbl-k3b-26.12.0-dev \
  /nix/store/p9gw3smwkd32inxczkgwnmzgg8k1qqyz-sound-juicer-3.40.0 \
  /nix/store/5lnf175d8kl1nr9pk6y8di0qbxm25dyv-remmina-1.4.44 \
  /nix/store/v84lz6rpihk9d4jqd4vynwam6dllmi4g-quickgui-1.2.10-debug \
  /nix/store/7k52zyv3p55bmz5y9ihs7g5a3nr0cfng-k3b-26.12.0-devtools \
  /nix/store/3q1ddz1bsg1vs242i26wp98qn2srmc8g-spice-gtk-0.43-dev \
  /nix/store/fhlcsizb0kkk4sk7c7h9wpw8l27sksc7-krdc-26.12.0-dev \
  /nix/store/zf50yvd5my8d9yd6afik64ap9019a993-freedv-2.4.1 \
  /nix/store/nxsmhxvxk65varxv94bk5qbarl1hidsh-xmlcopyeditor-1.3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgcszv9n6d924i4cd2dn2663h3r1mwx0-vmctl-1.00 \
  /nix/store/wdgfzpwswk3b3wpdzb9nxrbwbbaqhrl4-virt-viewer-11.0 \
  /nix/store/k7ywc7q01p7ind7b91qgwppj50q7llgd-sound-juicer-3.40.0 \
  /nix/store/5vkjayyn3s70lrvj9j2qqgb1crv3b5c5-quickemu-4.9.10 \
  /nix/store/9df4c1qzqfp6gh843sy7q8gpxi1fgv8x-phodav-3.0-lib \
  /nix/store/40pnklzp158axgdwy9yi9k1n9ds8pz9x-k3b-26.12.0-debug \
  /nix/store/bpxr47r276g3qzs0gyxgxqsl87ijf6fv-dvd-slideshow-0.8.4-2 \
  /nix/store/zxk2ai33gy85mqyxlhvqai6i37jm78df-pix-3.4.14 \
  /nix/store/3f224kbfnxbfzf091yxlzpnd8v8bs7vh-terraform-provider-libvirt-0.8.3 \
  /nix/store/8675529lrxcgfamg89d3p4isrmd2si8j-spice-gtk-0.43-man \
  /nix/store/arh8i76vnqqlw0q85hqh6wfnnn3w4dyz-virt-manager-5.1.0 \
  /nix/store/4ir1fr79gn5hcwrniigl7y3jbn8pr9qb-krdc-26.12.0-debug \
  /nix/store/r2g898ipvm04p2avmnbh2jfnnclyc1cy-comical-0.8 \
  /nix/store/11kcws02bjhy68i6n2l90rnnmc4ac94v-phodav-3.0-dev \
  /nix/store/blm33l9zk5n05anifixjmlscvd6wapav-k3b-26.12.0-dev \
  /nix/store/svbqn25rfxk4wmglwaa2drvj2i3w1xva-spice-glib-0.43-dev \
  /nix/store/2ccv8pbcbisr4hs1jmclhrcganhlmn7w-freedv-2.4.1 \
  /nix/store/x51dy367d9d79d2iyb83s93jy8q0pw76-spice-gtk-0.43 \
  /nix/store/8rnnzgn0977q4ids3my3rl308q248amq-krdc-26.12.0 \
  /nix/store/jmwz0s63dxhdq937qic0ds090368pdzv-spice-glib-0.43-man \
  /nix/store/q6vwki4kx4qv783k1rxy3ablac7v8fgx-krdc-26.12.0-devtools \
  /nix/store/h6m4n4f3zxw7s82ww6dqv4gq26mxap71-krdc-26.12.0-dev \
  /nix/store/zaq24ymd6nhy9jgyiha1dyc97b623wbq-gnome-connections-51.0 \
  /nix/store/r7pnxh71bg19b606qq036192g64x45nz-brasero-3.12.4 \
  /nix/store/xh96d1mla522addng87fxi3qzhs9asbl-k3b-26.12.0 \
  /nix/store/avwhhjj9bifxrbw8sxiaxyfkik0n1l6p-k3b-26.12.0-devtools \
  /nix/store/a4qdvliy5s2csi0xm5wawl56z7kxi1vc-dvd+rw-tools-7.1 \
  /nix/store/r8l0pg2nl3ymr669w4zvgzy4vr8y6f25-dvdstyler-3.3b4 \
  /nix/store/h9fnwpvx0xqi4xxv4sdishxlns0fgaab-nvc-1.23.1 \
  /nix/store/jxycxp6aji833zyy2k6r39r0n77kv142-freefilesync-14.13 \
  /nix/store/7ily8qjkh7jic0ykbzaarlw6pifhvayc-field-monitor-51.0 \
  /nix/store/29nwg6aw9bmkc1ckagsq5aa7smi4a0wp-spice-glib-0.43 \
  /nix/store/fys2l6p647xxxa5lzzx61mdnv6qqbd7d-remmina-1.4.44 \
  /nix/store/w6kwqa075m221dvljfhndb6ffmfmmfiv-gnome-boxes-50.0 \
  /nix/store/wcvr9m24b93bfw82ajbhr991zfxhi6y0-appvm-0.6 \
  /nix/store/i16zgrjfgngvgarq5ark7x0bva568nhi-phodav-3.0 \
  /nix/store/byiq1wfybgqhia3la6k6q4yfghsiz1gj-xmlcopyeditor-1.3.1.0 \
  /nix/store/8b28p3vkzs7xx1rdgqzilifhpfp74agl-spice-gtk-0.43-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7yqf7ppnmw0b1l8fqgznbjr55bj61pr-spice-gtk-0.43-man \
  /nix/store/ggy3h9gjh4xhzkqi06i93p4h6pzh8wyh-remmina-1.4.44 \
  /nix/store/52c00lbnyz6d8pl5n836wcwnj7v94vnk-comical-0.8 \
  /nix/store/n6w5dlry7ip1blzzv9fwyh2h307z9jmq-xmlcopyeditor-1.3.1.0 \
  /nix/store/jrinbw1knmkgksvgpmq6m4q38qmbfk7k-quickemu-4.9.10 \
  /nix/store/s9q4szvk2a57hi87x424vk52yci1r5ds-spice-glib-0.43 \
  /nix/store/9x1kjrms9q1irsfp2vhqbqq6f33mpdbm-phodav-3.0-lib \
  /nix/store/mrc296bil7dyfp7m66ri5z2gp5320nky-spice-glib-0.43-man \
  /nix/store/cpqxz0g9x8h00gmq2bsw334d5g4lbxcg-virt-viewer-11.0 \
  /nix/store/b01c5ihjf0jh0iivxhvkf6c6276r57ad-dvd+rw-tools-7.1 \
  /nix/store/28q5bfgzd37vk8gx6pxv02q17xgfgvqs-nvc-1.23.1 \
  /nix/store/p2v0gc0mhayl9xxrbbjwsf195a160b41-freedv-2.4.1 \
  /nix/store/8jqqg2j37pfj20w1z8mzgqihxzp41lsc-spice-gtk-0.43-dev \
  /nix/store/kdanh02cn0j4r43wn865qq4hqw511wm5-phodav-3.0 \
  /nix/store/0mw5s3m84v56hny1jim63my21hza0zzm-spice-glib-0.43-dev \
  /nix/store/03dh8xd120s807lrki6jg4v6dibyz3pg-terraform-provider-libvirt-0.8.3 \
  /nix/store/j0j3jxz08addnj92xzi5xbhcbn4g2pcm-phodav-3.0-dev \
  /nix/store/r8m7mkkwn5bxhhlbls3nx0mv8x640wpk-virt-manager-5.1.0 \
  /nix/store/m4b12vyzqbhqkpazs56ymn66wyllc17m-appvm-0.6 \
  /nix/store/jmy5d32jxz0pld5qkzaz8dp7s528ahr3-spice-gtk-0.43
```
---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- appvm
- brasero
- dvdplusrwtools
- dvd-slideshow
- comical
- freedv
- freefilesync
- gnome-boxes
- field-monitor
- gnome-connections
- dvdstyler
- maloader
- nvc
- opencflite
- phodav
- pix
- kdePackages.k3b
- quickemu
- remmina
- sound-juicer
- spice-glib
- spice-gtk
- kdePackages.krdc
- terraform-providers.dmacvicar_libvirt
- virt-manager
- vmctl
- xmlcopyeditor
- virt-viewer
- quickgui

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- appvm
- brasero
- dvd-slideshow
- dvdplusrwtools
- dvdstyler
- freedv
- freefilesync
- gnome-boxes
- gnome-connections
- comical
- kdePackages.k3b
- nvc
- phodav
- field-monitor
- kdePackages.krdc
- pix
- sound-juicer
- spice-glib
- spice-gtk
- terraform-providers.dmacvicar_libvirt
- virt-manager
- virt-viewer
- vmctl
- xmlcopyeditor
- remmina
- quickemu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- appvm
- comical
- dvdplusrwtools
- freedv
- nvc
- phodav
- quickemu
- remmina
- spice-glib
- spice-gtk
- terraform-providers.dmacvicar_libvirt
- virt-manager
- virt-viewer
- xmlcopyeditor
