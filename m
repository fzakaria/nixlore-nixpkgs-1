From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daisydisk: 4.34.2 -> 4.34.5
Date: Sat, 12 Dec 2026 18:40:33 +0000
Message-ID: <601460.c7657617151@nixpkgs.nixlore.dev>
In-Reply-To: <601460@nixpkgs.nixlore.dev>
References: <601460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601460#issuecomment-7657617151
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601460`
Commit: [`7b6d5a389defb2ace9cdcdb0e6d2f80839c54935`](https://github.com/NixOS/nixpkgs/commit/7b6d5a389defb2ace9cdcdb0e6d2f80839c54935) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b6d5a389defb2ace9cdcdb0e6d2f80839c54935..pull/601460/head))
Merge: [`f9d34dee1b570adc520f99fe2e10205ca4e88c32`](https://github.com/NixOS/nixpkgs/commit/f9d34dee1b570adc520f99fe2e10205ca4e88c32)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/49010825747/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/z77vmff7vnq2lzq6aqqbyx8isnn7hcm9-daisydisk-4.34.5
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- daisydisk
