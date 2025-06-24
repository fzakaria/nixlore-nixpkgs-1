From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-audio: init at 3.4
Date: Tue, 24 Jun 2025 15:11:01 +0000
Message-ID: <419428.c3000896333@nixpkgs.nixlore.dev>
In-Reply-To: <419428@nixpkgs.nixlore.dev>
References: <419428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419428#issuecomment-3000896333
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419428`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15854239606

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419428-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cgxmm1fnqf2sdb110dd8lq3sadyzv3qx-asahi-audio-3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419428-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/krfxq3r385ckgph0nrh8cbphpkmpb8k5-asahi-audio-3.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419428-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jamk1wwa3dxzkrdng48cpvr17bjhgryx-asahi-audio-3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419428-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fcp472qbcfmfjqgx4i5g9fl59z22iq6v-asahi-audio-3.4
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- asahi-audio

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- asahi-audio

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- asahi-audio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- asahi-audio
