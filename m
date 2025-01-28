From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmtui: init at 0.1.1
Date: Tue, 28 Jan 2025 08:44:48 +0000
Message-ID: <377364.c2618306794@nixpkgs.nixlore.dev>
In-Reply-To: <377364@nixpkgs.nixlore.dev>
References: <377364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377364#issuecomment-2618306794
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377364`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13006522094

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377364-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/csw3faqy0xcq7szaq7jf4dibdlx1mfz1-mmtui-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377364-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0d9hg9a572clrxr0r0dsbssp66n80qll-mmtui-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mmtui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mmtui
