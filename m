From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: fix linux rpath
Date: Sat, 15 Mar 2025 23:41:55 +0000
Message-ID: <390243.c2727059157@nixpkgs.nixlore.dev>
In-Reply-To: <390243@nixpkgs.nixlore.dev>
References: <390243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390243#issuecomment-2727059157
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390243`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13877680079

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390243-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fbgpd8kmxcgyixq8c946xrn02vswglqw-zotero-7.0.11 \
  /nix/store/fcvla06lly1k7sdggwzjv6jbl5y7xhgw-zotero-7.0.0-beta.111+b4f6c050e
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zotero
- zotero_7 (zotero-beta)
