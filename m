From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meson-python: disable failing Darwin tests
Date: Wed, 04 Jun 2025 00:04:16 +0000
Message-ID: <413750.c2937788353@nixpkgs.nixlore.dev>
In-Reply-To: <413750@nixpkgs.nixlore.dev>
References: <413750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413750#issuecomment-2937788353
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#413750](https://github.com/NixOS/nixpkgs/pull/413750)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413750`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15430287912

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413750-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3s130ch935dyc9ihhzgisla764rfydjm-python3.12-meson-python-0.18.0 \
  /nix/store/c9zmx16yx3z5kv6rfs950cd3k6sgs9mf-python3.12-meson-python-0.18.0-dist \
  /nix/store/4kkm4gin1wjwglz7y79yrg41ia16vc6m-python3.13-dbus-python-1.4.0 \
  /nix/store/ifbgj4v3pz9j07avjns6dbdsisgryi9r-python3.13-dbus-python-1.4.0-dev \
  /nix/store/wfgxrrykq0n1s2djszr3icxq9axkwfd3-python3.13-dbus-python-1.4.0-dist \
  /nix/store/30v60a0azdzh2d0swsj3hjgg1ghmddll-python3.13-meson-python-0.18.0 \
  /nix/store/5rwgzwy5yw8fpshj2avbqzrxrg32c0va-python3.13-meson-python-0.18.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413750-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dkmmg891sm7nngi63g51l8b3dg8wpfw4-python3.12-meson-python-0.18.0 \
  /nix/store/zlnh8ddk4b7z0qjqxg13fm6ir8yqia19-python3.12-meson-python-0.18.0-dist \
  /nix/store/mfdracjcycj2w647vjp01zzjc8gkaqwl-python3.13-dbus-python-1.4.0 \
  /nix/store/isi3nnw0kiwhkzdbywpgnzy7w64kc5fm-python3.13-dbus-python-1.4.0-dev \
  /nix/store/1hi4amg62drs5zf49g3yijvyz5046hn7-python3.13-dbus-python-1.4.0-dist \
  /nix/store/zswsmbzjjqkbz3absnnp7dc8xybhwzrw-python3.13-meson-python-0.18.0 \
  /nix/store/wknbm932ygp3g7qf0gj21h1fbxzh0gbd-python3.13-meson-python-0.18.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413750-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a3g94p96sxnq2208szlj56b5yibi2gip-python3.12-meson-python-0.18.0 \
  /nix/store/zvqsj4nipdqy3714paqwmmplrkdl5y21-python3.12-meson-python-0.18.0-dist \
  /nix/store/yrihmzazzx1626b8rn9ig4zvp949hska-python3.13-dbus-python-1.4.0 \
  /nix/store/4jfdnxhqjcmpi7fgw8cysnr1ligclb6a-python3.13-dbus-python-1.4.0-dev \
  /nix/store/jdb9w1n0g350c6cwfy5142smrn63j1dh-python3.13-dbus-python-1.4.0-dist \
  /nix/store/5a1s1i8gv3h16svm2iac9dxffkk23iv2-python3.13-meson-python-0.18.0 \
  /nix/store/5cfp735lx1j6pgzxv48p68x3ziacxlzh-python3.13-meson-python-0.18.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413750-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fsfvn3akagxnarjv20mvsiw43vjai29r-python3.12-meson-python-0.18.0 \
  /nix/store/bk0mmmvd4vfdlyfslrir2z1l3dhhg9cr-python3.12-meson-python-0.18.0-dist \
  /nix/store/icfy6yha23z1nisnpqi7kkgvirzrbija-python3.13-dbus-python-1.4.0 \
  /nix/store/16hm84j622v8ndghhgs1pzmwvq69zlav-python3.13-dbus-python-1.4.0-dev \
  /nix/store/ysnjw12jwcz2qfh6hn77vc6xxlmk1kxk-python3.13-dbus-python-1.4.0-dist \
  /nix/store/lc4ivyk091inzxzin2d23bh5j5rjqjv7-python3.13-meson-python-0.18.0 \
  /nix/store/3igh8yxzkcqgnad0vh9scs5ilmm5gcwn-python3.13-meson-python-0.18.0-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- python312Packages.meson-python
- python312Packages.meson-python.dist (python312Packages.meson-python.dist.dist)
- python3Packages.dbus-python
- python3Packages.dbus-python.dev (python3Packages.dbus-python.dev.dev, python3Packages.dbus-python.dev.dist)
- python3Packages.dbus-python.dist (python3Packages.dbus-python.dist.dev, python3Packages.dbus-python.dist.dist)
- python3Packages.meson-python
- python3Packages.meson-python.dist (python3Packages.meson-python.dist.dist)

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- python312Packages.meson-python
- python312Packages.meson-python.dist (python312Packages.meson-python.dist.dist)
- python3Packages.dbus-python
- python3Packages.dbus-python.dev (python3Packages.dbus-python.dev.dev, python3Packages.dbus-python.dev.dist)
- python3Packages.dbus-python.dist (python3Packages.dbus-python.dist.dev, python3Packages.dbus-python.dist.dist)
- python3Packages.meson-python
- python3Packages.meson-python.dist (python3Packages.meson-python.dist.dist)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- python312Packages.meson-python
- python312Packages.meson-python.dist (python312Packages.meson-python.dist.dist)
- python3Packages.dbus-python
- python3Packages.dbus-python.dev (python3Packages.dbus-python.dev.dev, python3Packages.dbus-python.dev.dist)
- python3Packages.dbus-python.dist (python3Packages.dbus-python.dist.dev, python3Packages.dbus-python.dist.dist)
- python3Packages.meson-python
- python3Packages.meson-python.dist (python3Packages.meson-python.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- python312Packages.meson-python
- python312Packages.meson-python.dist (python312Packages.meson-python.dist.dist)
- python3Packages.dbus-python
- python3Packages.dbus-python.dev (python3Packages.dbus-python.dev.dev, python3Packages.dbus-python.dev.dist)
- python3Packages.dbus-python.dist (python3Packages.dbus-python.dist.dev, python3Packages.dbus-python.dist.dist)
- python3Packages.meson-python
- python3Packages.meson-python.dist (python3Packages.meson-python.dist.dist)
