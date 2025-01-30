From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Thu, 30 Jan 2025 14:48:43 +0000
Message-ID: <377938.c2624703956@nixpkgs.nixlore.dev>
In-Reply-To: <377938@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#issuecomment-2624703956
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377938`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13053986194

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377938-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cyqs8czx1avlmb78w6v1s1f07bjlizir-pgddl-0.29 \
  /nix/store/i8yd7m4w774w0akxpkbx8xfwllrywqyy-pgddl-0.29 \
  /nix/store/0fz7k33ra82irwwlcwriwqh1b1dg8wms-pgddl-0.29 \
  /nix/store/km35b25wwigly0pq70z4zk4ns2h9k5xl-pgddl-0.29 \
  /nix/store/ccavhl9aazzrvc5wli8cm7c5i6zpg7sm-pgddl-0.29 \
  /nix/store/kh1my2qxf17cp19c119d1jkhm8zn1apa-pgddl-0.29 \
  /nix/store/pm9vnn251swm0lwsaw5528p51ngaia1k-pgddl-0.29 \
  /nix/store/9nl9sjr42kkwgmxyn13mnm72ydjh1zg4-pgddl-0.29 \
  /nix/store/z75ls019b33x3q7fca9dcalrmcrhz1d5-pgddl-0.29 \
  /nix/store/3s8z0yg4vl4c2scfzvwzndxdpjw0ddng-pgddl-0.29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377938-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/scv45p3nyp44yb34x1d5nvbvq4a333mg-pgddl-0.29 \
  /nix/store/zrrgdwzb31q173gkly4a567q8lhqlhk6-pgddl-0.29 \
  /nix/store/jd23i0rhskiizkrsbaadpzrwgvj5x0yi-pgddl-0.29 \
  /nix/store/8q4p8zqh1d48r2x7gsry8iz8kxi9zay4-pgddl-0.29 \
  /nix/store/125p9n6nm66qmhk88cyi7gv3pqv71wwq-pgddl-0.29 \
  /nix/store/jam36sdls243z818lqma71fwzrwpwxza-pgddl-0.29 \
  /nix/store/1a3jgn9wv11lhl6xhv5ss5v8ssq8xakm-pgddl-0.29 \
  /nix/store/9fjyzasygvl6a7kfdl5hvryqs38msh0i-pgddl-0.29 \
  /nix/store/sygvybxg8pxvd3jzj0p4j2vc2prmwp6j-pgddl-0.29 \
  /nix/store/vcj80msh6w36vsmcigvzz7mfjlk3pif8-pgddl-0.29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377938-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ijf3619a483s73f59ziv8lpfqyzkikxf-pgddl-0.29 \
  /nix/store/kr2k4n4w5kzxvmfflm7ka6dwgczd2gsy-pgddl-0.29 \
  /nix/store/3jw04z0yphgfycdx977x6kldbpzn0i9v-pgddl-0.29 \
  /nix/store/mpm8jcq4fm592pjwsrv54y3kdfliimn2-pgddl-0.29 \
  /nix/store/d3jk2x2vr8pzhpm1j0h5wlbc570rf2rk-pgddl-0.29 \
  /nix/store/6w4cl6iwkh69da8712lwj4ixq5ml4ygq-pgddl-0.29 \
  /nix/store/h7pcdixy9bmj0cqqpzn3lmggxg3i1xl3-pgddl-0.29 \
  /nix/store/n48s7b3ia30hd2551y7axk7ril8jah8k-pgddl-0.29 \
  /nix/store/yl6m9xq5zcwx15fga259axjjgm3xfphx-pgddl-0.29 \
  /nix/store/h1693phi2x4xjz7yrcbh3hindz4qg7cp-pgddl-0.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377938-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5zy2qy9lpz3hgv66vpi730s22qzlfzk4-pgddl-0.29 \
  /nix/store/vi22bdzgs6w3cmawr9h4ald0c6rasj6k-pgddl-0.29 \
  /nix/store/9gm1h1gb0lrd65y77ifd2kjzmm07bhii-pgddl-0.29 \
  /nix/store/aqp6kivs5zdgkdmdzm56zgngzr3m4zmb-pgddl-0.29 \
  /nix/store/hrjy9s2668q91qhwb3zcrsafgprbmxvs-pgddl-0.29 \
  /nix/store/5kf6l0vfw5d1csvk5smv28kv4bhqb4h0-pgddl-0.29 \
  /nix/store/9gn7sxz2mh08nq4ngwvl4r4blr0wlkyx-pgddl-0.29 \
  /nix/store/pxlx270212nvxs7g2kcxkqna5f3a9zxl-pgddl-0.29 \
  /nix/store/zmkl5pn6l0gysy442is8l16z5r1396wb-pgddl-0.29 \
  /nix/store/v4g5g43kbpvgcqr11dkwbg3ybykxa39n-pgddl-0.29
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- postgresql13JitPackages.pgddl
- postgresql13Packages.pgddl
- postgresql14JitPackages.pgddl
- postgresql14Packages.pgddl
- postgresql15JitPackages.pgddl
- postgresql15Packages.pgddl
- postgresql16JitPackages.pgddl
- postgresql16Packages.pgddl
- postgresqlJitPackages.pgddl (postgresql17JitPackages.pgddl)
- postgresqlPackages.pgddl (postgresql17Packages.pgddl)

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- postgresql13JitPackages.pgddl
- postgresql13Packages.pgddl
- postgresql14JitPackages.pgddl
- postgresql14Packages.pgddl
- postgresql15JitPackages.pgddl
- postgresql15Packages.pgddl
- postgresql16JitPackages.pgddl
- postgresql16Packages.pgddl
- postgresqlJitPackages.pgddl (postgresql17JitPackages.pgddl)
- postgresqlPackages.pgddl (postgresql17Packages.pgddl)

---
### `x86_64-darwin`

  :white_check_mark: 10 packages built:

- postgresql13JitPackages.pgddl
- postgresql13Packages.pgddl
- postgresql14JitPackages.pgddl
- postgresql14Packages.pgddl
- postgresql15JitPackages.pgddl
- postgresql15Packages.pgddl
- postgresql16JitPackages.pgddl
- postgresql16Packages.pgddl
- postgresqlJitPackages.pgddl (postgresql17JitPackages.pgddl)
- postgresqlPackages.pgddl (postgresql17Packages.pgddl)

---
### `aarch64-darwin`

  :white_check_mark: 10 packages built:

- postgresql13JitPackages.pgddl
- postgresql13Packages.pgddl
- postgresql14JitPackages.pgddl
- postgresql14Packages.pgddl
- postgresql15JitPackages.pgddl
- postgresql15Packages.pgddl
- postgresql16JitPackages.pgddl
- postgresql16Packages.pgddl
- postgresqlJitPackages.pgddl (postgresql17JitPackages.pgddl)
- postgresqlPackages.pgddl (postgresql17Packages.pgddl)
