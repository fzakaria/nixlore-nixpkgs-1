From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: remove unnecessary deps from buildInputs
Date: Sat, 12 Jul 2025 22:46:04 +0000
Message-ID: <424566.c3066160554@nixpkgs.nixlore.dev>
In-Reply-To: <424566@nixpkgs.nixlore.dev>
References: <424566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424566#issuecomment-3066160554
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424566`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16242733333

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424566-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/rmcalna35f031052vm332j3npfk27903-cypress-14.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424566-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/5sngm46fc7h3g03cvhi6l8arcqji8wgd-cypress-14.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cypress

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cypress
