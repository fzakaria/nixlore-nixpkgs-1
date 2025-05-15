From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.manga-reader: 0-unstable-2025-04-16 -> 0-unstable-2025-05-01
Date: Thu, 15 May 2025 20:16:36 +0000
Message-ID: <402025.c2884956810@nixpkgs.nixlore.dev>
In-Reply-To: <402025@nixpkgs.nixlore.dev>
References: <402025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402025#issuecomment-2884956810
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402025`

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/15054284942

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402025-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/2cyi8h8za89rq0q8yqdcflfnnr0p81m0-manga-reader-0-unstable-2025-05-01
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402025-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/naphgxpqsymzdn0vzqqhmcpdiflml3yf-manga-reader-0-unstable-2025-05-01
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-402025-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/k1y0xrd5wx5hvjk2bd837iljfbasgyc4-manga-reader-0-unstable-2025-05-01
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mpvScripts.manga-reader

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mpvScripts.manga-reader

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpvScripts.manga-reader

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpvScripts.manga-reader
