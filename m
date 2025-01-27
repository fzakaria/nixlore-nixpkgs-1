From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: 0.9.3.11.3 -> 0.9.3.11.4
Date: Mon, 27 Jan 2025 22:18:44 +0000
Message-ID: <377411.c2617016332@nixpkgs.nixlore.dev>
In-Reply-To: <377411@nixpkgs.nixlore.dev>
References: <377411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377411#issuecomment-2617016332
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377411`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/12998868883

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377411-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r42m5sc7qh0i84m1lgkryp5gskwwrr1a-pyradio-0.9.3.11.4 \
  /nix/store/qad7vidp7rqbgp2fq86sibmc2fj0fzpd-pyradio-0.9.3.11.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377411-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bxz5s6whdw7hmzck9439q923r2vwn3dd-pyradio-0.9.3.11.4 \
  /nix/store/5h8j274hqki9yvcywm88c95f7wsf5dc4-pyradio-0.9.3.11.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377411-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/738x57j7kdd1rmpq0z5nrwpfc31vx1dz-pyradio-0.9.3.11.4 \
  /nix/store/irkxa9j2cgqlghb76pf4nbfph3w072yn-pyradio-0.9.3.11.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377411-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vygw33mmy24b4chdxk02q61llpmcidsf-pyradio-0.9.3.11.4 \
  /nix/store/jdd4j7s61ykprzb6gbs6cam40lmay46r-pyradio-0.9.3.11.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pyradio
- pyradio.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pyradio
- pyradio.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- pyradio
- pyradio.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- pyradio
- pyradio.dist
