From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lite-xl: 2.1.7 -> 2.1.8
Date: Tue, 10 Jun 2025 01:11:55 +0000
Message-ID: <415395.c2957416772@nixpkgs.nixlore.dev>
In-Reply-To: <415395@nixpkgs.nixlore.dev>
References: <415395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415395#issuecomment-2957416772
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#415395](https://github.com/NixOS/nixpkgs/pull/415395)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415395 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15548117032

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415395-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v8046k1s7s1qpgqppybfrqlaid1mazzs-lite-xl-2.1.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415395-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/07ihzhagzlq70kqkwbhwdbb7ncb5fa4h-lite-xl-2.1.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415395-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rxdxkq1vrvs1jabccwii8qg0gk4qyj6v-lite-xl-2.1.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415395-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6m76yrgj1a9lcairqlzf59382g1fym7r-lite-xl-2.1.8
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- lite-xl

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- lite-xl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lite-xl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lite-xl
