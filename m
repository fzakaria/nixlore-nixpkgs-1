From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.29.0 -> 0.30.0
Date: Wed, 04 Jun 2025 16:27:38 +0000
Message-ID: <413938.c2940665274@nixpkgs.nixlore.dev>
In-Reply-To: <413938@nixpkgs.nixlore.dev>
References: <413938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413938#issuecomment-2940665274
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413938`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15447025911

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413938-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/705qk7ps4j0frbmz1ix1bmd1lapwfzx7-ctags-lsp-0.6.1 \
  /nix/store/hr47z52j1wf44ij7nqxn4prrvlfjkkkk-jj-fzf-0.25.0 \
  /nix/store/hhxx00k5znzsb75wvy22y2pxjzf6khcl-jujutsu-0.30.0 \
  /nix/store/g9prkm97669nrbl7xsa76nxfh4n3p4vj-lazyjj-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413938-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dvdm3sx49b5pjhy03frh0d3bjrqz6afl-ctags-lsp-0.6.1 \
  /nix/store/96sld13fvb9hpfiddy93gzj6kyaanqkh-jj-fzf-0.25.0 \
  /nix/store/f907swjzbc4cf8g5338g48b7diypk0dr-jujutsu-0.30.0 \
  /nix/store/ri7sivsc70d4xfm9s68nh1yz9j9d5q69-lazyjj-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413938-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/snrsycvqfn2xdr8pg7a3cfp32gjz55w3-ctags-lsp-0.6.1 \
  /nix/store/arnf4745gk1rrhcbrcgdajvb3fphmi8c-jj-fzf-0.25.0 \
  /nix/store/bbfajhxwc5giskz4xa5l56w6mjwh983h-jujutsu-0.30.0 \
  /nix/store/fin3caww3qwyq98pgq9kq5c7189hhqaa-lazyjj-0.5.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj
