From: "botnk" <botnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shader-slang: 2025.6.1 -> 2025.8.1
Date: Thu, 12 Jun 2025 10:20:26 +0000
Message-ID: <405854.c2966033828@nixpkgs.nixlore.dev>
In-Reply-To: <405854@nixpkgs.nixlore.dev>
References: <405854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405854#issuecomment-2966033828
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405854`

Logs: https://github.com/niklaskorz/nixpkgs-review-gha/actions/runs/15607462408

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405854-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/wwjxw30f7n9vax474kxp0awrp3x80ka9-shader-slang-2025.8.1 \
  /nix/store/q5sga9r60zhakqxs0clp2wvk72qgwfqq-shader-slang-2025.8.1-debug \
  /nix/store/2ra1s1ph8dxkqnrd47b0bffqngn9s8ci-shader-slang-2025.8.1-dev \
  /nix/store/n4fn7cl4h356p4rkn0vmkxcssc55akfa-shader-slang-2025.8.1-doc
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405854-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/3mp7zw8j2dcrlsas1y58yzd35897ngxg-shader-slang-2025.8.1 \
  /nix/store/3jzjwlpk0bcqdjpgdqfkxm3s72c385bw-shader-slang-2025.8.1-debug \
  /nix/store/7d97qrr0b9a10jkl48iy53idkcccgxkr-shader-slang-2025.8.1-dev \
  /nix/store/76raasiyn1sxl4fvp3a8jhxmr5pjdk5f-shader-slang-2025.8.1-doc
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-405854-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/06qdygc9w8dzbmgqc4jsl53dhavc5xg0-shader-slang-2025.8.1 \
  /nix/store/s94agb80a6ram0gwz4hw4q3rf5nd2xbj-shader-slang-2025.8.1-dev \
  /nix/store/0nmxh65a96bj3msmwdqhrp39dp3717pd-shader-slang-2025.8.1-doc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-405854-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/3sh0c2l9id6h0dgpfn6dk9649qp5ba4r-shader-slang-2025.8.1 \
  /nix/store/sln86852fas35z5wkjh9s87bk8v5w735-shader-slang-2025.8.1-dev \
  /nix/store/ivv0l1n6y0d11hpsgkf7dmcs4qlx3kp8-shader-slang-2025.8.1-doc
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- shader-slang
- shader-slang.debug
- shader-slang.dev
- shader-slang.doc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- shader-slang
- shader-slang.debug
- shader-slang.dev
- shader-slang.doc

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- shader-slang
- shader-slang.dev
- shader-slang.doc

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- shader-slang
- shader-slang.dev
- shader-slang.doc
