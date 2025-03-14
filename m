From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.publicsuffixlist: 1.0.2.20250312 -> 1.0.2.20250314
Date: Fri, 14 Mar 2025 19:01:40 +0000
Message-ID: <389894.c2725523708@nixpkgs.nixlore.dev>
In-Reply-To: <389894@nixpkgs.nixlore.dev>
References: <389894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389894#issuecomment-2725523708
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389894`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13863401695

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389894-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hx02s019sdm3cwbml4rhqdkwzxyflj1q-python3.12-parsedmarc-8.18.1 \
  /nix/store/9zfk08z5lc740l1bzskfqxjy0xifrnla-python3.12-parsedmarc-8.18.1-dist \
  /nix/store/jgvzk7z6j5w3jibw6mrwswh06r7hys78-pretalx-2024.3.1 \
  /nix/store/cni6rl3gb9qhvdg0wpy3qhx5ina97shb-pretalx-2024.3.1-dist \
  /nix/store/25cjnaw845vv446y1j1yizxpcsgdk750-pretalx-2024.3.1-static \
  /nix/store/7d79zyrz623h0c5lgs0wdfgmckl3cb2w-python3.12-checkdmarc-5.8.1 \
  /nix/store/jaiqvcl6wb80wb7pd7gr05qcgnlqhz0x-python3.12-checkdmarc-5.8.1-dist \
  /nix/store/fv4xlc74sncbj7xfx4j7hr1rrw8ly213-python3.12-publicsuffixlist-1.0.2.20250314 \
  /nix/store/y10i3dn1d1wk3pr0w3dkgc5c0xy3sg9n-python3.12-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/axbnfk8q0q995xr0kvnwyhfippkmqpj9-python3.13-checkdmarc-5.8.1 \
  /nix/store/81xjbhayaibhw2sjqprzzyyj4rhlngv9-python3.13-checkdmarc-5.8.1-dist \
  /nix/store/slv9yq96w1qfch3dv99n26jlglfkakv3-python3.13-publicsuffixlist-1.0.2.20250314 \
  /nix/store/wz997vbfmkl22l32h5d39jpygw4i3v40-python3.13-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/y82zckv6lcq7jrzvsc61knfy66gaqmcs-trustymail-1.1.0 \
  /nix/store/ynxfklswxjb7dqndpx8ivccmcqg958l1-trustymail-1.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389894-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pqiqimc7w7xw0m3kaqm9v5fdzagn598g-python3.12-parsedmarc-8.18.1 \
  /nix/store/0fzxvfz08hii8lk4lw52m51r0mlg0s04-python3.12-parsedmarc-8.18.1-dist \
  /nix/store/8afphyhi4aq2y0003nzb00w3b5c6qg7h-pretalx-2024.3.1 \
  /nix/store/brc22y3xcy33m9m24x33gnfqfbbsfg1a-pretalx-2024.3.1-dist \
  /nix/store/zxjakw127f3qsmiw4m996kz2j8pcfw9n-pretalx-2024.3.1-static \
  /nix/store/fdszzklmbpw4w5cvidhnk7rn61w7rg66-python3.12-checkdmarc-5.8.1 \
  /nix/store/i3rmf0ysrddzkmvhmzmnziggj7a3ny62-python3.12-checkdmarc-5.8.1-dist \
  /nix/store/2y24xvwwgjxwrla5bk77nvwgjfr7ybv7-python3.12-publicsuffixlist-1.0.2.20250314 \
  /nix/store/926sjlpmfik0gaq4r8434qb8ym7k0145-python3.12-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/zriq4j1as28pa7mwx9kvklq42533zkzc-python3.13-checkdmarc-5.8.1 \
  /nix/store/cpka48rb3c0z498mlk0w13pkh5p776rz-python3.13-checkdmarc-5.8.1-dist \
  /nix/store/5536ynfpgsqx6bp3rkjqrwb9sng97m3m-python3.13-publicsuffixlist-1.0.2.20250314 \
  /nix/store/m2nk8dp2m4w5yc87pkim8qgidlv28gsh-python3.13-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/ws0p2zm2lf8xd0q187jazwaiq25lkvfn-trustymail-1.1.0 \
  /nix/store/y1fhmk5rr23hlmxhhfvj3psvwdi8n0vg-trustymail-1.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389894-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g90vfrmmxnd39zld8vjbq51gh9llgbfm-python3.12-checkdmarc-5.8.1 \
  /nix/store/3mrzivkp2g3797znf9d5v0sqg7in7pc9-python3.12-checkdmarc-5.8.1-dist \
  /nix/store/38i8qdngjdi85vyz63dfg8vqb6qwqqnd-python3.12-publicsuffixlist-1.0.2.20250314 \
  /nix/store/27pa8b9rp32hm15547lnarmdyyaajxyy-python3.12-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/vl6x08knx0vykpy67wsf227gxgw1al3d-python3.13-checkdmarc-5.8.1 \
  /nix/store/bb9nkmcp5kll14c5q1lvbhapbfjwip0y-python3.13-checkdmarc-5.8.1-dist \
  /nix/store/nsz1vfsd5rmvn4016dgsb76m3y3viv50-python3.13-publicsuffixlist-1.0.2.20250314 \
  /nix/store/5wa9acsdvgr6jixavbfka936nqmkbjr7-python3.13-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/frk6xpdqj03lwi324f4a3f4j30fgd1zx-trustymail-1.1.0 \
  /nix/store/9gja2w56dcjlgvc3mmkjrm9bjww1ypjh-trustymail-1.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389894-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1fvxw5vyjf4sc01v2xd6qsgphxzzigry-python3.12-parsedmarc-8.18.1 \
  /nix/store/1m7bnq75x1qj1yxqc0ii9cmbg8a8zjyd-python3.12-parsedmarc-8.18.1-dist \
  /nix/store/a6m21gbg4ls2l9zx8dm5bvkymjxgr9hz-python3.12-checkdmarc-5.8.1 \
  /nix/store/3118yrklb4a29b0axfjjzqcf31di8zl7-python3.12-checkdmarc-5.8.1-dist \
  /nix/store/3lp7bw9la9wwngzrg2fa6jqrbwlcmzp0-python3.12-publicsuffixlist-1.0.2.20250314 \
  /nix/store/yahgh2ff35209qs0j8fvfhfc3wdsrgd1-python3.12-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/61rk0883yfy42n7bf1b386asg05jj74z-python3.13-checkdmarc-5.8.1 \
  /nix/store/slv5355b2fkbkzq0mmqy1p132pfq4ybs-python3.13-checkdmarc-5.8.1-dist \
  /nix/store/8c11j399250c31rvnvz7bmq00yfmk0k8-python3.13-publicsuffixlist-1.0.2.20250314 \
  /nix/store/zs6jvzy80rq5ys6vcn7gqf65vixvfpgg-python3.13-publicsuffixlist-1.0.2.20250314-dist \
  /nix/store/bj2mr4ip7ard01bn6gj352igp4w0nw15-trustymail-1.1.0 \
  /nix/store/035i3ccahxbrkvblls316k0ilf55f9m0-trustymail-1.1.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.parsedmarc
- python312Packages.parsedmarc.dist
- python313Packages.parsedmarc
- python313Packages.parsedmarc.dist

  :white_check_mark: 15 packages built:

- parsedmarc
- parsedmarc.dist
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.checkdmarc
- python312Packages.checkdmarc.dist
- python312Packages.publicsuffixlist
- python312Packages.publicsuffixlist.dist
- python313Packages.checkdmarc
- python313Packages.checkdmarc.dist
- python313Packages.publicsuffixlist
- python313Packages.publicsuffixlist.dist
- trustymail
- trustymail.dist

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.parsedmarc
- python312Packages.parsedmarc.dist
- python313Packages.parsedmarc
- python313Packages.parsedmarc.dist

  :white_check_mark: 15 packages built:

- parsedmarc
- parsedmarc.dist
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.checkdmarc
- python312Packages.checkdmarc.dist
- python312Packages.publicsuffixlist
- python312Packages.publicsuffixlist.dist
- python313Packages.checkdmarc
- python313Packages.checkdmarc.dist
- python313Packages.publicsuffixlist
- python313Packages.publicsuffixlist.dist
- trustymail
- trustymail.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.parsedmarc
- python312Packages.parsedmarc.dist
- python313Packages.parsedmarc
- python313Packages.parsedmarc.dist

  :x: 2 packages failed to build:

- parsedmarc
- parsedmarc.dist

  :white_check_mark: 10 packages built:

- python312Packages.checkdmarc
- python312Packages.checkdmarc.dist
- python312Packages.publicsuffixlist
- python312Packages.publicsuffixlist.dist
- python313Packages.checkdmarc
- python313Packages.checkdmarc.dist
- python313Packages.publicsuffixlist
- python313Packages.publicsuffixlist.dist
- trustymail
- trustymail.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.parsedmarc
- python312Packages.parsedmarc.dist
- python313Packages.parsedmarc
- python313Packages.parsedmarc.dist

  :white_check_mark: 12 packages built:

- parsedmarc
- parsedmarc.dist
- python312Packages.checkdmarc
- python312Packages.checkdmarc.dist
- python312Packages.publicsuffixlist
- python312Packages.publicsuffixlist.dist
- python313Packages.checkdmarc
- python313Packages.checkdmarc.dist
- python313Packages.publicsuffixlist
- python313Packages.publicsuffixlist.dist
- trustymail
- trustymail.dist
