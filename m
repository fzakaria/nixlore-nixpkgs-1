From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmidimon: init at 1.4.1
Date: Mon, 28 Jul 2025 03:24:32 +0000
Message-ID: <383204.c3125229300@nixpkgs.nixlore.dev>
In-Reply-To: <383204@nixpkgs.nixlore.dev>
References: <383204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383204#issuecomment-3125229300
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 383204`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16559214731

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-383204-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hx081qxcaabrwvjaviyq01fbwspbpxjn-kmidimon-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-383204-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/645i605sm2xc8g3i6pxc9nsnvd7d5i0m-kmidimon-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kmidimon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kmidimon

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
