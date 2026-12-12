From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bpm-tools, castget, comedilib, ddccontrol and 3 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 14:48:35 +0000
Message-ID: <601097.c7653580306@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097#issuecomment-7653580306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601097`
Commit: [`376b635363bb4b43dfe54c0769bffa2405234737`](https://github.com/NixOS/nixpkgs/commit/376b635363bb4b43dfe54c0769bffa2405234737) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/376b635363bb4b43dfe54c0769bffa2405234737..pull/601097/head))
Merge: [`6bd538c669135bec8615e033173e9e2978654d65`](https://github.com/NixOS/nixpkgs/commit/6bd538c669135bec8615e033173e9e2978654d65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48955871547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsz48al46zzmafincmrh4fy3hyk356h6-castget-2.0.1-unstable-2026-02-04 \
  /nix/store/5nzk7fdcw6nbj68s3x3z8k12mw4dw8bn-xoscope-2.3 \
  /nix/store/c4199m0k425mrlqydiivvfalzrpqqf33-comedilib-0.12.0-doc \
  /nix/store/k63j2hbfkryxs6ssa0m2bzhg75x1sszh-bpm-tools-0.3 \
  /nix/store/znrnar73bc7s6nkhyvd0xjrflq6js3x2-syncthingtray-2.1.7 \
  /nix/store/wjyg38i820jzx09qw3spvypakwymip8j-comedilib-0.12.0-man \
  /nix/store/zc58sgy09254yfmgivlzg55f6xg7m82g-comedilib-0.12.0 \
  /nix/store/zjas6qghz494b9mza7q7v55jp0riyqad-ddccontrol-3.4.0 \
  /nix/store/bnra9drl5dirrzd9pks71cn1ghi6p631-wxmaxima-26.12.0 \
  /nix/store/a3jynb9a3csz4qzi2f3vmxb09b4sk466-comedilib-0.12.0-dev \
  /nix/store/1r7l31n64nwdqbvswqs48i6q89r4b8av-ocrfeeder-0.8.5 \
  /nix/store/f0a4kmzp996d5icc568s441vv6vwhzkb-syncthingtray-2.1.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ymd0cxws0pjlf1qga7nd4pa5ibfakf0-castget-2.0.1-unstable-2026-02-04 \
  /nix/store/byghr1j66illajxfhshsmkrw3xjmb5qk-comedilib-0.12.0 \
  /nix/store/xb9dzlgbhk55nbxlyv1afvlnkwxpkji1-comedilib-0.12.0-doc \
  /nix/store/7833q6ns0kwgscfckg9dj3rdqbfby032-ddccontrol-3.4.0 \
  /nix/store/grlf7b50gxy8q1rimval9j7r039v9mz1-comedilib-0.12.0-man \
  /nix/store/4m2kg89xgykh4nsv2fviidxnn0561x4b-comedilib-0.12.0-dev \
  /nix/store/xkl7vxw664zf1ay48w87qmvn9g97kqq1-bpm-tools-0.3 \
  /nix/store/qmvx9lgzqjyqk4lyw2jcdpyiv8fydvr9-xoscope-2.3 \
  /nix/store/qxvdims53nnlhz74jvgxqphgspr23gj9-syncthingtray-2.1.7 \
  /nix/store/lkrnylsjikdas0mvif66g7qkzr1iagsy-syncthingtray-2.1.7 \
  /nix/store/4fk9vlw8qs6sx10qn0s49fx34cyksqlm-ocrfeeder-0.8.5 \
  /nix/store/ck175x4akxq19fqn0f4xds84blqz0mlj-wxmaxima-26.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnv0glazb0nq9bzwsyq0i910ii9l963q-syncthingtray-2.1.7 \
  /nix/store/nxvav6653zp2s0yqdmdm2fhdvvm63kd0-syncthingtray-2.1.7
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- comedilib
- castget
- ddccontrol
- bpm-tools
- syncthingtray-minimal
- ocrfeeder
- xoscope
- wxmaxima
- syncthingtray

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- comedilib
- castget
- bpm-tools
- ddccontrol
- syncthingtray-minimal
- ocrfeeder
- xoscope
- syncthingtray
- wxmaxima

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bpm-tools

  :white_check_mark: 2 packages built:

- syncthingtray
- syncthingtray-minimal
