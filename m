From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mlv-app: unbreak, modernize, 1.14 -> 1.15
Date: Thu, 24 Apr 2025 19:20:25 +0000
Message-ID: <400723.c2828637307@nixpkgs.nixlore.dev>
In-Reply-To: <400723@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723#issuecomment-2828637307
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400723`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14649849637

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400723-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/6majqsmi7kpjha20pnn17gqg09agpi5r-mlv-app-1.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mlv-app
