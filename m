From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uiua: 0.14.1 -> 0.15.0
Date: Thu, 03 Apr 2025 18:53:22 +0000
Message-ID: <395819.c2776660947@nixpkgs.nixlore.dev>
In-Reply-To: <395819@nixpkgs.nixlore.dev>
References: <395819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395819#issuecomment-2776660947
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 395819`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14250244239

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395819-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pnqf53mywd6s9xabbbx82dl630dwdnvh-uiua-0.15.0 \
  /nix/store/7d8nysxhiv9ih4d46mfck2jvfh9jzipx-uiua386-0.15.0 \
  /nix/store/6lmyja5zjhjac4xziiijfsbk1aq66cd1-vscode-extension-uiua-lang-uiua-vscode-0.0.62
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395819-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x5dqz4kmzwnzyw53zzsk3wlgav290h62-uiua-0.15.0 \
  /nix/store/wn9ajqawwfbmsaqc5nj2f3c9vc4n6hq0-uiua386-0.15.0 \
  /nix/store/6a8m7ncdaqnylcmd9b3q5wdk0my46qkd-vscode-extension-uiua-lang-uiua-vscode-0.0.62
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395819-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v87qxf1iqr9skpx03xx9kcbqxgsks48b-uiua-0.15.0 \
  /nix/store/4nb8vsgjagc0ai4wgd45jyirsmmi07c7-uiua386-0.15.0 \
  /nix/store/n10qxlnwsb1ljdwynbfb5xzzxvix2d72-vscode-extension-uiua-lang-uiua-vscode-0.0.62
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395819-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p82n8l3brca92bhilbp68skp8pc6hbzy-uiua-0.15.0 \
  /nix/store/2c1b80pqc5yazmw3b91wlwrs215f09vb-uiua386-0.15.0 \
  /nix/store/rfm6nqcb6cp4cll6q8w9im79aqcg1wd2-vscode-extension-uiua-lang-uiua-vscode-0.0.62
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode
