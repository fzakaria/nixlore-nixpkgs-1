From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataclass-csv: init at 1.4.0
Date: Thu, 05 Jun 2025 00:22:50 +0000
Message-ID: <413655.c2942169886@nixpkgs.nixlore.dev>
In-Reply-To: <413655@nixpkgs.nixlore.dev>
References: <413655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413655#issuecomment-2942169886
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413655`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15455420544

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413655-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/b3p6zvb9n1sflddhnk8mr5d108r4397v-python3.12-dataclass-csv-1.4.0 \
  /nix/store/fb3dbchbryq2plnvawjx09c1hb3dbffm-python3.12-dataclass-csv-1.4.0-dist \
  /nix/store/ppz9g8gkaly4q4cg6v7n73hhvmkzvkbx-python3.13-dataclass-csv-1.4.0 \
  /nix/store/vaxk2pyphh5pfpwcwhjqrb6h5vlyjfin-python3.13-dataclass-csv-1.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413655-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/714vw308vcvhqir4w0z3bah4sc5h7bq2-python3.12-dataclass-csv-1.4.0 \
  /nix/store/pa37wfykkxiaxch6q7a9daxpfmpmc89l-python3.12-dataclass-csv-1.4.0-dist \
  /nix/store/45wggzfkgarak8ild0557q13iwdd24hh-python3.13-dataclass-csv-1.4.0 \
  /nix/store/hvimr2mf98h5hg49m025n1bx6ig748r9-python3.13-dataclass-csv-1.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413655-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j8cavsk8vmy2bqas7mhzik5kc93jmq9x-python3.12-dataclass-csv-1.4.0 \
  /nix/store/r0q0pqjfgs0rypkg3xchc36lc0iyxmmq-python3.12-dataclass-csv-1.4.0-dist \
  /nix/store/cvj66ij1chbz395ww6kvbswzwq3fx84f-python3.13-dataclass-csv-1.4.0 \
  /nix/store/i71q4djvxia7vcxnpd48wwfkg923q2n1-python3.13-dataclass-csv-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413655-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kjjlpywdp8xcw8apbd9rf6w2fx7xxlv7-python3.12-dataclass-csv-1.4.0 \
  /nix/store/r19x7sjvvnzzcgnfkrhhygi67hj49mkn-python3.12-dataclass-csv-1.4.0-dist \
  /nix/store/xv3pikpnn7qd8y64qg8h88jy9pj18nnk-python3.13-dataclass-csv-1.4.0 \
  /nix/store/l0wq5cblsfn9adxqpli9rxchj87w6i40-python3.13-dataclass-csv-1.4.0-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.dataclass-csv
- python312Packages.dataclass-csv.dist
- python313Packages.dataclass-csv
- python313Packages.dataclass-csv.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.dataclass-csv
- python312Packages.dataclass-csv.dist
- python313Packages.dataclass-csv
- python313Packages.dataclass-csv.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.dataclass-csv
- python312Packages.dataclass-csv.dist
- python313Packages.dataclass-csv
- python313Packages.dataclass-csv.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.dataclass-csv
- python312Packages.dataclass-csv.dist
- python313Packages.dataclass-csv
- python313Packages.dataclass-csv.dist
