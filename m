From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] natural-docs: 2.3.1 -> 2.4, build native executables from source
Date: Fri, 11 Dec 2026 15:57:51 +0000
Message-ID: <600826.c7626380542@nixpkgs.nixlore.dev>
In-Reply-To: <600826@nixpkgs.nixlore.dev>
References: <600826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600826#issuecomment-7626380542
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600826`
Commit: [`dba0d840ebe5e317d1b9b3ab5cc57e67e6758d1e`](https://github.com/NixOS/nixpkgs/commit/dba0d840ebe5e317d1b9b3ab5cc57e67e6758d1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dba0d840ebe5e317d1b9b3ab5cc57e67e6758d1e..pull/600826/head))
Merge: [`41a46574b5dab70e2f6b9b3c38de340c4f1e0b80`](https://github.com/NixOS/nixpkgs/commit/41a46574b5dab70e2f6b9b3c38de340c4f1e0b80)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/48819036560/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/ah6mpbq3q3jgqy0pwgqb3fzjzlnvlc5h-natural-docs-2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/hz46y5gdq8qb39zr01wx9mxdpr6yi0xr-natural-docs-2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- natural-docs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- natural-docs
