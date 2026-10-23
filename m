From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tt-perf-report: 1.2.4 -> 1.6.0
Date: Fri, 23 Oct 2026 20:15:23 +0000
Message-ID: <540567.c6373856804@nixpkgs.nixlore.dev>
In-Reply-To: <540567@nixpkgs.nixlore.dev>
References: <540567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540567#issuecomment-6373856804
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023201523.GWQ6lwlzcTekwO50Ia7vd8NxgNOrGI8qkBbW7C9QiYw@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 540567`
Commit: [`aa7f2fafd0f9cbad8ef02c09b8fa72b1ee184778`](https://github.com/NixOS/nixpkgs/commit/aa7f2fafd0f9cbad8ef02c09b8fa72b1ee184778) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa7f2fafd0f9cbad8ef02c09b8fa72b1ee184778..pull/540567/head))
Merge: [`ed47759d79d4103147f1147368c644e0cbe0e594`](https://github.com/NixOS/nixpkgs/commit/ed47759d79d4103147f1147368c644e0cbe0e594)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40015114014/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wagnw1arkhzgi7c9xlq9yadzx7lchmmx-python3.14-tt-perf-report-1.4.1 \
  /nix/store/3syrg7nnn4rs9cb8qr8mfnggcdm0fkqa-python3.14-tt-perf-report-1.4.1-dist \
  /nix/store/xprv1i6lb9p68nr83ki8f2x6q1jvwnwy-python3.13-tt-perf-report-1.4.1 \
  /nix/store/bi19s2l5rlsaayw1jr7fh7xs7sqjjqn1-python3.13-tt-perf-report-1.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1r31wlgm6brpvhhaaff1km1ka5bgsil0-python3.13-tt-perf-report-1.4.1 \
  /nix/store/cspd9gngaczr7c6rlzgzmy5hr9xd9cn6-python3.14-tt-perf-report-1.4.1 \
  /nix/store/71wzqr6q6g52i056hrzszflrihz2k0sj-python3.14-tt-perf-report-1.4.1-dist \
  /nix/store/g11nwp2s3krvcay6njmmcn33wv4w4n42-python3.13-tt-perf-report-1.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3hzbq46m8dvj61rngninbks2rd64r7f-python3.14-tt-perf-report-1.4.1-dist \
  /nix/store/b7r1pjkdgh725szvy1qykvcx0zmyri3r-python3.14-tt-perf-report-1.4.1 \
  /nix/store/k8wmnwd4s4yvsv5jxglgs4l98zrzzgz2-python3.13-tt-perf-report-1.4.1-dist \
  /nix/store/p5fgmji8hxz7j4nckvv0ganxr5lc1wh8-python3.13-tt-perf-report-1.4.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- ttnn-visualizer

  :white_check_mark: 2 packages built:

- python313Packages.tt-perf-report
- python314Packages.tt-perf-report

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ttnn-visualizer

  :white_check_mark: 2 packages built:

- python314Packages.tt-perf-report
- python313Packages.tt-perf-report

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tt-perf-report
- python314Packages.tt-perf-report
