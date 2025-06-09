From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pptpd: 1.4.0 -> 1.5.0
Date: Mon, 09 Jun 2025 18:37:40 +0000
Message-ID: <415375.c2956621744@nixpkgs.nixlore.dev>
In-Reply-To: <415375@nixpkgs.nixlore.dev>
References: <415375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415375#issuecomment-2956621744
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#415375](https://github.com/NixOS/nixpkgs/pull/415375)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415375 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15541800718

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415375-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mlraf79fi9dldi8fj331is2v640zm03i-pptpd-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415375-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nm65fyaqms6rmyirp1k7zh3lqvk938hv-pptpd-1.5.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- pptpd

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- pptpd
