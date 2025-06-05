From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] submit50: init at 3.2.0
Date: Thu, 05 Jun 2025 17:30:31 +0000
Message-ID: <412429.c2945395731@nixpkgs.nixlore.dev>
In-Reply-To: <412429@nixpkgs.nixlore.dev>
References: <412429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412429#issuecomment-2945395731
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412429`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15473452031

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412429-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/b90ahdw6fj3wphl1y4a8f7c6yjbjl7x7-submit50-3.2.0 \
  /nix/store/0h7j615bv1br5c1yky9cpywbkk9bpf0d-submit50-3.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412429-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/z6vgjhpvqshiwcja47fvrcfx1w929yab-submit50-3.2.0 \
  /nix/store/01clr0ypyid9xmmnl1p0i1wzf2a5qm16-submit50-3.2.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412429-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/28zajgimc014iv87a4nb0wxv2qqfvlbp-submit50-3.2.0 \
  /nix/store/c4xqcbh4kafs8z7pavvlwjl7jagqqlrj-submit50-3.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412429-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cbw1fw05ficfj2igzy54iavqw3ynjfk7-submit50-3.2.0 \
  /nix/store/58j979h1r35qnx4bd88j43nq23y7phaj-submit50-3.2.0-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- submit50
- submit50.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- submit50
- submit50.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- submit50
- submit50.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- submit50
- submit50.dist
