From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pve-tool: init at 0.1.2
Date: Tue, 10 Jun 2025 14:23:32 +0000
Message-ID: <415563.c2959460456@nixpkgs.nixlore.dev>
In-Reply-To: <415563@nixpkgs.nixlore.dev>
References: <415563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415563#issuecomment-2959460456
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415563`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15562040976

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415563-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y42xp1pli3iyl2llh7fh0m3wbykci0ig-pve-tool-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415563-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3kf5ljhj8w4hszbip6k9k0hi2smxdmxd-pve-tool-0.1.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- pve-tool

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- pve-tool
