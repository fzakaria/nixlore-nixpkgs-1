From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protobuf: 6.31.0 -> 6.31.1
Date: Thu, 05 Jun 2025 20:54:29 +0000
Message-ID: <414300.c2946205430@nixpkgs.nixlore.dev>
In-Reply-To: <414300@nixpkgs.nixlore.dev>
References: <414300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414300#issuecomment-2946205430
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#414300](https://github.com/NixOS/nixpkgs/pull/414300)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414300 -p python3Packages.protobuf -p python3Packages.onnx`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15476800474

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414300-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fg3pxqxq95c25pn6dwkkfnyp3y0qb3zl-python3.13-onnx-1.18.0 \
  /nix/store/0xkk63b5xivlrjwkm7j1al5c14hcc7xw-python3.13-onnx-1.18.0-dist \
  /nix/store/khz10f1dd3g83hhpq2vx6ilc96ihsdj5-python3.13-protobuf-6.31.1 \
  /nix/store/l9w2092x5q0w5nm9hl7pzi8nnxvyx47a-python3.13-protobuf-6.31.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414300-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0xdj8fbf5fzr7fziypm45nf5zi06fymg-python3.13-onnx-1.18.0 \
  /nix/store/jyyml8binhlfxy4hw4hykfkkm59h3all-python3.13-onnx-1.18.0-dist \
  /nix/store/lfas9giz721v3zf77vbzcrmhmrxx4n5k-python3.13-protobuf-6.31.1 \
  /nix/store/06ip8rix4391fm6320qbgvzqcvzx919q-python3.13-protobuf-6.31.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414300-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q8jff1clzfyq8fyh92wlv6x04zqp65ch-python3.13-onnx-1.18.0 \
  /nix/store/lrnkfy4v5r466kd5vcixlqg3ycjrs7bp-python3.13-onnx-1.18.0-dist \
  /nix/store/hw7i9dfjz9431xcx1xlc33f6v6bp8wim-python3.13-protobuf-6.31.1 \
  /nix/store/6g301nlsnbfq5i9wjciwbdyls1nz2lmr-python3.13-protobuf-6.31.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414300-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/skgndmb4z3knmbpgjjvhc0xj05b0g4h5-python3.13-onnx-1.18.0 \
  /nix/store/wl6yf301yjzfy9aljnj0jbmp65d45q8w-python3.13-onnx-1.18.0-dist \
  /nix/store/dzmr0mi2px7gjpqrjirmczd17njqshml-python3.13-protobuf-6.31.1 \
  /nix/store/d322j0rd4d5pz872361qh8gxg4smqfqy-python3.13-protobuf-6.31.1-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python3Packages.onnx
- python3Packages.onnx.dist (python3Packages.onnx.dist.dist)
- python3Packages.protobuf
- python3Packages.protobuf.dist (python3Packages.protobuf.dist.dist)

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python3Packages.onnx
- python3Packages.onnx.dist (python3Packages.onnx.dist.dist)
- python3Packages.protobuf
- python3Packages.protobuf.dist (python3Packages.protobuf.dist.dist)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python3Packages.onnx
- python3Packages.onnx.dist (python3Packages.onnx.dist.dist)
- python3Packages.protobuf
- python3Packages.protobuf.dist (python3Packages.protobuf.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python3Packages.onnx
- python3Packages.onnx.dist (python3Packages.onnx.dist.dist)
- python3Packages.protobuf
- python3Packages.protobuf.dist (python3Packages.protobuf.dist.dist)
