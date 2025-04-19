From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: add symbolic to packageOverrides
Date: Sat, 19 Apr 2025 20:43:36 +0000
Message-ID: <400159.c2816860050@nixpkgs.nixlore.dev>
In-Reply-To: <400159@nixpkgs.nixlore.dev>
References: <400159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400159#issuecomment-2816860050
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400159`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14552664559

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400159-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5rm1iq0dfmxnigvwri27ymdxbxaljp1h-glitchtip-4.2.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400159-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2wjx0wv389i1kcg31ijs2r04m6knksk0-glitchtip-4.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glitchtip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glitchtip
