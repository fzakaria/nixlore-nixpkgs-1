From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.citus: 12.1.6 -> 13.0.0
Date: Thu, 30 Jan 2025 14:02:46 +0000
Message-ID: <377681.c2624602640@nixpkgs.nixlore.dev>
In-Reply-To: <377681@nixpkgs.nixlore.dev>
References: <377681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377681#issuecomment-2624602640
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377681`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13053285768

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377681-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a7xmcj41g61dv7swdk8d2ygszpjqp162-citus-13.0.0 \
  /nix/store/87gyqk6msrsg59cfl0vjmqfdidrrdzrx-citus-13.0.0 \
  /nix/store/6nlzdn1q2wnd6a54f76rhlgp9ij3cy84-citus-13.0.0 \
  /nix/store/vdpjd1vcbbpniii1vjjh518mhfppvz9g-citus-13.0.0 \
  /nix/store/0jc416qa0p5vcrmalq66ysxqd2sq8bxi-citus-13.0.0 \
  /nix/store/331wzcaiy5dmkxzrncplzd81xbchp4aj-citus-13.0.0 \
  /nix/store/i6xzj6zayss7zaj647lb9gdd5x6zmbp8-citus-13.0.0 \
  /nix/store/zd7gl0b8lccjr1ynmz5fahabhabva0wr-citus-13.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377681-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/smgafw3sqbwm7s4yxsdxilyhijm1j7dn-citus-13.0.0 \
  /nix/store/3c0rbdh5522hsxdbr9dal9a11kx1jzqd-citus-13.0.0 \
  /nix/store/5nfigyvqn3q3ahkwnzmavvayvpfp0p6p-citus-13.0.0 \
  /nix/store/v6s77d6qd2i42dbmi9ymvw73rfxbdbda-citus-13.0.0 \
  /nix/store/dqilybvqk1rq7inh12myfcqi3zwnnkh0-citus-13.0.0 \
  /nix/store/zfym97azdprpxasp08m03vxv0878qxjq-citus-13.0.0 \
  /nix/store/ysh44ngm95kksvj3yaxvmw8zv3q38j3y-citus-13.0.0 \
  /nix/store/0142ag0mjv1zaxgypdwgn4ipfpfxw1kj-citus-13.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377681-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w26kzsg7yahmyp1nm415br6fsqy2dbvq-citus-13.0.0 \
  /nix/store/fynkfwk2y29vc9zhk60ip4bygglaq1qq-citus-13.0.0 \
  /nix/store/b46hjj8sbjaxxxfs14kr451qp84d63k1-citus-13.0.0 \
  /nix/store/13bdawrwq9lzvw5ivk8zkhw420z1i6g5-citus-13.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377681-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1aawly8qki02phi6396rfiywi3bdwadl-citus-13.0.0 \
  /nix/store/lz950bx37rn0dv2jxc2zxkrzfb9nla0g-citus-13.0.0 \
  /nix/store/wc2idkksqmc5n18v8sw60z8dvl22g0kw-citus-13.0.0 \
  /nix/store/mpa310kvjwhvx131yyslxyb2hfh4vllg-citus-13.0.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :white_check_mark: 8 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus
- postgresql16JitPackages.citus
- postgresql16Packages.citus
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlPackages.citus (postgresql17Packages.citus)

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :white_check_mark: 8 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus
- postgresql16JitPackages.citus
- postgresql16Packages.citus
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlPackages.citus (postgresql17Packages.citus)

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :x: 4 packages failed to build:

- postgresql16JitPackages.citus
- postgresql16Packages.citus
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlPackages.citus (postgresql17Packages.citus)

  :white_check_mark: 4 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :x: 4 packages failed to build:

- postgresql16JitPackages.citus
- postgresql16Packages.citus
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlPackages.citus (postgresql17Packages.citus)

  :white_check_mark: 4 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus
