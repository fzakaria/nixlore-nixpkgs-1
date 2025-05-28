From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli50: init at 8.0.1
Date: Wed, 28 May 2025 00:44:22 +0000
Message-ID: <410924.c2914533445@nixpkgs.nixlore.dev>
In-Reply-To: <410924@nixpkgs.nixlore.dev>
References: <410924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410924#issuecomment-2914533445
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410924`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15288655412

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410924-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/05n8rb5v61wbv949f7q5qcih76pxp3d1-cli50-8.0.1 \
  /nix/store/vs4rgi8n2kjrda96mnssv8lj7fha448i-cli50-8.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410924-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7j7jyvq1a4z30svjzkql978biyyqcrs7-cli50-8.0.1 \
  /nix/store/w5zcsdlrwk5ghpb6ybhnf0sc8bc59v52-cli50-8.0.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410924-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m90ichd3mb66li0pf428qhg9c9kcn91g-cli50-8.0.1 \
  /nix/store/r0zz3bldm4rdpvi77ym5hrmqmcvnk2hq-cli50-8.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410924-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cpy0qyn0lq8291mcghkcv2ql313kxapv-cli50-8.0.1 \
  /nix/store/532sk0q2dmq5ch18jln164fw7rmiy793-cli50-8.0.1-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- cli50
- cli50.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- cli50
- cli50.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cli50
- cli50.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cli50
- cli50.dist
