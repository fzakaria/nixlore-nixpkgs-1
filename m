From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.25.2 -> 0.25.3
Date: Fri, 25 Apr 2025 02:33:29 +0000
Message-ID: <400039.c2829244447@nixpkgs.nixlore.dev>
In-Reply-To: <400039@nixpkgs.nixlore.dev>
References: <400039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400039#issuecomment-2829244447
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400039`

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/14655626435

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400039-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/igipgzhmmpgg3r53wx10x26fn137x8zc-immich-go-0.25.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400039-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/k8zmdjf8vv84qpfqdnchny8r8ik8v2dh-immich-go-0.25.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-400039-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/a5ir326jlsd8m7n53x0wmxpns922ak9s-immich-go-0.25.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- immich-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- immich-go

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- immich-go

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- immich-go
