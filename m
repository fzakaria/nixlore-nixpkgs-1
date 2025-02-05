From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fontmake: 3.9.0 -> 3.10.0
Date: Wed, 05 Feb 2025 00:09:11 +0000
Message-ID: <378123.c2635409192@nixpkgs.nixlore.dev>
In-Reply-To: <378123@nixpkgs.nixlore.dev>
References: <378123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378123#issuecomment-2635409192
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378123`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13147135628

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378123-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cdw5zyln5wbkgx56wvjlf8q0pb0kqlpx-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/54dmqr07wmbw4h6fvwpgdpj8q0mr4slb-python3.12-fontmake-3.10.0 \
  /nix/store/9v0cf3w49vidaf9585s538r8nngzvywp-python3.12-fontmake-3.10.0-dist \
  /nix/store/j4pjl8imz78i99myv19lphbib50aj3ia-python3.12-gftools-0.9.77 \
  /nix/store/h1zx7sq087rsdyjacmp93qybdh66aqjz-python3.12-gftools-0.9.77-dist \
  /nix/store/npwha9468y4hbwliq054ay44x99k79pc-python3.12-notobuilder-0-unstable-2024-09-25 \
  /nix/store/8varm67fwklswkr1vnmbl0afqbh4a37c-python3.12-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/jqv41bh0ym8nbb5av86a10x33hgaxjid-python3.13-fontmake-3.10.0 \
  /nix/store/758ijp04fgsbf9a3x5bhhyycgpcg9fka-python3.13-fontmake-3.10.0-dist \
  /nix/store/fk602fdq37lldfralcpxvjqqvafl9wkm-python3.13-gftools-0.9.77 \
  /nix/store/ryyb4z0w7q0mx1sicrygxaz29823jbhb-python3.13-gftools-0.9.77-dist \
  /nix/store/32mxnvqiwwk7lq0lchs9hpzzqsvikyix-python3.13-notobuilder-0-unstable-2024-09-25 \
  /nix/store/kbgrk0n8qdmp78z0fshmv460ah8hv3hx-python3.13-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/b42wfvvp2crr45nfans98r98gyrlh1y1-chilanka-1.7 \
  /nix/store/sq86zm6fddvygm9rrbpiz1888m6g2jl6-smc-manjari-2.200
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378123-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6ag7m869asp69a39fn1fc8hbpawm845x-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/ni8szllpr3y9sx5y2wmpr1j73kjfq2wl-python3.12-fontmake-3.10.0 \
  /nix/store/pz22iyw10ahdh1cgg4rp7gwms4b8gzgf-python3.12-fontmake-3.10.0-dist \
  /nix/store/wn9jf6gaw62r0c68mllg8qs0v5i1kbnf-python3.12-gftools-0.9.77 \
  /nix/store/ijl49x8sf65xky382m7k6yiazps4vm7k-python3.12-gftools-0.9.77-dist \
  /nix/store/7qbvafrf6snng5zaqz1h9hka7mvxajj0-python3.12-notobuilder-0-unstable-2024-09-25 \
  /nix/store/wrv1mayc09q9zdnn66pq0vdkb895qs40-python3.12-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/kwdffgxz9m7csiihp6aza2fg72svyn02-python3.13-fontmake-3.10.0 \
  /nix/store/r22714gly5srba7w2h1v09g993in6wws-python3.13-fontmake-3.10.0-dist \
  /nix/store/mql5s1lvn8jxxacimrwcr09vz67wffbz-python3.13-gftools-0.9.77 \
  /nix/store/dfzn47clmlfxsvkj6d33w8l3p75kn7nv-python3.13-gftools-0.9.77-dist \
  /nix/store/yqylhx6ixpl6hccxs81a1caphx9h3gyv-python3.13-notobuilder-0-unstable-2024-09-25 \
  /nix/store/r4lc8jk99rc95dckdam9pz90g13vsizn-python3.13-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/ww2d081p7jil39f7x8gyvg0kdi5kvx1r-chilanka-1.7 \
  /nix/store/13509xrgsd1knif1pg7v8bkpi6s8zizi-smc-manjari-2.200
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378123-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kc753i830bkqm9cswl0rrkpxlgi9ry57-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/ajjdzig4gdf72svm0ydxqf6bj2xgk1ij-python3.12-fontmake-3.10.0 \
  /nix/store/gjah4y9l6l51512xqp40mc241hq1vas4-python3.12-fontmake-3.10.0-dist \
  /nix/store/zfxk07fy0b9bqwxsp0kafh15gv89q560-python3.12-gftools-0.9.77 \
  /nix/store/41w7hgxqfshwgh1jcxjpr5xvl1x1ssr9-python3.12-gftools-0.9.77-dist \
  /nix/store/d2p873fkkygb6g3cb7w0wrkiizjcp3dg-python3.12-notobuilder-0-unstable-2024-09-25 \
  /nix/store/s78g9gpgj0c9rqg7yxmah7dfi1fn3kp7-python3.12-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/6k9j4vcfz97nqd9qs8wqhvlqsqh5can9-python3.13-fontmake-3.10.0 \
  /nix/store/liigpbkjdfg80sf6ci3qrl5dz0f32hnr-python3.13-fontmake-3.10.0-dist \
  /nix/store/5c5ag4q1ldgqyzjc5lpz7s7nczb4mi10-python3.13-gftools-0.9.77 \
  /nix/store/l2fmnig7vf5kf6n9jrj57ggbs9hippnl-python3.13-gftools-0.9.77-dist \
  /nix/store/h120qwmmiidxxgfcvlkckj5fz45fqbva-python3.13-notobuilder-0-unstable-2024-09-25 \
  /nix/store/y7ycyqfxwax3pfp5zwhfc2kz5yq32wvz-python3.13-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/j80rff7dcm3p9nwbqrrw7lzbcdsq64in-chilanka-1.7 \
  /nix/store/cmggr642w9rnpl0lna1s1hzz09vw5ypz-smc-manjari-2.200
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378123-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a914kd7ian4gp3v67fd4bqxqkbwkam78-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/1pqq2d6dbdzy0fbmhqa55blmwfbfbmwz-python3.12-fontmake-3.10.0 \
  /nix/store/k0qkz9n724i7ixxzxa243fsr78inychw-python3.12-fontmake-3.10.0-dist \
  /nix/store/zxm82fyfrk3vq7b52dkhbw8sq2nw932m-python3.12-gftools-0.9.77 \
  /nix/store/jgfky7yg9k4ff66jn5cyjx61k1ffjmad-python3.12-gftools-0.9.77-dist \
  /nix/store/7z76122x7ygbz19bkir1pjfnsn6mwaa0-python3.12-notobuilder-0-unstable-2024-09-25 \
  /nix/store/fwkxkrw9mlkhrxnib1shsdna7gc27lvl-python3.12-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/xmcsrj66c2zlxigimg7nyzb17id8zp5l-python3.13-fontmake-3.10.0 \
  /nix/store/20zj0lq5p8vm8hcw5n4gf4nw92j2ik4f-python3.13-fontmake-3.10.0-dist \
  /nix/store/6kxybrxwxy6gris28mbzj9gzgdaqjqd4-python3.13-gftools-0.9.77 \
  /nix/store/bb2kkivw28h1c97v2m5cm59xm1gkzjzq-python3.13-gftools-0.9.77-dist \
  /nix/store/kmv1swnklvz8vr19k5b9zlykv0sfg7wy-python3.13-notobuilder-0-unstable-2024-09-25 \
  /nix/store/aq5i55sav900bs99zwjpaj3ca25lsnr9-python3.13-notobuilder-0-unstable-2024-09-25-dist \
  /nix/store/i5vr689phisn1m41bc1gjhyp4pp7i1bm-chilanka-1.7 \
  /nix/store/98x53z89v1v43v4k0a1kra2cs1vabs08-smc-manjari-2.200
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- fira-math
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- fira-math
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari

---
### `x86_64-darwin`

  :white_check_mark: 15 packages built:

- fira-math
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari

---
### `aarch64-darwin`

  :white_check_mark: 15 packages built:

- fira-math
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari
