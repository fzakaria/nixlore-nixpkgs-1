From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.30.0 -> 0.31.0
Date: Wed, 02 Jul 2025 22:36:12 +0000
Message-ID: <421899.c3029520394@nixpkgs.nixlore.dev>
In-Reply-To: <421899@nixpkgs.nixlore.dev>
References: <421899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421899#issuecomment-3029520394
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421899`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16036747925

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421899-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k40gf4i8s893mws7xfdxx19b1h24r9my-ctags-lsp-0.7.0 \
  /nix/store/0677bd34pw81hxcjwg5vk8diizm98als-jj-fzf-0.25.0 \
  /nix/store/pilvrncp4zwkzg7j5ilngp6xn78s68k7-jujutsu-0.31.0 \
  /nix/store/akylzslzbjj981nf43j87363r7jz6g9x-lazyjj-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421899-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wv6rp3k6q1sxklc3xg50hij7a5frfj0y-ctags-lsp-0.7.0 \
  /nix/store/pw3i7sz2486dvmmxlxapraxqb3njqyn1-jj-fzf-0.25.0 \
  /nix/store/h2l9vizslcll3h4vp9vz066qh51262g1-jujutsu-0.31.0 \
  /nix/store/agxlzcvxysrhz0yx6gl77vmjj5kk1c0v-lazyjj-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-421899-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qfdipjf3dn8za1yknwhr1b4djfi1hsg9-ctags-lsp-0.7.0 \
  /nix/store/0cy3b6znlh9x7ws0h346si399niqwbmd-jj-fzf-0.25.0 \
  /nix/store/w2gin1ss01l630w15nblagrfswfx6120-jujutsu-0.31.0 \
  /nix/store/hkpbsj0d6jlkwy5zk1bdwyvqj4q1n1f9-lazyjj-0.5.0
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
