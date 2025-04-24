From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparency: 2.0 -> 2.2
Date: Thu, 24 Apr 2025 22:36:12 +0000
Message-ID: <371288.c2829008312@nixpkgs.nixlore.dev>
In-Reply-To: <371288@nixpkgs.nixlore.dev>
References: <371288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371288#issuecomment-2829008312
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 371288`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14652901154

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-371288-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lwxywjnjxv8gb563d7bjkysdzdy99acd-apparency-2.2
```
---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- apparency

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- apparency
