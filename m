From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Thu, 30 Jan 2025 13:07:48 +0000
Message-ID: <377938.c2624470597@nixpkgs.nixlore.dev>
In-Reply-To: <377938@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#issuecomment-2624470597
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377938`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13052363119

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377938-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/khjs0ixslgh85swisiq0vgywlmnyazcj-pgddl-0.29 \
  /nix/store/cl84dslxsjn6h3qp8v2g02xrbgccrlx6-pgddl-0.29 \
  /nix/store/rhnfhir81xdkiz9qvdnk3n5dx7zg4aj0-pgddl-0.29 \
  /nix/store/iyy286pz5x9kflrfpwmbxk3klsqpb0gj-pgddl-0.29 \
  /nix/store/ys07bkn36smjxpgxl9fgglxn1pimnmgs-pgddl-0.29 \
  /nix/store/vrh22ka2qziykans2i9qq8vkpsq6wd72-pgddl-0.29 \
  /nix/store/wg3qhzb2if7jqbi8gqkk9myrms80cvl3-pgddl-0.29 \
  /nix/store/86s68gxh0xxnx84bhrzdwf3x6fz5p47a-pgddl-0.29 \
  /nix/store/cq9y6igrgv7azqq016gwwibrh45w403s-pgddl-0.29 \
  /nix/store/f7l407nal9bmy881waflns0pdlsy0rmx-pgddl-0.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377938-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pjp1kq59j642chh32dv81pvwa23h42gb-pgddl-0.29 \
  /nix/store/xa59wkg12jp36f0xaynlpshpdq0y2bjc-pgddl-0.29 \
  /nix/store/3n8hgg2x3fsq06nygzabrrfcg8h3ln8j-pgddl-0.29 \
  /nix/store/vcaajr7p340dzcxs12hxz07m3386izya-pgddl-0.29 \
  /nix/store/l6yjhfi8y56w2m701jyrlx3l9f8jypqa-pgddl-0.29 \
  /nix/store/akw3v0a17dpjqxnpfbllpashdyp5vndv-pgddl-0.29 \
  /nix/store/i4dglka1k398k690fvd9cxn7a3g982mp-pgddl-0.29 \
  /nix/store/jqphw1s5v85dfvm25mh6nqi8gm2sa0h3-pgddl-0.29 \
  /nix/store/9jq39xqmi3cpqcqphxzw6c3amc145kkk-pgddl-0.29 \
  /nix/store/mxsjzigl55jqjmnfarmwj36l9y0g0cy6-pgddl-0.29
```
---
### `x86_64-linux`

  :x: 10 packages failed to build:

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

  :x: 10 packages failed to build:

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
